// Case Leaflet — The Four Foxes, 1926
// Thunder Over Pell Street
//
// Layout and print instructions live in ../_case-template.typ.

#import "../_case-template.typ": case-leaflet

#show: case-leaflet.with(
  // ── Colour palette ───────────────────────────────────────────────────────
  accent:      rgb("4d6b62"),
  dark-accent: rgb("304841"),
  dim:         rgb("5f6663"),
  footer-dim:  rgb("6a716d"),
  text-col:    rgb("211b18"),

  // ── Cover ────────────────────────────────────────────────────────────────
  title:       ("Thunder Over", "Pell Street"),
  tagline:     ["Lantern silk, tong pistols, wedding drums, and an old storm demanding a bride."],
  summary:     [A wedding procession breaks apart under gunfire and thunder. The missing bride is wanted by tong collectors, municipal raiders, and a courtier from another age who means to step back into flesh before dawn.],
  use-when:    [Use it when you want crowded streets, comic bravado, and a hidden sorcery rotting beneath civic order.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [Because this case borrows from a film, the same district can produce very different mysteries depending on which three nodes reach the table first.],
  seeds: (
    ("Wedding Seed", [The Runaway Bride + Mott Street Wedding Hall + The Jade Marriage Seal. The closest version to the film: kidnappers, impossible weather, and a ceremony that must not be completed.]),
    ("Tong Seed", [The Tong Treasurer + The Funeral Gunfight + The Storm Bottle. A rougher underworld case of debts, kidnappings, and ritual leverage bought with street muscle.]),
    ("Occult Seed", [The Herbalist Cellar + The Magistrate in Exile + The Black-Lacquer Spectacles. A slower case of false funerals, hidden courts, and old gods trying to rent bodies in the modern city.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [A bride disappears from a public procession in Chinatown, and the quarter turns instantly theatrical: tong guards at every doorway, police wagons circling for a raid, and whispers that the missing girl is meant for a marriage no priest would recognize. Beneath the racket lies an ancient court of wind and thunder trying to wear the city like a borrowed suit.],
  tone: (
    [Rain on lacquered brick, ceiling-fan hum, funeral paper turning to paste in the gutter, and telephone wires singing before lightning lands.],
    [Public chaos in the foreground; old ceremonial dread just behind it.],
  ),
  events: (
    ("The Wedding Procession Shattered", [cymbals, silk banners, pistols in the crowd, and the bride gone between one drumbeat and the next.]),
    ("The Funeral Gunfight", [mourners ducking for cover while the dead are used as a screen for a snatch and exchange.]),
    ("The Rooftop Storm Rite", [wind rising above the telegraph lines, lanterns blowing out, and a marriage altar set under open sky.]),
  ),
  powers: (
    ("The Storm Court", [regain flesh, title, and obedience by completing a marriage under thunder.]),
    ("The River Tongs", [own the quarter's routes, debts, and safe houses by deciding who may pass alive.]),
    ("The Municipal Vice Office", [turn panic into raids, informants, and permanent leverage over the district.]),
  ),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Runaway Bride", [Powder-pale, sharp-eyed, and still wearing pearls in one ear. Her wedding silk is torn for speed, not tragedy, and she keeps looking upward when thunder speaks.]),
    ("The Tong Treasurer", [A narrow man in a precise suit, carrying a folded umbrella like a sceptre. His smile is polite, brief, and never meant for equals.]),
    ("The Magistrate in Exile", [Yellowed skin stretched fine over old bones, immaculate nails, cloud-embroidered sleeves, and spectacles dark enough to hide whether he still has human eyes.]),
    ("The Herbalist Widow", [Gray hair pinned hard, ink on the cuffs, camphor on the hands. She looks tired until anyone lies in her shop, and then she looks dangerous.]),
    ("The Police Interpreter", [Round hat, city shoes, notebook always ready. He carries himself like a civil servant and watches rooms like a man paid twice.]),
  ),
  places: (
    ("Mott Street Wedding Hall", [Red paper banners, steaming platters, family altars, and the smell of roast duck turning sharp with cordite. Festive one instant, violated the next.]),
    ("Pell Street Arcade", [Wet paving, hanging signs, caged songbirds, and too many upstairs windows. Narrow, public, and perfect for losing or finding someone.]),
    ("The Herbalist Cellar", [Dry roots overhead, porcelain jars in ranks, bitter smoke, and one locked inner door that the walls seem to lean away from.]),
    ("The Telephone Exchange Roof", [Water towers, wires, brick parapets, and a city spread out below like a listening machine. Exposed, windy, and too close to the sky.]),
    ("The River Tunnel Dock", [Black water under stone arches, coal grit, ropes swollen with damp, and launches that come and go without registry lights.]),
  ),
  objects: (
    ("The Jade Marriage Seal", [A thumb-sized cylinder of dark green jade, cold even in a closed hand, carved with cloud-bands and one tiny crack through the base.]),
    ("The Storm Bottle", [A clear medicine flask wired in brass, half full of gray vapor, warm at the neck, and faintly bright whenever the weather turns.]),
    ("The Black-Lacquer Spectacles", [Round dark lenses in a fine folding frame, glossy as wet ink, with silver hinges worked into miniature thunderheads.]),
    ("The Paper Funeral Effigy", [A pasted paper servant in painted silks, nearly man-height, singed at the edges, and stiffened by damp until it feels disturbingly heavy.]),
    ("The Brass Thunder Key", [A long ceremonial key with jagged teeth, scorched finger-marks, and a ring shaped like a coiling dragon around an empty hole.]),
  ),
)
