// Case Leaflet — The Four Foxes, 1926
// The Tournament at Black Reef
//
// Layout and print instructions live in ../_case-template.typ.

#import "../_case-template.typ": case-leaflet

#show: case-leaflet.with(
  // ── Colour palette ───────────────────────────────────────────────────────
  accent:      rgb("7a5a42"),
  dark-accent: rgb("553b2a"),
  dim:         rgb("6a625b"),
  footer-dim:  rgb("746c65"),
  text-col:    rgb("241c18"),

  // ── Cover ────────────────────────────────────────────────────────────────
  title:       ("The Tournament", "at Black Reef"),
  tagline:     ["Invitation cards, cliffside matches, hidden ledgers, and an island house where every guest is being judged."],
  summary:     [A private fighting exhibition draws gamblers, officers, heiresses, and spies to a fortified island just beyond the shipping lanes. The host promises sport; the estate is really measuring loyalty, fear, and usefulness.],
  use-when:    [Use it when you want stylish danger, physical bravado, and a closed circle full of secret agendas.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [The island can be entered through sport, espionage, or vice. Choosing a different opening trio changes who the real prey turns out to be.],
  seeds: (
    ("Tournament Seed", [The Veteran Boxer + The Cliffside Arena + The Enamel Invitation. Closest to the film: a competition, a hidden mission, and guests realizing the house has other uses.]),
    ("Spy Seed", [The House Musician + The Wireless Room + The Ledger of Silk Accounts. Signals, code phrases, and quiet movement through a building pretending to be only luxurious.]),
    ("Underworld Seed", [The Harbor Pilot + The Boathouse Corpse + The Dragon Cane. A dirtier case of smuggling routes, supply launches, and debts collected under tropical moonlight.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [A celebrated patron of sport invites selected guests to an island tournament beyond the harbor mouth. The matches are real enough, but the real business happens in side rooms, launch sheds, and locked galleries: blackmail, contraband, recruitment, and the sorting of who can be bought, broken, or quietly removed.],
  tone: (
    [Sea salt on polished stone, silk jackets over bruised ribs, gramophone music carried through humid corridors, and applause that feels like surveillance.],
    [Elegant hospitality in the foreground; coercion and criminal logistics behind every curtain.],
  ),
  events: (
    ("The Opening Exhibition", [lanterns, bookmakers, white suits, and one match arranged less to entertain than to test obedience.]),
    ("The Boathouse Corpse", [a body hidden among fuel drums and skiffs, found just before the tide can do its work.]),
    ("The Midnight Search", [shutters closed, house lamps lowered, and guards turning guest rooms inside out for one missing document.]),
  ),
  powers: (
    ("The Island Host", [turn spectacle into loyalty, leverage, and exportable violence.]),
    ("The Foreign Syndicate", [move narcotics, weapons, and trained muscle through sporting fronts and coastal routes.]),
    ("The Patriot Circle", [expose collaborators without letting the scandal touch their own patrons.]),
  ),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Island Host", [Immaculate dinner jacket, lacquered hair, courteous hands, and the smiling stillness of a man who has had people beaten for less than boredom.]),
    ("The Veteran Boxer", [Broken nose, formal manners, cheap cufflinks polished to a shine, and shoulders that remain half lifted even at rest.]),
    ("The House Musician", [Satin gown, cigarette holder, and a voice soft enough to hide that she notices every entrance and every changed face in the room.]),
    ("The Harbor Pilot", [Sun-browned skin, cap low, rope-burned palms, and the wary expression of a man who knows exactly how many armed launches serve the island.]),
    ("The Woman in White Gloves", [Tailored linen, careful lipstick, and a walk precise enough to suggest drill rather than elegance. She appears to be a hostess until doors need closing.]),
  ),
  places: (
    ("The Cliffside Arena", [White canvas awnings, sea glare, ring ropes drying stiff with salt, and spectators close enough to smell blood when a fall comes hard.]),
    ("The Orchid Courtyard", [Lantern light on wet stone, clipped plants, hidden speakers for music, and servants passing silently through the perfume-heavy dark.]),
    ("The Guest Wing", [Ceiling fans, travel trunks, locked writing desks, and windows designed for the view rather than the escape. Plush, temporary, and watched.]),
    ("The Wireless Room", [Coils, valves, green pilot lamps, code books, and a humming tension that makes every message feel intercepted before it is sent.]),
    ("The Boathouse", [Fuel tins, damp planks, fishing nets, and launches bumping softly in the black water. Practical, hidden, and perfect for ugly work.]),
  ),
  objects: (
    ("The Enamel Invitation", [A heavy cream card edged in black enamel, embossed with a reef crest, and faintly scented with tobacco and sea salt.]),
    ("The Dragon Cane", [Malacca shaft, silver ferrule, and a carved dragon head grip worn smooth exactly where the thumb should rest.]),
    ("The Ledger of Silk Accounts", [A narrow bookkeeping volume bound in red cloth, with names in cipher and whole columns ruled in a second, more secret hand.]),
    ("The Weighted Gloves", [Soft leather hand wraps stitched over concealed shot pouches, supple enough to look ceremonial until they land.]),
    ("The Silver Signal Bell", [A palm-sized bell with a blackwood handle and a tone so fine and sharp it feels private even in a crowded room.]),
  ),
)
