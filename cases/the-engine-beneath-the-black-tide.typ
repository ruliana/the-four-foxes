// Case Leaflet — The Four Foxes, 1926
// The Engine Beneath the Black Tide
//
// Layout and print instructions live in ../_case-template.typ.

#import "../_case-template.typ": case-leaflet

#show: case-leaflet.with(
  // ── Colour palette ───────────────────────────────────────────────────────
  accent:      rgb("53697c"),
  dark-accent: rgb("37495a"),
  dim:         rgb("626b73"),
  footer-dim:  rgb("707780"),
  text-col:    rgb("1c1a1a"),

  // ── Cover ────────────────────────────────────────────────────────────────
  title:       ("The Engine Beneath", "the Black Tide"),
  tagline:     ["Phosphor wakes, broken hulls, brass lungs, and a vessel the newspapers cannot admit exists."],
  summary:     [Ships return peeled open from below, and the survivors speak of a steel creature moving under the fog. Somewhere offshore, a gentleman commander wages private war from an impossible engine of brass, iron, and grievance.],
  use-when:    [Use it when you want sea wonder, salvage greed, and the claustrophobic dread of going too far beneath the surface.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [This adaptation can begin as adventure, conspiracy, or maritime myth. Change the starting trio and the same sea becomes a very different case.],
  seeds: (
    ("Salvage Seed", [The Salvage Diver + The Wreck Field + The Mother-of-Pearl Chart. Closest to the novel: a hidden vessel, scientific wonder, and treasure drifting up from ruined ships.]),
    ("Political Seed", [The Admiralty Claims Office + The Harbor Laboratory + The Electrum Harpoon. A quieter case of cover-ups, patents, and every recovered fragment vanishing into official lockers.]),
    ("Mythic Seed", [The Drowned Cathedral + The Deep Choir + The Pressure Lantern. The engine becomes only one answer to what is moving below the black tide.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [Cargo steamers are being crippled without warning, pearl boats come back empty with their hulls torn open, and salvagers whisper that something intelligent is choosing what sinks and what survives. The most dangerous explanation is also the most human: a hidden commander in a submersible fortress, armed enough to challenge shipping companies and bitter enough to try.],
  tone: (
    [Cold spray, smoked brass, hissing valves, diving bells on wet timber, and a horizon that never feels empty.],
    [Romantic wonder undercut by pressure, secrecy, and the knowledge that iron can still drown.],
  ),
  events: (
    ("The Mail Steamer Broken Open", [passengers shivering on the rescue launch while the wreck wallows half cut apart and strangely selective in what it lost.]),
    ("The Pearl Auction Interrupted", [wet crates, armed bidders, and one lot that still smells of the trench.]),
    ("The Fog-Harbor Boarding", [a quiet launch alongside a larger ship, grapnels up, lamps hooded, and no shots until escape is impossible.]),
  ),
  powers: (
    ("The Exiled Commander", [wreck war-profiteers, imperial monopolies, and armed extraction wherever the sea can hide him.]),
    ("The Admiralty Claims Office", [classify the impossible, seize every recovered fragment, and keep the shipping lanes governable on paper.]),
    ("The Deep Choir", [draw iron, light, and dreaming minds steadily downward toward the trench.]),
  ),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Exiled Commander", [Black coat, sea-boots, clipped beard, and eyes lit by equal parts grief and contempt. He looks like a naval portrait that decided to walk out of its frame.]),
    ("The Salvage Diver", [Rubber-scarred hands, flattened nose, permanent squint, and the heavy rolling gait of a man who trusts decks less than ropes.]),
    ("The Natural Philosopher", [Perfect collar, notebook tied with oilcloth, and a face that brightens at danger only when it promises a specimen.]),
    ("The Harbor Commissioner", [Broad shoulders under civilian tweed, salt in the moustache, and the exhausted manner of a man trying to govern a thing he cannot report.]),
    ("The Pearl Smuggler", [Cream suit gone shiny at the elbows, pinkie ring, and a smile that reads welcoming until the counting starts.]),
  ),
  places: (
    ("The Breakwater Observatory", [Wind-shaken glass, damp charts, a brass telescope, and gulls beating at the panes. Official, lonely, and always one report behind the weather.]),
    ("The Harbor Laboratory", [Formalin, wet canvas, labeled jars, and tiled floors permanently slick with seawater. Precise, expensive, and never free of the smell of rot.]),
    ("The Wreck Field", [Floating spars, oil rainbow, lifebelts, and a cold chop that keeps offering up fragments not listed on any manifest.]),
    ("The Tidal Cave Dock", [Stone vaulting, hidden moorings, echoing chains, and an inward-running swell that makes every arrival feel clandestine.]),
    ("The Drowned Cathedral", [Columns visible only when the water turns green, schools of silver fish, and bells no surface hand could ring. Vast, patient, and inhumanly serene.]),
  ),
  objects: (
    ("The Mother-of-Pearl Chart", [A folding sea chart backed with shell veneer, iridescent in patches, marked over with depth figures in three different inks.]),
    ("The Electrum Harpoon", [A long balanced spear with barbs like fish-bones, pale metal fittings, and a cable eye rubbed smooth from repeated use.]),
    ("The Pressure Lantern", [A squat brass lamp in wire cagework, its glass thick as a bottle bottom and clouded with salt from within.]),
    ("The Diving Helmet", [Hammered copper, small round viewports, old dents left unpolished, and leather seals that still smell faintly of whale oil.]),
    ("The Black Glass Logbook", [A narrow ledger in waterproof covers, each page dark and glossy until the writing catches the light in silver strokes.]),
  ),
)
