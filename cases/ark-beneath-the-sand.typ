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
  summary:     [A bronze medallion is stolen from a New York museum, and the professor who catalogued it disappears two days later. Rumour says both point to a chamber under the desert and a chest from scripture inside it. Foreign agents with diplomatic papers are already asking the same questions, with guns.],
  use-when:    [Use it for pulp adventure that travels: from a museum to a desert city, with rooftop chases, rival diggers, and holy dread when the lid finally moves.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [Three cards start a case. Pick a different three and the same relic gives a different mystery.],
  seeds: (
    ("Expedition Seed", [The Archaeologist + The Desert City + The Sealed Ark. Rival digs, foreign agents, and a race to a buried chamber, with the foxes a long way from home and nobody to call for help.]),
    ("Night Seed", [The Café Proprietor + The Museum Heist + The Bronze Medallion. One feverish night: collectors, thieves, and a relic changing hands until dawn. The desert stays a rumour, and the danger is the people who believe it.]),
    ("Library Seed", [The University Office + The Desert Map Fragments + The Crystal Staff Head. A slow case of forged translations and missing pages, where the revelation arrives in a library long before anyone reaches the sand.]),
  ),
  crossovers: (
    ("The Foreign Occult Bureau", [Born here; also in _The Glass Men of Bleak Arcade_ and _The Tournament at Black Reef_.]),
    ("The Black Reef Syndicate", [From _The Tournament at Black Reef_; also in _Thunder Over Pell Street_.]),
    ("The Mnemonic Market", [From _The Glass Men of Bleak Arcade_; also in _The Engine Beneath the Black Tide_.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [Three thousand years ago, the story goes, a chest of cedar and gold was buried under the desert so that no army could carry it again. In the spring of 1926 the pieces surface all at once: a stolen medallion, a professor's missing notebooks, map fragments sold across a café table, and a foreign survey team digging where no ruins are marked. Everyone near it talks as if treasure and judgment were the same thing.],
  tone: (
    [Heat shimmer, brass fittings, stale tomb air, and aeroplane engines that sound too fragile to fly.],
    [Adventure up front; sacrilege close behind it.],
  ),
  events: (
    ("The Museum Heist", [During an evening lecture the lights fail for ninety seconds. When they return, a bronze medallion is gone from its case and a crude copy lies in its place, still warm from casting.]),
    ("The Professor's Office Ransacked", [A university office turned over in the night: drawers on the floor, crates prised open, a lamp still burning. The professor's coat is on its hook. One page has been cut from his diary with a razor.]),
    ("The Café Shooting", [Shots in a courtyard café in the desert city. Tables overturned, a waiter wounded, a scrap of old map pinned under a coffee cup with a knife. The proprietor has locked the door and is reloading.]),
    ("The Desert Dig", [Foreign surveyors break into a painted chamber at dusk, under their own flag. The local workmen drop their tools and walk away without their pay. Under the sand, something has started to hum.]),
    ("The Airfield Transfer", [A sealed crate, two armed trucks, and a cargo aeroplane with its engines already running. Papers stamped by three governments. It leaves at first light, before anyone can ask what is inside.]),
  ),
  powers: (
    ("The Foreign Occult Bureau", [A foreign state office of scholars, soldiers, and clerks with diplomatic papers, cataloguing every miracle and relic it can reach. It wants impossible things in its vaults, turned into state power. It cannot act openly on foreign soil: every move must be deniable.]),
    ("The Black Reef Syndicate", [A criminal combine of shipping clerks, bankers, and hired muscle behind honest-looking fronts. It wants narcotics, weapons, relics, and people moving through its hands, and everyone owing it. It never acts without a contract, and it honours every contract it signs.]),
    ("The Mnemonic Market", [A trade with no premises: brokers, bottlers, and buyers who draw memory out of people and sell it in stoppered glass. It wants memory as alibi, leverage, and identity, and everyone's past for sale. It can only take a memory from someone asleep, drunk, or willing.]),
  ),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Archaeologist", [Dr. Ruth Calloway, forty, sunburned and never entirely clean, field khaki under a university gown. She lectures beautifully and fights dirty. She wants the chamber found before anyone in uniform finds it. She will not say what happened on her last expedition, or why she came home alone.]),
    ("The Café Proprietor", [Nadia Haddad runs the coolest café in the desert city and its warmest card game. Dark hair, steady hands, a revolver under the till. She has buried a husband and a partner and is in no hurry to add a third. She wants her debts cleared. She will not say what she keeps in the locked drawer behind the bar.]),
    ("The Rival Antiquarian", [Émile Brossard, cream linen, polished boots, perfect manners in five languages. He compliments a rival's work just before he steals it. He wants the find, the credit, and the photographs, in that order. He will not say who pays for his expeditions; he has never paid for one himself.]),
    ("The Desert Excavator", [Yusuf Rahman, broad, weathered, warm-eyed, foreman of forty workmen and friend to none of the foreigners. He reads stone, sand, and people faster than anyone in camp. He wants his men paid and alive. He will not say what his grandfather told him about the place they are digging.]),
    ("The Foreign Officer", [Major von Haldern, immaculate uniform, gloves in the heat, a voice too calm for the things he orders. He treats every holy site as seized property and every question as insolence. He wants the chest crated and flown out by first light. He will not say who he answers to, because officially nobody does.]),
  ),
  places: (
    ("The University Office", [End of a dim fourth-floor corridor: book dust, rain on the window, chipped statuary, crates no one has opened in years. The door is ajar and the radiator ticks. Someone has searched the desk thoroughly, and missed the false bottom in the lowest drawer.]),
    ("The Courtyard Café", [Shade cloth, bitter coffee, card smoke, ceiling fans. It is where foreigners in the desert city buy what they cannot ask for openly. Talk stops one table too early when strangers walk in. The pianist plays the same three songs, and changes their order when someone important arrives.]),
    ("The Desert City", [White walls, awnings, flies, market cries, and rooftops close enough to jump between. By noon the heat makes everyone look half unreal. Every guide in the market offers to take the foxes to the dig, and every one of them names a different place.]),
    ("The Buried Chamber", [Painted stone and stale air, the ceiling held up by three thousand years and some new cedar props. The walls are covered in warnings in four scripts, some much newer than others. The sand on the floor is undisturbed except for one line of footprints, going in.]),
    ("The Desert Airfield", [A strip of packed sand, a canvas hangar, fuel drums, and a cargo aeroplane that sounds too fragile to fly. Guards in two different uniforms watch each other more than the gate. The windsock points toward the dig, whichever way the wind is blowing.]),
  ),
  objects: (
    ("The Gold Idol", [A squat golden figure as long as a forearm, with deep eye sockets and small delicate hands folded on its belly. Heavier than it looks. A museum inventory number is painted on its base, and painted over. The diggers will not keep it in their tent overnight.]),
    ("The Bronze Medallion", [A palm-sized bronze disk, worn smooth at the edges, pierced clean through the middle, engraved on both faces with lines that are not quite writing. Someone has recently scratched a row of numbers into one face with a pin. Collectors argue about which side is the top.]),
    ("The Crystal Staff Head", [A bronze fitting the size of a fist, clasping a clear stone lens, made to sit on top of a staff and catch the light. The lens is cut too precisely for its age. Held up at noon, it throws a bright spot that does not quite match where the sun is.]),
    ("The Sealed Ark", [A cedar chest plated in dull gold, the size of a steamer trunk, carried on long poles. Two winged figures face each other across the lid. It is warm to the touch at night. Nobody who has seen it agrees on how it is sealed, and nobody has tried to open it. Yet.]),
    ("The Desert Map Fragments", [Three torn pieces of brittle paper: faded measurements, compass bearings, and notes in four hands, one of them recent and in pencil. Sand is ground into every fold. A fourth piece is missing, and the tear lines say it was the middle.]),
  ),
)
