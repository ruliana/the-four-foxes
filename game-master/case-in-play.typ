// Case in Play Leaflet — The Four Foxes, 1926
// One full case on the Case Board, from seed to Solve, beat by beat.
//
// Print formats, fold instructions and panel geometry live in ../_print.typ.
//
// Page 1 — outside:  FLAP: the case, the crew, how to read | BACK: agency mark + verses | COVER: title
// Page 2 — inside:   DIG (beats 1–5) | SETTLE (beats 6–9) | SOLVE + CLOSE (beats 10–12, the final board)

#import "../_style.typ": *

// ── Palette ──────────────────────────────────────────────────────────────────
// Same palette as the Case Board: this leaflet is its companion.

#let palette = make-palette(
  accent:      rgb("375c58"),
  dark-accent: rgb("253e3b"),
  dim:         rgb("6a6157"),
  footer-dim:  rgb("70675d"),
  text-col:    rgb("241d19"),
)
#let (accent, dark-accent, dim, footer-dim, text-col, ..) = palette

#show: page-setup.with(palette)
#let (
  hrule, deco-rule, section-head, note-item, rule-item, numbered-item, callout,
  typed, panelled, cover-kicker, cover-title, back-cover-verses, cover-frame,
) = kit(palette)

// ── Helpers ──────────────────────────────────────────────────────────────────

// Board line: what goes on the board, in typewriter.
#let board(body) = par(justify: false, text(font: typed-font, size: 6.9pt, fill: dark-accent, tracking: 0.3pt)[#body])

// Why line: the rule behind the move.
#let why(body) = text(size: 7.6pt, fill: dim, style: "italic")[#body]

// One beat of play: the story, the board, the rule.
#let beat(n, story, board-line, why-line) = numbered-item(n, stack(
  spacing: 0.62em,
  story,
  board(board-line),
  why(why-line),
), gap: 0.5em)

// Board snapshot: every string so far, then the loose ends.
#let snapshot(label, strings, loose) = callout(label: label, fill: white, {
  set par(leading: 0.55em)
  for st in strings { board(st) }
  v(0.15em)
  why[Loose: #loose]
})

// ── Panel definitions ─────────────────────────────────────────────────────────

// Page 1 · right column ─── COVER
#let panel-cover = cover-frame(panelled(
  {
    align(center)[
      #cover-kicker()
      #v(0.4em)
      #cover-title(("A Case", "in Play"), max-size: 24pt, gap: 0.15em, tracking: 1pt)
      #v(0.5em)
      #deco-rule(length: 60%)
      #v(0.5em)
      #text(font: display-font, size: 11pt, fill: dim, style: "italic")["Every pin, every string, and why."]
    ]
    v(1.4em)
    [
      #set text(size: 8.4pt)
      #set par(leading: 0.5em, justify: true)
      One case from _Thunder Over Pell Street_, played from its seed to its
      solution on the Case Board. Twelve beats, each one a lead the foxes
      follow, what it puts on the board, and the rule behind it.

      #v(0.45em)

      Read it alongside _The Case Board_ leaflet. It shows the rules
      working together: when to pin, when to string, when the case pushes
      back, when the GM settles the truth, and what a wrong accusation costs.

      #v(0.45em)

      The board here is the GM's. The players never see it; they only hear
      the story.
    ]
  },
  [The Four Foxes Detective Agency · 1926],
))

// Page 1 · centre column ─── BACK
#let panel-back-cover = panelled(
  back-cover-verses("The Four Foxes", (
    [_Nobody planned this case._],
    [_A bride ran. A seal went missing._\
        _A key turned up on the stairs._\
        _The strings did the rest._],
    [_Twelve leads, one truth,_\
        _and a storm coming in early._],
  )),
  [Diceless Roleplaying · 1926],
)

// Page 1 · left column ─── FLAP: THE CASE, THE CREW, HOW TO READ
#let panel-flap = panelled(
  {
    set text(size: 8.6pt)
    section-head("The Case")
    [A wedding procession on Pell Street walks into pistol fire on the wettest night of the spring. When the lanterns are relit, the bride is gone. Her family hires the Four Foxes to find her.]

    section-head("The Crew")
    note-item[*Moe* — senses danger and the supernatural: where and how bad, never what.]
    note-item[*Sam* — sober and given time, finds anything odd in a place.]
    note-item[*Lester* — given time, talks anyone into anything.]
    note-item[*Larry* — knows ancient history and old things.]

    section-head("How to Read a Beat")
    numbered-item("#", stack(spacing: 0.62em, [What the foxes do, in the story.], board[What goes on the board.], why[The rule behind it.]), gap: 0.5em)
    [Strings read _pin — label → pin_. A *loose end* is a pin with no strings. The limits: two strings per pin (three only when it makes sense), and never more than two loose ends.]

    section-head("The Seed")
    [The Wedding Seed from the case leaflet: the Runaway Bride, the Mott Street Wedding Hall, and the Jade Marriage Seal. The GM tells the players all three.]
    v(0.3em)
    board[The Bride — fled from → the Wedding Hall.\ The Jade Seal: loose. It vanished in the panic.]
  },
  [The Case · The Crew · The Seed],
)

// Page 2 · left column ─── DIG
#let panel-dig = panelled(
  {
    set text(size: 8.4pt)
    section-head("Dig", icon-name: "pin")
    beat(1, [The foxes reach the Wedding Hall. An uncle wrings his hands: the Tong Treasurer, Lew Kwan, paid for the whole banquet.],
      [Pin Lew Kwan, no strings.],
      [First time the players hear of him. Loose ends: the Seal and Lew Kwan, two. The limit.])
    beat(2, [Sam searches the hall. On the family altar, a ring of clean lacquer where something small and round stood.],
      [The Jade Seal — was taken from → the Wedding Hall.],
      [Investigating a pin gives a string; a Particular finds what is there. The hall now has two strings: full.])
    beat(3, [Lester spends an hour with the uncle and asks about Lew Kwan. The uncle lets it slip: Kwan paid the bride's family, not just the caterer.],
      [Lew Kwan — paid a dowry for → the Bride.],
      [Asking someone about a pin investigates it. The uncle matters to no one, so he never goes on the board.])
    beat(4, [The foxes argue over what a tong wants with a bride. Fire bells clang two streets over, and the rain smells of burning roots.],
      [Push back: pin the Herb Shop Burned. Loose.],
      [The scene stalled. One pin, no string, and the bells telegraph it.])
    beat(5, [Moe goes back into the Wedding Hall for another look.],
      [Pin the Brass Thunder Key, no strings.],
      [The hall is full, so investigating it pins something new: a key on the back stairs, scorched with small fingerprints.])
    snapshot("The board after beat 5", ([The Bride — fled from → the Wedding Hall.], [The Jade Seal — was taken from → the Wedding Hall.], [Lew Kwan — paid a dowry for → the Bride.],), [the Herb Shop Burned, the Brass Thunder Key.])
  },
  [Dig · Beats 1–5],
)

// Page 2 · centre column ─── SETTLE
#let panel-settle = panelled(
  {
    set text(size: 8.4pt)
    section-head("Settle", icon-name: "lens")
    beat(6, [Larry turns the key over. A Canton locksmith's work, made for the sealed doors herbalists keep under their shops.],
      [The Key — fits the black door in → the Herbalist Cellar.],
      [The cellar is new. Loose ends were at the limit, so it goes on already strung.])
    beat(7, [In the ashes of the herb shop, Moe goes cold. Something huge and angry, up and to the east — toward the telephone exchange. Larry kicks through the ashes too, and finds nothing old.],
      [Pin Something over the Exchange. Loose.],
      [Sensing the occult pins something unnamed; what it is comes later. Larry's lore has nothing to work on, so it finds nothing.])
    callout(label: "The GM settles", [
      #set text(size: 8.2pt)
      The GM can now name a who, what, and why that fits every string told so far. *Who:* the Magistrate in Exile, a courtier of the Storm Court. *What:* he bought the bride through Lew Kwan, to finish a marriage under thunder and wear her body. She stole the seal and hid in the herbalist's cellar; he burned the shop to drive her out. *Why:* the Court wants living bodies again.

      #v(0.2em)
      #why[Nothing told contradicts it. Untold strings are still free; from now on they lead here.]
    ])
    beat(8, [Lester takes Lew Kwan to lunch and lets him talk.],
      [Lew Kwan — brokered the match for → the Magistrate in Exile.],
      [The Magistrate is new, and the board is at its limit: he goes on strung. Lew Kwan is full.])
    beat(9, [The key turns in the black door. Cracked jars, small burned handprints, and in a jar of dried roots, the seal. Sam wants to search the cellar again.],
      [The Jade Seal — is hidden in → the Herbalist Cellar.],
      [The cellar has given its all, and the GM says so: there is nothing else to find here. The bride has been and gone; the foxes hold the seal.])
    snapshot("The board after beat 9", ([The Bride — fled from → the Wedding Hall.], [The Jade Seal — was taken from → the Wedding Hall.], [Lew Kwan — paid a dowry for → the Bride.], [The Key — fits the black door in → the Herbalist Cellar.], [Lew Kwan — brokered the match for → the Magistrate.], [The Jade Seal — is hidden in → the Herbalist Cellar.],), [the Herb Shop Burned, Something over the Exchange.])
  },
  [Settle · Beats 6–9],
)

// Page 2 · right column ─── SOLVE + CLOSE
#let panel-solve = panelled(
  {
    set text(size: 8.4pt)
    section-head("Solve", icon-name: "string")
    beat(10, [Climbing out of the cellar costs the foxes an hour. Across the arcade, men in robes two centuries out of fashion are watching, and they smell of smoke.],
      [Push back: the Magistrate — set → the Herb Shop Burned.],
      [A cost was paid. One string, no pin, and the watchers telegraph it.])
    beat(11, [The players accuse Lew Kwan: he sold the bride and burned the shop for the insurance. Wrong. Thunder rolls out of a clear sky.],
      [The culprit's move: pin the Rooftop Storm Rite.],
      [A wrong accusation is a cost: the real culprit gets a move.])
    beat(12, [Larry reads the chalked characters on the exchange parapet. An exiled court of wind and thunder.],
      [Something over the Exchange is the Storm Court. The Storm Court — is waiting at → the Rite.],
      [Investigating the unnamed pin names it. No loose ends left.])
    callout(label: "Solved", [
      #set text(size: 8.2pt)
      The players name the Magistrate, for the Storm Court: he bought the bride to finish a marriage under thunder and take her body, and burned the shop to drive her out. It matches. The twist was _the truth behind the truth._
    ])
    section-head("Close")
    [Before dawn, the foxes climb the exchange roof with the seal in Larry's pocket. That scene is play, not example.]
    snapshot("The final board", ([The Bride — fled from → the Wedding Hall.], [The Jade Seal — was taken from → the Wedding Hall.], [Lew Kwan — paid a dowry for → the Bride.], [The Key — fits the black door in → the Herbalist Cellar.], [Lew Kwan — brokered the match for → the Magistrate.], [The Jade Seal — is hidden in → the Herbalist Cellar.], [The Magistrate — set → the Herb Shop Burned.], [The Storm Court — is waiting at → the Rooftop Storm Rite.],), [none.])
  },
  [Solve · Close · Beats 10–12],
)

// ── Render ────────────────────────────────────────────────────────────────────

#trifold(
  flap: panel-flap,
  back: panel-back-cover,
  cover: panel-cover,
  inside: (panel-dig, panel-settle, panel-solve),
)
