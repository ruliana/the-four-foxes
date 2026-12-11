#!/usr/bin/env python3
"""Case node oracle: structure for case cards, never content.

Gives the components a card needs (what to write about), not what to write.
Within a case, every option list is a deck: picks come off without
replacement and the deck reshuffles only when it runs out, so cards in one
case don't share one shape. Using it is optional, card by card.

Usage:
  oracle.py person --case pell-street            one card spec
  oracle.py event --case pell-street --count 3   three specs, no repeats
  oracle.py check cases/thunder-over-pell-street.typ
  oracle.py reset --case pell-street             forget what was dealt

State lives in .oracle/<case>.json at the repository root (git-ignored).
"""

import argparse
import json
import random
import re
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from oracle_data import NODES, ODDITY, RUMOUR_SHAPE, RUMOUR_WHO, WATCH_PHRASES  # noqa: E402

ROOT = Path(__file__).resolve().parents[4]
STATE_DIR = ROOT / ".oracle"
SHARED = {"ODDITY": ODDITY}


def expand(options):
    """Turn a list of options (some (text, weight)) into a deck."""
    deck = []
    for opt in options:
        if isinstance(opt, tuple):
            deck.extend([opt[0]] * opt[1])
        else:
            deck.append(opt)
    return deck


class Dealer:
    """Deals from named decks without replacement, persisted per case."""

    def __init__(self, case, rng, save=True):
        self.rng = rng
        self.save_enabled = save and case is not None
        self.path = STATE_DIR / f"{case}.json" if case else None
        self.state = {}
        if self.path and self.path.exists():
            self.state = json.loads(self.path.read_text())

    def draw(self, key, options):
        full = expand(options)
        remaining = self.state.get(key)
        if not remaining:
            remaining = list(full)
        pick = self.rng.choice(remaining)
        remaining.remove(pick)
        self.state[key] = remaining
        return pick

    def save(self):
        if self.save_enabled:
            STATE_DIR.mkdir(exist_ok=True)
            self.path.write_text(json.dumps(self.state, indent=1))


def rumour(dealer):
    who = dealer.draw("shared:rumour-who", RUMOUR_WHO)
    shape = dealer.draw("shared:rumour-shape", RUMOUR_SHAPE)
    return f"{who} say {shape} (hint at a node not on the board; don't pin it)"


def spec(node, dealer):
    data = NODES[node]
    lines = [node.upper(), "  always: " + "; ".join(data["always"])]
    for name, options in data["components"].items():
        if isinstance(options, str):
            key, options = f"shared:{options.lower()}", SHARED[options]
        else:
            key = f"{node}:{name}"
        value = dealer.draw(key, options)
        if node == "object" and name == "talk" and value == "a rumour":
            value = "a rumour: " + rumour(dealer)
        lines.append(f"  {name}: {value}")
    if "open_ends" in data:
        ends = data["open_ends"]
        count = dealer.rng.choice(expand(ends["count"]))
        for i in range(count):
            kind = dealer.draw(f"{node}:open-end-kind", ends["kind"])
            shows = dealer.draw(f"{node}:open-end-shows", ends["shows as"])
            lines.append(f"  open end {i + 1}: {kind}, {shows}")
    if dealer.rng.random() < data.get("rumour_chance", 0):
        lines.append("  rumour: " + rumour(dealer))
    return "\n".join(lines)


# ── check ────────────────────────────────────────────────────────────────────

CARD_RE = re.compile(r'\(\s*"([^"]+)"\s*,\s*\[(.*?)\]\s*\)', re.S)
SECTION_RE = re.compile(r"^\s{2}(events|powers|people|places|objects):\s*\($", re.M)


def cards_by_section(text):
    sections = {}
    marks = list(SECTION_RE.finditer(text))
    for i, m in enumerate(marks):
        end = marks[i + 1].start() if i + 1 < len(marks) else len(text)
        sections[m.group(1)] = CARD_RE.findall(text[m.end():end])
    return sections


def sentences(body):
    body = re.sub(r"\s+", " ", body).strip()
    return [s for s in re.split(r"(?<=[.!?])\s+(?=[A-Z\"])", body) if s]


def check(path):
    text = Path(path).read_text()
    sections = cards_by_section(text)
    out = [f"check: {path}"]
    for section, cards in sections.items():
        if not cards:
            continue
        out.append(f"\n{section} ({len(cards)} cards)")
        openers, closers, phrases, lengths = Counter(), Counter(), Counter(), []
        if section == "powers":
            # Goal and motivation are fixed sentences shared by every case;
            # only the case's own "Signs here:" part can repeat by accident.
            cards = [(name, body.split("Signs here:", 1)[-1]) for name, body in cards]
        for _, body in cards:
            ss = sentences(body)
            lengths.append(len(ss))
            for s in ss:
                words = re.findall(r"[A-Za-z']+", s)
                if len(words) >= 2:
                    openers[" ".join(words[:2]).lower()] += 1
            last = re.findall(r"[A-Za-z']+", ss[-1]) if ss else []
            closers[" ".join(last[:3]).lower()] += 1
            low = body.lower()
            for p in WATCH_PHRASES:
                if re.search(rf"\b{re.escape(p)}\b", low):
                    phrases[p] += 1
        n = len(cards)
        out.append(f"  sentences per card: {lengths}")
        hits = [f'"{p}" {c}/{n}' for p, c in phrases.most_common() if c >= max(2, n // 2)]
        if hits:
            out.append("  phrase on many cards: " + ", ".join(hits))
        rep = [f'"{o}" x{c}' for o, c in openers.most_common() if c >= 3]
        if rep:
            out.append("  repeated sentence openers: " + ", ".join(rep))
        # Where does the mystery/oddity land? Flag when every card ends alike.
        close_kinds = Counter()
        for _, body in cards:
            ss = sentences(body)
            last = ss[-1].lower() if ss else ""
            if "will not say" in last or "won't say" in last:
                close_kinds["ends on 'will not say'"] += 1
            elif re.search(r"\b(say|says|would)\b", last):
                close_kinds["ends on talk/verdict"] += 1
        for kind, c in close_kinds.items():
            if c >= max(2, n - 1):
                out.append(f"  same ending: {kind} on {c}/{n}")
    return "\n".join(out)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("what", choices=sorted(NODES) + ["check", "reset"])
    ap.add_argument("file", nargs="?", help="leaflet .typ for check")
    ap.add_argument("--case", help="case slug; keeps picks from repeating inside that case")
    ap.add_argument("--count", type=int, default=1)
    ap.add_argument("--seed", type=int, help="fixed random seed")
    ap.add_argument("--no-save", action="store_true", help="don't record picks")
    args = ap.parse_args()

    if args.what == "check":
        if not args.file:
            ap.error("check needs a .typ file")
        print(check(args.file))
        return
    if args.what == "reset":
        if not args.case:
            ap.error("reset needs --case")
        (STATE_DIR / f"{args.case}.json").unlink(missing_ok=True)
        print(f"forgot picks for {args.case}")
        return

    dealer = Dealer(args.case, random.Random(args.seed), save=not args.no_save)
    print("\n\n".join(spec(args.what, dealer) for _ in range(args.count)))
    dealer.save()


if __name__ == "__main__":
    main()
