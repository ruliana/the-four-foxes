// Case Leaflet — The Four Foxes, 1926
// The Ark Beneath the Sand
//
// Layout and print instructions live in ../_case-template.typ.

#import "../_case-template.typ": case-leaflet

#show: case-leaflet.with(
  // ── Colour palette ───────────────────────────────────────────────────────
  accent:      rgb("7a6040"),
  dark-accent: rgb("55402a"),
  dim:         rgb("6a6157"),
  footer-dim:  rgb("70675d"),
  text-col:    rgb("241d19"),

  // ── Cover ────────────────────────────────────────────────────────────────
  title:       ("The Ark Beneath", "the Sand"),
  tagline:     ["Dust, scripture, aircraft fuel, and a box that should have stayed buried."],
  summary:     [A sacred chest, an old desert map, rival diggers, and foreign agents with official backing. This case wants crowded streets, rooftop escapes, snapped loyalties, and the slow realization that some relics are not lost — only waiting.],
  use-when:    [Use it when you want pulp adventure pushed right up against holy dread.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [Because this case borrows from a film, the method is worth showing plainly: change the three starting nodes and the same material produces a very different mystery.],
  seeds: (
    ("Adventure Seed", [The Archaeologist + The Desert City + The Sealed Ark. Rival diggers, foreign agents, a buried chamber, and a sacred chest. This is the version closest to the film.]),
    ("Night Seed", [The Café Proprietor + The Museum Heist + The Bronze Medallion. The desert expedition will lead back to the museum: collectors, thieves, rooftop chases, and a relic changing hands across one feverish night.]),
    ("Occult Seed", [The University Office + The Ancient Covenant + The Crystal Staff Head. A slower case of forged translations, hidden societies, and revelation arriving in libraries before it ever reaches the sand.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [A relic from scripture has resurfaced in fragments: notes, testimony, a stolen medallion, and the claim that a buried chamber lies somewhere under impossible amounts of sand. Everyone near it speaks as if treasure and judgment were the same thing.],
  tone: (
    [Heat shimmer, brass fittings, stale tomb air, and engines that sound too fragile to fly.],
    [Adventure in the foreground; sacrilege close behind it.],
  ),
  events: (
    ("The Museum Heist", [a replacement artifact, traps, and a relic vanishing into private hands.]),
    ("The Desert Dig", [a buried chamber opened at exactly the wrong moment, under exactly the wrong banner.]),
    ("The Airfield Transfer", [engines idling, armed trucks, a sealed chest, and a departure timed to outrun questions.]),
  ),
  powers: (
    ("The Foreign Occult Bureau", [recover the relic first, carry it home under armed escort, and turn awe into state power.]),
    ("The Ancient Covenant", [remain sealed, feared, and buried until violation forces judgment.]),
    ("The Patrons of Empire", [own the impossible thing before a rival nation, museum, or collector can display it.]),
  ),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Archaeologist", [Sunburned, tired-eyed, and never entirely clean. He looks like a lecturer until the fists, rope burns, and old scars make the truth obvious.]),
    ("The Café Proprietor", [Dark hair, steady hands, a stubborn mouth, and the posture of someone who has already survived the worst night in the quarter. A firearm is never far away.]),
    ("The Rival Antiquarian", [Cream linen, polished boots, perfect manners, and a smile that belongs on a jackal. He is elegant in camps, tombs, embassies, and firing lines alike.]),
    ("The Desert Excavator", [Broad, weathered, warm-eyed, and built like a laborer who learned patience before language. He reads stone, sand, and people quickly.]),
    ("The Foreign Officer", [Immaculate uniform, gloves in the heat, and a voice too calm for the things he orders. He treats sacred ground like seized property.]),
  ),
  places: (
    ("The University Office", [Book dust, rain on the window, chipped statuary, and crates no one has opened in years. Respectability stretched over obsession.]),
    ("The Courtyard Café", [Shade cloth, bitter coffee, card smoke, ceiling fans, and conversations that go quiet one table too early. Public, intimate, and full of watching eyes.]),
    ("The Desert City", [White walls, awnings, flies, market cries, rooftop silhouettes, and heat so severe it makes everyone seem half unreal.]),
    ("The Buried Chamber", [Painted stone, stale air, stacked centuries, and the unnerving feeling that every warning was written for exactly this moment.]),
    ("The Desert Airfield", [Canvas wings, fuel stink, blown sand, shouted orders, and cargo that leaves before anyone agrees they saw it. Harsh, temporary, and exposed.]),
  ),
  objects: (
    ("The Gold Idol", [A squat golden figure with deep eye sockets, delicate hands, and a stillness that feels patient rather than peaceful.]),
    ("The Bronze Medallion", [A palm-sized disk, worn smooth at the edges, engraved on both faces, and pierced clean through the middle.]),
    ("The Crystal Staff Head", [A small bronze fitting clasping a clear stone lens, fine enough to look ceremonial and precise enough not to be decorative.]),
    ("The Sealed Ark", [A rectangular cedar coffer plated in dull gold, borne on long poles, its lid crowded with winged figures and hammered script.]),
    ("The Desert Map Fragments", [Brittle paper, faded measurements, marginal notes in several hands, and sand ground permanently into every fold.]),
  ),
)
