// Case Leaflet — The Four Foxes, 1926
// The Engine Beneath the Black Tide
//
// Layout and print instructions live in ../_case-template.typ.

#import "../_case-template.typ": case-leaflet
#import "_powers.typ": *

#show: case-leaflet.with(
  // ── Colour palette ───────────────────────────────────────────────────────
  accent:      rgb("53697c"),
  dark-accent: rgb("37495a"),
  dim:         rgb("626b73"),
  footer-dim:  rgb("707780"),
  text-col:    rgb("1c1a1a"),

  // ── Cover ────────────────────────────────────────────────────────────────
  title:       ("The Engine Beneath", "the Black Tide"),
  tagline:     ["Phosphor wakes, broken hulls, brass lungs, and something below that chooses what it sinks."],
  summary:     [Ships come back to harbour cut open from below, each missing one thing from its hold and nothing else. Survivors talk about a shape moving under the fog. Some say it was steel. Some say it was singing. All of them have been paid to stop talking.],
  use-when:    [Use it for sea wonder, salvage greed, and the pressing dread of going too far down.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [Three cards start a case. Pick a different three and the same sea gives a different mystery.],
  seeds: (
    ("Salvage Seed", [The Salvage Diver + The Wreck Field + The Mother-of-Pearl Chart. Scientific wonder, salvage greed, and treasure drifting up from ruined ships. Everyone wants to go down; few want to say what they saw.]),
    ("Harbour Seed", [The Harbor Commissioner + The Harbor Laboratory + The Electrum Harpoon. A quiet case of cover-ups and patents, where every fragment the sea gives up vanishes into an official locker.]),
    ("Mythic Seed", [The Drowned Cathedral + The Deep Choir + The Pressure Lantern. A slow case of bells, sleepers, and divers who come up changed. Whatever moves under the black tide, it may not be a ship at all.]),
  ),
  crossovers: (
    ("The Deep Choir", [Born here; also in _Thunder Over Pell Street_ and _The Glass Men of Bleak Arcade_.]),
    ("The Storm Court", [From _Thunder Over Pell Street_; also in _The Tournament at Black Reef_.]),
    ("The Mnemonic Market", [From _The Glass Men of Bleak Arcade_; also in _The Ark Beneath the Sand_.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [For three months, ships on the northern sea lanes have been crippled without warning: a mail steamer, two coal colliers, a pearl-diving lugger. Each was cut open below the waterline with surgical neatness, and each lost something particular from its hold. Salvagers say something intelligent is choosing what sinks. The newspapers say it is a whale. The Admiralty, the navy's high office, says nothing, and has started buying the wrecks.],
  tone: (
    [Cold spray, smoked brass, hissing valves, diving bells on wet timber, and a horizon that never feels empty.],
    [Romantic wonder up front; pressure, secrecy, and black water underneath.],
  ),
  events: (
    ("The Mail Steamer Broken Open", [Passengers shiver on a rescue launch while the mail steamer wallows, half cut apart. Its strongroom was opened from below, very neatly. The gold was left behind. One sack of registered letters, the kind that carry valuables, is gone.]),
    ("The Pearl Auction Interrupted", [Halfway through a dockside sale of salvaged pearls, a bidder stands, calls a lot number in a voice that is not quite his, and walks off the end of the pier. Nobody sees him come up.]),
    ("The Fog-Harbour Boarding", [A long low launch comes alongside a freighter in fog, lamps hooded. Men in black oilskins board without a shot and leave twenty minutes later with one crate and one passenger. The crew swear the boarders never spoke.]),
    ("The Lighthouse Goes Dark", [The breakwater light fails for one night. At dawn the keeper is found on the gallery, soaked through though it never rained, humming. His log for the night is one line, written over and over.]),
    ("The Storm Out of Season", [A squall rises from flat calm in ten minutes: black cloud over green water, lightning striking the sea in one place again and again. When it passes, the water there is boiling, and something large is rising.]),
  ),
  powers: (deep-choir, storm-court, mnemonic-market),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Exiled Commander", [Captain Elias Thorne: black coat, sea boots, clipped beard, eyes lit by grief and contempt in equal parts. He looks like a naval portrait that walked out of its frame. He knows what every lost ship was carrying, and speaks more kindly of the crews than of the owners. He is looking for one name on the passenger lists. When anyone says the word "home," he leaves the room.]),
    ("The Salvage Diver", [Big Tom Kearney: rubber-scarred hands, flattened nose, a permanent squint, the rolling walk of a man who trusts ropes more than decks. Twenty years under the harbour. He wants the salvage rights to the mail steamer. He has not slept since his last dive, and he keeps a lamp lit in broad daylight.]),
    ("The Natural Philosopher", [Professor Adeline Marsh: perfect collar, notebook tied in oilcloth, a face that brightens at danger only when it promises a specimen. She has published two papers nobody believes. All she asks for is a sample of whatever cut those hulls. Her laboratory is very well equipped for someone nobody believes, and the crates arrive with their labels scraped off.]),
    ("The Harbor Commissioner", [Walter Breck: broad shoulders under civilian tweed, salt in the moustache, the tired manner of a man governing something he cannot report. He would like the sea lanes open and the newspapers bored. The Admiralty has been buying up wrecks. His signature is on the papers, and he has lately started using a different one.]),
    ("The Pearl Smuggler", [Sol Abernathy: cream suit gone shiny at the elbows, a pinkie ring, a smile that reads welcoming until the counting starts. He buys anything that comes up from the bottom. The pearl auction must go ahead, he tells everyone, twice. His best pearls are black and always cold, and he names a different oyster bed each time he sells one.]),
  ),
  places: (
    ("The Breakwater Observatory", [A round room at the end of the breakwater: wind-shaken glass, damp charts, a brass telescope, gulls beating at the panes. The duty officer logs every ship, storm, and light at sea. The last three nights are in his hand, and describe ships that do not exist.]),
    ("The Harbor Laboratory", [Formalin for pickling specimens, wet canvas, labelled jars, and a tiled floor always slick with seawater. In the biggest tank, something pale is kept alive by an electric pump. The night assistant feeds it at eleven, and does not like to stay in the room afterwards.]),
    ("The Wreck Field", [Two miles out: floating spars, an oil slick in rainbow colours, lifebelts, and a cold chop that keeps bringing up things on no manifest. Gulls will not land here. On a calm day, with an ear to the hull, you can hear something below, slow and rhythmic, like a congregation.]),
    ("The Tidal Cave Dock", [A sea cave under the cliffs worked into a hidden dock: stone vaulting, iron rings, echoing chains. The swell runs inward, so every arrival comes with a rush and a boom. Fresh tool marks, a coal heap, and a berth far too big for any boat the harbour knows.]),
    ("The Drowned Cathedral", [Columns that show only when the water turns green, silver fish moving through the nave, and bells no surface hand could ring. Vast, patient, older than the town. Divers come up from it with their watches stopped, all describing the same stained-glass window, which they could not have seen in the dark.]),
  ),
  objects: (
    ("The Mother-of-Pearl Chart", [A folding sea chart backed in shell veneer, iridescent in patches. Depth soundings are written over it in three inks by three different hands. The deepest figure, in the newest ink, is impossible: no line could measure it. Someone has circled it twice.]),
    ("The Electrum Harpoon", [A long balanced spear with barbs like fishbones, pale metal fittings, and a cable eye worn smooth with use. Too light for its size. There is no maker's mark, but the alloy would fascinate any metallurgist, and the barbs were sharpened recently.]),
    ("The Pressure Lantern", [A squat brass lamp in wire cagework, its glass thick as a bottle bottom and clouded with salt from within. It has no wick and no fuel chamber. Divers say it lights by itself at depth. Someone has scratched a cross on the base, the way sailors mark a thing that belongs to the sea.]),
    ("The Diving Helmet", [Hammered copper, three round viewports, old dents left unpolished, leather seals that still smell of whale oil. It came up from the wreck field with no diver attached and its air line cut clean. The faceplate is scratched from the inside, in short careful lines like a tally.]),
    ("The Black Glass Logbook", [A narrow ledger in waterproof covers, every page black and glossy until the writing catches the light in silver. It lists ships, positions, and cargo, and a verdict beside each: Spared or Struck. The last pages are in a different, shaky hand, and dated in advance.]),
  ),
)
