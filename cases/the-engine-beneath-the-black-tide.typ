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
  summary:     [Ships come back to harbour cut open from below, and survivors talk about a steel shape moving under the fog. Somewhere offshore, a gentleman commander wages a private war from an engine of brass and grievance. Something else is down there too, older than any ship, and it is singing.],
  use-when:    [Use it for sea wonder, salvage greed, and the pressing dread of going too far down.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [Three cards start a case. Pick a different three and the same sea gives a different mystery.],
  seeds: (
    ("Salvage Seed", [The Salvage Diver + The Wreck Field + The Mother-of-Pearl Chart. A hidden vessel, scientific wonder, and treasure drifting up from ruined ships. Everyone wants to go down; few want to say what they saw.]),
    ("Harbour Seed", [The Harbor Commissioner + The Harbor Laboratory + The Electrum Harpoon. A quiet case of cover-ups and patents, where every fragment the sea gives up vanishes into an official locker.]),
    ("Mythic Seed", [The Drowned Cathedral + The Deep Choir + The Pressure Lantern. The engine becomes only one answer to what is moving under the black tide, and not the worst one.]),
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
  powers: (
    ("The Deep Choir", [Something vast below the sea, heard as a hymn by sleepers and divers. It wants iron, light, and dreaming minds pulled down into the dark. It has no hands on land, only those who have heard it.]),
    ("The Storm Court", [An exiled court of wind and thunder: princes, magistrates, and servants who lost their bodies centuries ago and now travel inside storms. It wants living bodies to wear again, and a throne on dry land. It cannot cross a threshold unless someone inside invites it.]),
    ("The Mnemonic Market", [A trade with no premises: brokers, bottlers, and buyers who draw memory out of people and sell it in stoppered glass. It wants memory as alibi, leverage, and identity, and everyone's past for sale. It can only take a memory from someone asleep, drunk, or willing.]),
  ),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Exiled Commander", [Captain Elias Thorne: black coat, sea boots, clipped beard, eyes lit by grief and contempt in equal parts. He looks like a naval portrait that walked out of its frame, courteous to prisoners and merciless to shipowners. He wants every war profiteer on the sea ruined. He will not say what country he was born in, or what it did to him.]),
    ("The Salvage Diver", [Big Tom Kearney: rubber-scarred hands, flattened nose, a permanent squint, the rolling walk of a man who trusts ropes more than decks. Twenty years under the harbour. He wants the salvage rights to the mail steamer. He will not say what he saw on his last dive, and he has not slept since.]),
    ("The Natural Philosopher", [Professor Adeline Marsh: perfect collar, notebook tied in oilcloth, a face that brightens at danger only when it promises a specimen. She has published two papers nobody believes. She wants a sample of whatever cut those hulls. She will not say who funds her laboratory.]),
    ("The Harbor Commissioner", [Walter Breck: broad shoulders under civilian tweed, salt in the moustache, the tired manner of a man governing something he cannot report. He wants the sea lanes open and the newspapers bored. He will not say how many wrecks the Admiralty has bought, or what he signed.]),
    ("The Pearl Smuggler", [Sol Abernathy: cream suit gone shiny at the elbows, a pinkie ring, a smile that reads welcoming until the counting starts. He buys anything that comes up from the bottom. He wants the pearl auction to go ahead. He will not say where he gets his best pearls, which are black and always cold.]),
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
