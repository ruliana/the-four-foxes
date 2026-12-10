// Trifold A4-landscape character leaflet template for The Four Foxes RPG.
//
// Shared fonts, geometry and helpers live in _style.typ.
//
// PRINT INSTRUCTIONS
// ──────────────────
// 1. Print page 1 on one side of an A4 sheet (landscape).
// 2. Print page 2 on the reverse side (flip along the long edge).
// 3. Fold: right third folds in first, then left third folds over it.
//
// Page 1 — outside faces (left → right when sheet is flat):
//
//   ┌───────────────┬──────────────────────────┬───────────────┐
//   │  BACK COVER   │  RULES: Snapping +       │  COVER        │
//   │  agency blurb │  Playing Diceless        │  name + image │
//   │               │                          │  + motto +    │
//   │               │                          │  description  │
//   └───────────────┴──────────────────────────┴───────────────┘
//    ← back of      ← hidden (opens from back)   ← front face
//      leaflet                                      when folded
//
// Page 2 — inside faces (left → right when sheet is flat):
//
//   ┌───────────────────┬──────────────────────┬──────────────────────┐
//   │  HOW TO PLAY      │  PERSONAL            │  RULES: System       │
//   │  + quick ref      │  PARTICULARS         │  damage + quirks     │
//   └───────────────────┴──────────────────────┴──────────────────────┘
//    ← inside left        ← inside centre         ← inside right

#import "_style.typ": *

#let leaflet(
  // ── Colour palette (override per character) ─────────────────────────────
  accent:      rgb("6a5637"),
  dim:         rgb("6a6157"),
  dark-accent: rgb("4f3c28"),
  footer-dim:  rgb("70675d"),
  bg:          white,
  text-col:    rgb("241d19"),
  motto-col:   rgb("2d231d"),

  // ── Character data ────────────────────────────────────────────────────────
  name:        "Character",
  nickname:    "Nickname",
  description: [Character description.],
  motto:       "Motto.",
  portrait:    none,
  particulars-items: (),
  play-notes:  (),

  // Required by #show: template.with(…)
  body,
) = {

  let palette = make-palette(
    accent: accent,
    dim: dim,
    dark-accent: dark-accent,
    footer-dim: footer-dim,
    bg: bg,
    text-col: text-col,
    motto-col: motto-col,
  )
  show: page-setup.with(palette)
  let (hrule, section-head, note-item, rule-item, panelled, cover-kicker, cover-title, back-cover-verses) = kit(palette)

  // ── Leaflet-specific helpers ─────────────────────────────────────────────

  let particular-item(content) = note-item(content)
  let play-item(content) = note-item(content)

  let motto-block(motto-text) = align(center)[
    #hrule(length: 100%, weight: 0.55pt)
    #v(0.42em)
    #text(font: display-font, size: 10.7pt, style: "italic", fill: motto-col)[“#motto-text”]
    #v(0.28em)
    #text(size: 6.15pt, fill: dim, tracking: 2.05pt)[— #upper(name)]
    #v(0.42em)
    #hrule(length: 100%, weight: 0.55pt)
  ]

  // ── Panel definitions ─────────────────────────────────────────────────────

  // Page 1 · right column ─── COVER
  let panel-cover = panelled(
    {
      align(center)[
        #cover-kicker()
        #cover-title(name, size: 21.4pt, tracking: 0.85pt)
        #v(0.18em)
        #text(size: 8.9pt, fill: dim, style: "italic")[“#nickname”]
        #v(0.62em)
        #hrule(length: 72%, weight: 0.5pt)
      ]
      v(0.55em)
      if portrait != none {
        block(
          width: 100%,
          height: 68mm,
          clip: true,
          stroke: 0.75pt + accent,
          fill: white,
          inset: 0pt,
        )[
          #align(center + horizon)[
            #image(portrait, height: 100%)
          ]
        ]
      } else {
        rect(
          width: 100%,
          height: 68mm,
          stroke: 0.75pt + accent,
          fill: white,
        )[
          #align(center + horizon)[
            #text(size: 6.9pt, fill: dim, tracking: 2.2pt)[PRESS PLATE]
          ]
        ]
      }
      v(0.7em)
      motto-block(motto)
      v(0.65em)
      [
        #set text(size: 8.25pt)
        #set par(leading: 0.5em, justify: true)
        #description
      ]
    },
    [The Four Foxes Detective Agency],
  )

  // Page 1 · left column ─── BACK COVER
  let panel-back-cover = panelled(
    back-cover-verses("The Four Foxes", (
      [_...is a private detective agency_\
        _that ran from 1923 through 1951._],
      [_Four brothers, sons of a renowned_\
        _explorer, ran the agency during_\
        _its whole existence._],
      [_Every case was an extraordinary one._],
    )),
    [Diceless Roleplaying · 1926],
  )

  // Page 1 · centre column ─── RULES: Player/Character + Playing Diceless
  let panel-rules-playing = panelled(
    {
      section-head("Player and Character")
      [When the rules say *you*, they mean *the player* deciding for the
      character. The player and the character are not the same person: the
      player chooses and asks questions, while the character may know, notice,
      or understand things the player doesn't.]
      v(0.32em)
      [When that matters, ask the GM directly: "what would my character know
      here?", "what do they notice?", or "does my character think this is a bad
      idea?" The GM answers honestly from the character's skills, instincts,
      and experience.]

      section-head("Playing Diceless")
      [There are no dice or hidden target numbers. Say what your character does
      and ask what they think, notice, or expect. If they're a trained
      brawler, ask "do I think we can handle him?" If they're an investigator,
      ask "what stands out to me?" Then choose what to risk.]
      v(0.32em)
      [The tension is not whether the attempt counts — it is what it costs, how
      long it takes, and what damage it invites if you keep pushing.]

      section-head("The Four Costs")
      rule-item[*Time* — the clock runs. Others act first; a lead goes cold.]
      rule-item[*Exposure* — you are seen, remembered, or talked about.]
      rule-item[*Position* — you lose ground: cornered, separated, disarmed.]
      rule-item[*Damage* — a quirk or perk that changes how you play.]

      section-head("The Story Is the Clock")
      [No rounds, durations, or healing rates: time is read from the story.
      "Given enough time" means what the situation allows. A broken arm lasts
      through scenes close together and is gone if the next scene is a year
      later. The GM says how long a thing takes as part of its cost.]
    },
    [The Four Foxes Detective Agency · Diceless RPG],
  )

  // Page 2 · left column ─── HOW TO PLAY + QUICK REFERENCE
  let panel-play-guide = panelled(
    {
      section-head("How to Play This Fox")
      [Useful angles to lean on — *not* marching orders. Follow them when they help; ignore them when the moment asks for something stranger.]
      v(0.28em)
      for item in play-notes { play-item(item) }

      section-head("Quick Reference")
      rule-item[Ask what your character would know, notice, or expect before you commit.]
      rule-item[If a listed Personal Particular applies, it holds. A *cannot* is never forced: find another route, another outcome, or a brother who can.]
      rule-item[The real risk is usually *time, exposure, position,* or *damage*. Ask which one you're about to pay.]
      rule-item[Danger is signaled before it turns disastrous. Pay attention, then decide whether to keep pushing.]
      rule-item[Damage becomes quirks or perks. It fades with story time and care; if ignored, it deepens and starts shaping your choices.]
    },
    [Play Advice + Quick System Reference],
  )

  // Page 2 · centre column ─── PERSONAL PARTICULARS
  let panel-particulars = panelled(
    {
      section-head("Personal Particulars")
      for item in particulars-items { particular-item(item) }
    },
    [See Rules Panels for the Full System],
  )

  // Page 2 · right column ─── RULES: Personal Particulars + Damage
  let panel-rules-system = panelled(
    {
      section-head("Personal Particulars")
      [You have no attributes or dice. Everything beyond an average human is on
      your list: exceptional capabilities, hard limits, and the conditions that
      change what your fox can do. *Personal Particulars are absolute.* If one
      applies, it holds. If one says you cannot, nobody can force it — not you,
      not the GM, not at any price. No danger kills suddenly — the GM always
      signals how things are going. *Pay close attention.*]

      section-head("Damage")
      [Damage can be physical or psychological. *Fear is mind damage.* Each
      time you take damage, add a *quirk* — a limp, a weak grip, dizziness, a
      fixation, a compulsion — or a *perk*: damage that also opens something
      strange, like a whisper that is sometimes true or movement at the edge
      of your vision that is sometimes really there.]
      v(0.2em)
      [Damage is not a number to track, and there is no limit to how much you
      can carry. Some of it passes within the scene — a daze, a fright. The
      rest fades with story time and care: rest, a doctor, a quiet week. If
      you ignore it and keep pushing, it snowballs. The limp gets worse, the
      whisper gets louder, the compulsion gets harder to resist.]
      v(0.2em)
      [Nothing takes your fox out of the case without warning. That only
      happens if you keep pushing after the GM has said it is the price.]
      v(0.22em)
      rule-item[Let damage reshape how you act and what you dare.]
      rule-item[Ask the GM to sharpen or escalate ignored damage when the scene demands it.]
      rule-item[Choose damage that fits the fiction; repeated pressure can deepen the same wound instead of adding a neat new one.]
    },
    [Player Guidance on Back],
  )

  // ── Render ────────────────────────────────────────────────────────────────

  trifold(
    outside: (panel-back-cover, panel-rules-playing, panel-cover),
    inside:  (panel-play-guide, panel-particulars, panel-rules-system),
  )

  body
}
