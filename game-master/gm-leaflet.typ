// GM Leaflet — The Four Foxes, 1926
//
// Print formats, fold instructions and panel geometry live in ../_print.typ.
//
// Page 1 — outside:  FLAP: one action, start to finish | BACK: agency mark + verses | COVER: title + philosophy
// Page 2 — inside:   TELEGRAPHING & PERCEPTION | THE GM'S MOVES | GM TOOLS

#import "../_style.typ": *

// ── Palette ──────────────────────────────────────────────────────────────────

#let palette = make-palette(
  accent:      rgb("4d3a5c"),
  dark-accent: rgb("352840"),
  dim:         rgb("6a6157"),
  footer-dim:  rgb("70675d"),
  text-col:    rgb("241d19"),
)
#let (accent, dark-accent, dim, footer-dim, text-col, ..) = palette

#show: page-setup.with(palette)
#let (
  hrule, deco-rule, section-head, note-item, rule-item, numbered-item, callout, icon-row,
  typed, write-area, panelled, cover-kicker, cover-title, back-cover-verses, cover-frame,
) = kit(palette)

// ── Panel definitions ─────────────────────────────────────────────────────────

// Page 1 · right column ─── COVER
#let panel-cover = cover-frame(panelled(
  {
    align(center)[
      #cover-kicker()
      #v(0.6em)
      #cover-title("Game Master", max-size: 24pt, tracking: 1pt)
      #v(0.5em)
      #deco-rule(length: 60%)
      #v(0.5em)
      #text(font: display-font, size: 11pt, fill: dim, style: "italic")["Fit the story to the players."]
      #v(1.4em)
      #box(width: 22mm, height: 22mm, {
        place(center + horizon, circle(radius: 11mm, stroke: 1.2pt + accent))
        place(center + horizon, circle(radius: 9.6mm, stroke: 0.4pt + accent))
        place(center + horizon, icon("lens", accent, size: 10mm))
      })
      #v(1.2em)
    ]
    [
      #set text(size: 8.6pt)
      #set par(leading: 0.52em, justify: true)
      You plan neither the truth nor the path. You settle the truth when the case reveals it — then you steer. No dice, no randomness — only decisions and their costs.

      #v(0.3em)

      The players make choices. Your job is to make every choice feel real: present what is at stake, follow where they go, and let the consequences land.
    ]
    v(1fr)
    align(center, typed([EVERY TOOL IN THIS LEAFLET SERVES THAT CRAFT], size: 6.2pt, tracking: 1pt))
    v(0.4em)
  },
  [The Four Foxes Detective Agency · 1926],
))

// Page 1 · centre column ─── BACK
#let panel-back-cover = panelled(
  back-cover-verses("The Four Foxes", (
    [_This is a diceless game._],
    [_There are no rolls to hide behind._\
        _Every consequence is a choice —_\
        _made in the open, at the table,_\
        _with everyone watching._],
    [_You do not plan what happens._\
        _You plan what is at stake._\
        _The players drive._\
        _Your job is to follow_\
        _and make every choice matter._],
  )),
  [Diceless Roleplaying · 1926],
)

// Page 1 · left column ─── FLAP: ONE ACTION, START TO FINISH
// One step of the example: what is said, then the rule behind it.
#let step(n, said, why) = numbered-item(n, stack(
  spacing: 0.6em, said, text(size: 7.6pt, fill: dim, style: "italic")[#why],
), gap: 0.3em)

#let panel-example = panelled(
  {
    set text(size: 8.6pt)
    section-head("One Action, Start to Finish")
    [_Pier 17, after dark. Sam, sober, wants to search a shed. A watchman is on his rounds._]
    v(0.3em)
    step(1, [*Sam:* "I search the shed. What do I expect?"], [The player asks before risking anything.])
    step(2, [*GM:* "You will find whatever is there. It takes ten minutes, and the watchman is five away. Stay, and he sees your face. Or grab what is on the desk and go, and never know what you missed."], [Sam's Particular applies, so the search works. The price is exposure, or a poorer clue.])
    step(3, [*Sam:* "I stay."], [The player commits, knowing the price.])
    step(4, [*GM:* "Behind the door, a lease in Rose Kwan's name. Then a lantern in the doorway. He looks at you for a long moment, and blows his whistle."], [The clue and the cost both land. The cost opens a new complication.])
    step(5, [*GM:* "Men are running from the gate. Talk, hide, or take the window. Sober, you will get away, and badly hurt." *Sam:* "The window." *GM:* "You are clear. Your ankle is not. Write down a limp."], [A new choice, with the damage named before the jump.])

    section-head("When an Attempt Fails")
    rule-item[*It works* if an ordinary person could do it, or a Particular covers it, and the player accepts the price.]
    rule-item[*It fails* if a Particular says _cannot_, or if no ordinary person could do it and no Particular covers it. Say so before they commit, and offer another route.]

    callout(label: "Always", {
      set text(size: 8.3pt)
      [*The occult finds the foxes.* You do not introduce it; it arrives. NPCs are surprised. The foxes are not.]
      v(0.25em)
      [*Everything else is a guideline.* Particulars and telegraphing hold. Beyond them, fun is the only rule.]
    })
  },
  [One Action · When an Attempt Fails],
)

// Page 2 · left column ─── TELEGRAPHING & PERCEPTION
#let panel-telegraphing = panelled(
  {
    section-head("Telegraphing")
    [Signal before things turn dangerous. Use sensory cues:]
    callout(label: "Say it like this", {
      set text(style: "italic", size: 8.8pt)
      note-item[You heard something.]
      note-item[Something moved at the corner of your eye.]
      note-item[The air feels wrong here.]
      note-item[You don't feel the situation is right.]
    })
    [For physical danger, be direct but not certain: "this will hurt badly — it might break something." Give them the worst case. Let them decide.]
    v(0.32em)
    [There are no true ambushes. If something appears in the story, it has a reason. Everything is Chekhov's gun: place it deliberately, pay it off.]
    v(0.32em)
    [A fox with a danger-sensing Particular gets the warning first: before any cue reaches the others, and with where it is and how bad. Everyone else gets the cue when it becomes perceivable — late enough to cost something, never too late to choose.]

    section-head("Perception & Mind Damage")
    [You control what characters see, hear, and know — not what players decide. Keep those distinct.]
    v(0.32em)
    [For mind damage, narrate perceptions that may or may not be real. You can tell the player:]
    callout({
      align(center, text(font: display-font, size: 10pt, style: "italic", fill: dark-accent)["Some of what I am describing are hallucinations."])
    })
    [The tension is that they never know which ones.]
    v(0.32em)
    [In a world where the occult is real, the line between hallucination and supernatural truth is exactly where the horror lives. Use it.]
  },
  [Telegraphing · Perception · Mind Damage],
)

// Page 2 · centre column ─── THE GM'S MOVES
#let panel-moves = panelled(
  {
    section-head("Yes to the Goal")
    [Say yes to what the player wants, never to what a Particular forbids. A *"cannot"* is absolute: a fox who cannot win a fight never wins one. But there is always another way toward the goal — another route, another fox, a worse outcome. State what it will cost before the player commits — then let them decide.]
    v(0.32em)
    [Informed failure is good play. When everyone at the table knows the attempt is going to go badly, that shared anticipation is part of the fun. The player chose it knowing the cost.]

    section-head("Stakes & Choices")
    [The goal is not success or failure — it is an *interesting choice.* Ugly choices, the lesser of two evils, force real decisions and create memorable moments.]
    v(0.32em)
    [Set stakes clearly before commitment. Vague consequences feel arbitrary. Concrete ones feel fair, even when they hurt.]

    section-head("Costs & Snowball")
    [Every action has a cost:]
    v(0.2em)
    grid(columns: (1fr, 1fr), column-gutter: 0.6em, row-gutter: 0.3em,
      icon-row("time", "Time", [The clock runs.], size: 1.6em),
      icon-row("exposure", "Exposure", [Seen, remembered.], size: 1.6em),
      icon-row("position", "Position", [They lose ground.], size: 1.6em),
      icon-row("damage", "Damage", [A quirk or perk.], size: 1.6em),
    )
    [When a cost is paid, a new complication opens immediately. Never let the pressure fully drop until the core tension resolves.]
    v(0.32em)
    [The story is the clock. A broken arm lasts through scenes close together and is gone if the next scene is a year later. Say how long a thing will take as part of its cost.]
    v(0.32em)
    rule-item[Action → cost → new complication. Keep the chain alive.]
    rule-item[Damage that is ignored deepens. The limp gets worse. The whisper gets louder. Let it escalate.]
    rule-item[Relief between snowballs is earned, not given. Make the resolution feel like a breath.]
  },
  [Yes to the Goal · Stakes · Costs · Snowball],
)

// Page 2 · right column ─── GM TOOLS
#let panel-tools = panelled(
  {
    section-head("Particulars as Scenes", icon-name: "scene")
    [Pick two or more Particulars — from the same character or different ones — and ask: *what scene makes this combination interesting?*]
    v(0.32em)
    [Like combining mechanics in a puzzle game, the interaction creates possibility. You design the space; players surprise you with how they move through it.]
    v(0.32em)
    [Spotlight is natural and welcome. Some scenes belong to one fox. Some belong to all of them. Both are good. Every Particular should get its moment across the session.]

    section-head("Building Scenes")
    [Every scene needs one thing at stake. Make it visible before anyone acts: a decision that cannot wait, a clock that is running, a consequence already in motion.]
    v(0.32em)
    [Frame toward choice, not description. Tell the players what they see, what they sense, what is at risk. Then stop and let them drive.]
    v(0.32em)
    [When a scene goes somewhere you did not expect, that is the game working. Follow it. Your job is not to redirect the players toward what you planned — it is to make what they choose feel real.]
    v(0.32em)
    [Cut when the decisive moment is over. Move to the consequence immediately. Do not linger.]
    write-area("Scene prep", hint: [Particulars to combine next session, and what is at stake.])
  },
  [Particulars · Scene Design · Building Scenes],
)

// ── Render ────────────────────────────────────────────────────────────────────

#trifold(
  flap: panel-example,
  back: panel-back-cover,
  cover: panel-cover,
  inside: (panel-telegraphing, panel-moves, panel-tools),
)
