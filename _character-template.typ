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

  // Language of the fixed text: "en" or "pt" (see _strings.typ)
  lang:        "en",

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
  show: page-setup.with(palette, lang: lang)
  let s = strings.at(lang)
  let c = s.character
  let (
    hrule, deco-rule, section-head, note-item, rule-item, numbered-item, callout,
    icon-row, typed, write-area, panelled, cover-kicker, cover-title, back-cover-verses, cover-frame,
  ) = kit(palette, lang: lang)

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
            align(center + horizon, typed(upper(c.press-plate), size: 7pt))
          }
        })
        v(4.4mm, weak: true)
        pad(x: 1mm, grid(
          columns: (1fr, auto),
          typed(upper[#c.file-photo · #name], size: 5.8pt, fill: dark-accent),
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
    s.agency,
  ))

  // Page 1 · centre column ─── BACK
  let panel-back = panelled(
    back-cover-verses("The Four Foxes", c.verses),
    s.diceless,
  )

  // Page 1 · left column ─── FLAP: Player/Character + Playing Diceless
  let panel-rules-playing = panelled(
    {
      set text(size: 8.75pt)
      section-head(c.player-head)
      c.player.join(v(0.25em))

      section-head(c.diceless-head)
      c.diceless.join(v(0.25em))

      section-head(c.costs-head)
      for (icon-name, (title, text)) in c.costs { icon-row(icon-name, title, text) }

      section-head(c.clock-head)
      c.clock
    },
    c.flap-footer,
  )

  // Page 2 · left column ─── HOW TO PLAY + QUICK REFERENCE
  let panel-play-guide = panelled(
    {
      section-head((c.play-head)(name))
      c.play-intro
      v(0.3em)
      for item in play-notes { note-item(item) }

      v(0.4em)
      callout(label: c.quick-head, {
        set text(size: 8.5pt)
        for item in c.quick { rule-item(item) }
      })
      write-area(c.notes-head, hint: c.notes-hint)
    },
    c.play-footer,
  )

  // Page 2 · centre column ─── PERSONAL PARTICULARS + QUIRKS & PERKS
  let panel-particulars = panelled(
    {
      section-head(c.particulars-head)
      for (i, item) in particulars-items.enumerate() { numbered-item(i + 1, item) }
      write-area(c.damage-area, hint: c.damage-hint)
    },
    c.particulars-footer,
  )

  // Page 2 · right column ─── RULES: Personal Particulars + Damage
  let panel-rules-system = panelled(
    {
      set text(size: 8.75pt)
      section-head(c.particulars-head)
      c.particulars
      callout(label: c.absolute-head, {
        set text(size: 8.6pt)
        c.absolute
      })
      c.no-sudden-death

      section-head(c.damage-head)
      c.damage.join(v(0.2em))
      v(0.2em)
      for item in c.damage-rules { rule-item(item) }

      section-head(c.example-head)
      for (who, line) in c.example {
        block(above: 0.85em, below: 0.85em)[*#who:* "#line"]
      }
      v(0.35em)
      c.fails
    },
    c.rules-footer,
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
