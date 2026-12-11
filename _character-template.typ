// Trifold A4-landscape character leaflet template for The Four Foxes RPG.
//
// Shared fonts and helpers live in _style.typ; print formats, fold
// instructions and panel geometry in _print.typ.
//
// Page 1 — outside:  FLAP: player rules  | BACK: agency mark + verses | COVER: name, photo, motto
// Page 2 — inside:   HOW TO PLAY + quick ref | PERSONAL PARTICULARS + quirks & perks | RULES: particulars + damage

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
  let (
    hrule, deco-rule, section-head, note-item, rule-item, numbered-item, callout,
    icon-row, typed, write-area, panelled, cover-kicker, cover-title, back-cover-verses, cover-frame,
  ) = kit(palette)

  // ── Panel definitions ─────────────────────────────────────────────────────

  // Page 1 · right column ─── COVER
  let photo-h = 59mm
  let panel-cover = cover-frame(panelled(
    {
      align(center)[
        #cover-kicker()
        #cover-title(name, max-size: 24pt, tracking: 1pt)
        #v(0.15em)
        #text(size: 9.4pt, fill: dim, style: "italic")[“#nickname”]
        #v(0.5em)
      ]
      // Photo: double frame with a typed caption strip.
      block(width: 100%, stroke: 1.2pt + accent, inset: (x: 1.3mm, top: 1.3mm, bottom: 2.2mm), {
        block(width: 100%, height: photo-h, clip: true, stroke: 0.4pt + accent, fill: manila, {
          if portrait != none {
            align(center + horizon, image(portrait, height: 100%))
          } else {
            align(center + horizon, typed([PRESS PLATE], size: 7pt))
          }
        })
        v(4.4mm, weak: true)
        pad(x: 1mm, grid(
          columns: (1fr, auto),
          typed([FILE PHOTO · #upper(name)], size: 5.8pt, fill: dark-accent),
          typed([1926], size: 5.8pt, fill: dark-accent),
        ))
      })
      v(1.3em)
      // Motto as a pull quote.
      align(center, block(width: 92%, {
        place(top + left, dx: -1.2em, dy: -0.55em, text(font: deco-font, size: 26pt, fill: accent.lighten(55%))[“])
        text(font: display-font, size: 11pt, style: "italic", fill: motto-col)[#motto]
        v(0.2em)
        typed([— #upper(name)], size: 6.2pt)
      }))
      v(0.5em)
      deco-rule(length: 60%)
      v(0.5em)
      [
        #set text(size: 8.25pt)
        #set par(leading: 0.5em, justify: true)
        #description
      ]
    },
    [The Four Foxes Detective Agency],
  ))

  // Page 1 · centre column ─── BACK
  let panel-back = panelled(
    back-cover-verses("The Four Foxes", (
      [_...is a private detective agency_\
        _that ran from 1923 through 1951._],
      [_Four siblings, children of a renowned_\
        _explorer, ran the agency during_\
        _its whole existence._],
      [_Every case was an extraordinary one._],
    )),
    [Diceless Roleplaying · 1926],
  )

  // Page 1 · left column ─── FLAP: Player/Character + Playing Diceless
  let panel-rules-playing = panelled(
    {
      set text(size: 8.75pt)
      section-head("Player and Character")
      [When the rules say *you*, they mean *the player* deciding for the
      character. The player chooses and asks questions; the character may know,
      notice, or understand things the player doesn't.]
      v(0.25em)
      [When that matters, ask the GM: "what would my character know here?",
      "what do they notice?", "does my character think this is a bad idea?"
      The GM answers honestly from the character's skills, instincts, and
      experience.]

      section-head("Playing Diceless")
      [There are no dice or hidden target numbers. Say what your character does
      and ask what they think, notice, or expect. A trained brawler asks "do I
      think we can handle him?" An investigator asks "what stands out to me?"
      Then choose what to risk.]
      v(0.25em)
      [The tension is not whether the attempt counts — it is what it costs, how
      long it takes, and what damage it invites if you keep pushing.]

      section-head("The Four Costs")
      icon-row("time", "Time", [The clock runs. Others act first; a lead goes cold.])
      icon-row("exposure", "Exposure", [You are seen, remembered, or talked about.])
      icon-row("position", "Position", [You lose ground: cornered, separated, disarmed.])
      icon-row("damage", "Damage", [A quirk or perk that changes how you play.])

      section-head("The Story Is the Clock")
      [No rounds, durations, or healing rates: time is read from the story.
      A broken arm lasts through scenes close together and is gone if the next
      scene is a year later. The GM says how long a thing takes as part of its
      cost.]
    },
    [Player Rules · Diceless Play · Costs],
  )

  // Page 2 · left column ─── HOW TO PLAY + QUICK REFERENCE
  let panel-play-guide = panelled(
    {
      section-head("How to Play This Fox")
      [Useful angles to lean on — *not* marching orders. Follow them when they help; ignore them when the moment asks for something stranger.]
      v(0.3em)
      for item in play-notes { note-item(item) }

      v(0.4em)
      callout(label: "Quick Reference", {
        set text(size: 8.5pt)
        rule-item[Ask what your character would know, notice, or expect before you commit.]
        rule-item[If a listed Personal Particular applies, it holds. A *cannot* is never forced: find another route, another outcome, or another fox who can.]
        rule-item[The real risk is usually *time, exposure, position,* or *damage*. Ask which one you're about to pay.]
        rule-item[Danger is signaled before it turns disastrous. Pay attention, then decide whether to keep pushing.]
        rule-item[Damage becomes quirks or perks. It fades with story time and care; if ignored, it deepens and starts shaping your choices.]
      })
      write-area("Case notes", hint: [Names, leads, and what you owe whom.])
    },
    [Play Advice · Quick Reference],
  )

  // Page 2 · centre column ─── PERSONAL PARTICULARS + QUIRKS & PERKS
  let panel-particulars = panelled(
    {
      section-head("Personal Particulars")
      for (i, item) in particulars-items.enumerate() { numbered-item(i + 1, item) }
      write-area("Quirks & Perks · in pencil", hint: [Write each damage you take. Rub it out when it fades.])
    },
    [Your Particulars · Your Damage],
  )

  // Page 2 · right column ─── RULES: Personal Particulars + Damage
  let panel-rules-system = panelled(
    {
      set text(size: 8.75pt)
      section-head("Personal Particulars")
      [You have no attributes or dice. Everything beyond an average human is on
      your list: exceptional capabilities, hard limits, and the conditions that
      change what your fox can do.]
      callout(label: "Absolute", {
        set text(size: 8.6pt)
        [If a Particular applies, it holds. If one says you *cannot*, nobody can
        force it — not you, not the GM, not at any price.]
      })
      [No danger kills suddenly — the GM always signals how things are going.
      *Pay close attention.*]

      section-head("Damage")
      [Damage can be physical or psychological. *Fear is mind damage.* Each
      time you take damage, add a *quirk* — a limp, a weak grip, dizziness, a
      fixation, a compulsion — or a *perk*: damage that also opens something
      strange, like a whisper that is sometimes true.]
      v(0.2em)
      [Damage is not a number, and there is no limit to how much you can
      carry. Some passes within the scene — a daze, a fright. The rest fades
      with story time and care. Ignore it and keep pushing, and it snowballs:
      the limp gets worse, the whisper louder.]
      v(0.2em)
      [Nothing takes your fox out of the case without warning. That only
      happens if you keep pushing after the GM has said it is the price.]
      v(0.2em)
      rule-item[Let damage reshape how you act and what you dare.]
      rule-item[Choose damage that fits the fiction; repeated pressure can deepen the same wound instead of adding a neat new one.]
    },
    [Player Rules · Particulars · Damage],
  )

  // ── Render ────────────────────────────────────────────────────────────────

  trifold(
    flap: panel-rules-playing,
    back: panel-back,
    cover: panel-cover,
    inside: (panel-play-guide, panel-particulars, panel-rules-system),
  )

  body
}
