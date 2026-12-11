// Case Leaflet — The Four Foxes, 1926
// The Sugar House in the Pines
//
// Layout and print instructions live in ../_case-template.typ.

#import "../_case-template.typ": case-leaflet

#show: case-leaflet.with(
  // ── Colour palette ───────────────────────────────────────────────────────
  accent:      rgb("7c4762"),
  dark-accent: rgb("573044"),
  dim:         rgb("6a6066"),
  footer-dim:  rgb("766b72"),
  text-col:    rgb("221a1e"),

  // ── Cover ────────────────────────────────────────────────────────────────
  title:       ("The Sugar House", "in the Pines"),
  tagline:     ["White pebbles, a sand road, a candy works in the deep woods, and a little girl who came home a stranger."],
  summary:     [Two children walk into the pines for firewood and do not come back. Three days later the girl walks out alone, plump, cheerful, and sure she has never seen her family before. Her brother is still in there somewhere. Every trail of white pebbles in the woods ends at the same sand road, and the road ends at a sugar house.],
  use-when:    [Use it for lost children, bootleggers, a charity too good to be true, and the slow realisation that the kindest person in the case is the most frightening.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [Any three cards start a case. A different three, a different mystery.],
  seeds: (
    ("Pines Seed", [The Girl Who Came Back + The Sand Road + The White Pebbles. A search for a lost boy in the winter woods, and for what happened to his sister's memory of home.]),
    ("Sugar Seed", [The Sugar Runner + The Boiling Room + The Raid on the Still. Bootleggers, federal revenue men, and a candy company with far more sugar than it could ever sell.]),
    ("Furnace Seed", [The Sugar Mistress + The Old Iron Furnace + The Furnace Door. A slow, dreadful case about an oven that has been lit for a very long time, and what keeps it hot.]),
  ),
  crossovers: (
    ("The Foundling Society", [Born here; also in _The House That Would Not Blow Down_ and _The Sleeper in the Little Bed_.]),
    ("The Mnemonic Market", [From _The Glass Men of Bleak Arcade_; also in _The Sleeper in the Little Bed_ and _The Slipper Left at Midnight_.]),
    ("The Cornerstone Lodge", [From _The House That Would Not Blow Down_; also in _The Wolf in Grandmother's Bed_.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [In the Pine Barrens of New Jersey, sugar is worth more than cranberries this winter: every bootleg still from Philadelphia to Atlantic City is thirsty for it. Jakob and Grete Becker, ten and eight, the children of a ruined cranberry grower, walked into the pines for firewood on a Tuesday. Grete walked out alone on Friday. The Sweetwater sugar house makes penny candy, runs a home for lost children, and has never once had a child run away.],
  tone: (
    [Pitch pine and cedar water, white sand roads, frost on the bogs, and over everything the smell of hot sugar on the wind.],
    [A folk-tale search through the woods up front; appetite and charity behind it, and an oven that never goes out.],
  ),
  events: (
    ("The Pebble Trails", [Every morning another farm in the Barrens finds a line of white quartz pebbles starting at its doorstep and running off into the pines. The state troopers reached the first one before anyone else, and photographed a drag mark beside it, shaped like a full sack. Bay men, the old families of the pines, say a trail like it once ran out of Hanover Furnace.]),
    ("The Christmas Shipment", [On Saturday night three trucks of Sweetwater penny candy leave for the city, and the company photographer has already taken the picture for the trade papers: proud staff, stacked crates, forty smiling children. In the back of the picture, one crate is marked for nowhere. From the woods behind the loading dock, somebody whistles a hymn.]),
    ("The Furnace Children", [When Hanover Furnace went cold in 1846, a dozen pauper children bound as apprentices were sent home to nobody. Not one ever reached a parish. The ironmaster's account book for that year is gone from the county archive, and the only picture of the furnace crew shows a woman in an apron with her back turned.]),
    ("The Search of the Pines", [Fifty men with lanterns and hounds comb the pines in lines, calling the boy's name, every night this week. Every one of them comes back with a different story: a light in a bog, a child laughing, a woman offering sweets on a sand road. Something is being carried through the woods ahead of them, always just out of sight.]),
    ("The Raid on the Still", [Federal revenue men hit a bootleg still deep in the cedar swamp before dawn. Halfway through the arrests a child screams from the trees, and one agent drops his rifle and runs and does not stop. The still's sugar sacks are stamped Sweetwater. Something smoked in the fire there, and the smell of it is on every man who came back.]),
  ),
  powers: (
    ("The Foundling Society", [A charitable society that takes in lost children, and wants to raise a generation that will never go home. Here: the sugar house is its finest home: forty well-fed children who never ask to leave. It wants every lost child in the Barrens, and does not always wait.]),
    ("The Mnemonic Market", [Steals, bottles, and sells memory as alibi, leverage, and identity. Here: a homesick child's memory of home is its best stock, sold to the lonely and the rich. Some were sold before the children went missing.]),
    ("The Cornerstone Lodge", [A builders' lodge that buries a price under every cornerstone, and wants the whole country standing on foundations it owns. Here: its masons relined the old furnace oven for the sugar house and laid a price in its hearth. It wants that oven lit all winter.]),
  ),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Father", [Anton Becker splits kindling he does not need, all day, in the yard, and keeps asking the searchers which way the wind was blowing on Tuesday. A tall man who has started to stoop, as if ducking under something. His cranberry bogs froze and failed; he owes the bank. He seems to want to be forgiven, by his son first, and by his wife second.]),
    ("The Stepmother", [Hedy Becker lies, badly, about who suggested sending the children for firewood. A sharp, pretty face gone thin, eyes red from crying or from wood smoke. She works a sugar-sack apron between her fingers when she talks. All she appears to want is to finish packing for her sister's in Camden before the next search party comes back.]),
    ("The Girl Who Came Back", [The searchers say Grete Becker came out of the pines singing. Now she sits by the stove, pink and well fed, and smells of burnt sugar however often she is washed. She says she has never seen this house; then she calls the cat by name. She seems to want to see "Mother" once more, and does not mean Hedy. Pawnbrokers say her new coat came from a church sale in Trenton.]),
    ("The Sugar Mistress", [Soft white hands, nails clipped short, never a mark of work on them. Mrs. Agnes Sweeting runs the sugar house in starched grey and spectacles thick as bottle ends. She has a kind word for every child and remembers every name. Protecting her children from everyone, families included, looks like her whole aim. She will not say how long she has lived in the pines.]),
    ("The Sugar Runner", [Joey Malone drives a canvas-backed truck and always has a bag of horehound cough drops to offer round. He tells anyone, unasked, that he only hauls candy. He seems to want to be believed about what he saw on the sand road on Tuesday night. A rival outfit in Atlantic City says somebody is still looking for his last load.]),
  ),
  places: (
    ("The Sand Road", [Half a mile along the white sand there is not one bird, and the tracks of every animal turn aside at the same pitch pine. The road runs dead straight between scrub oak and pine, sand squeaking with frost underfoot. A signpost stands with no sign on it. Locals drive round by the highway rather than use it. A newspaper once wrote that whoever walks it twice never walks it a third time.]),
    ("The Boiling Room", [It is loud first: copper kettles roaring, steam valves shrieking, wooden paddles thumping in syrup. The heat is hostile, hard enough to blister. Forty children in white aprons pull and twist candy on marble slabs and sing while they work. Behind the sugar bins, a heavy door with no handle, to a room only a searcher finds.]),
    ("The Becker Bog House", [The neighbour women come and go with pies and gossip; the kettle never stops. Cranberry bogs lie frozen black around the house, and the place smells of wet wool and of cedar water. The front step has been freshly scrubbed white, one stone only. Children at the bog say Becker used to work for the sugar house.]),
    ("The Children's Dormitory", [Mrs. Sweeting shows it with pride: forty iron beds in a row, a quilt on each, a sweet on each pillow. The air tastes faintly of peppermint. It is the cosiest room in the pines and nobody sleeps in it badly. One bed in the corner is made up and cold to the touch, though it is nearest the stove. A dead boy's family say it is worth everything they own to them.]),
    ("The Old Iron Furnace", [Cold settles in the stone stack of Hanover Furnace, a ruin in the pines since 1846. The mill race is choked with leaves, the casting floor sunk in sand. Shadows move with no wind to move them. By day it is a ruin. By night the firing arch glows a dull, steady red, and the sand around it is warm.]),
  ),
  objects: (
    ("The Sweetwater Candy Tin", [Light, round, cold enough to sting the fingers. A tin of penny candy with a bright lithographed lid: children dancing round a house made of sweets. The lid is dented and scorched on one side, and the maker's batch number has been scraped off. Boys in the Barrens dare each other to eat what is inside.]),
    ("The Furnace Door", [A cast-iron oven door the size of a church Bible, with a sliding peephole, from the furnace's first years: 1780, by the casting. It has been rehung on new hinges, by a careful hand. A square inside an arch is stamped fresh on the new hinge pins. A scrap man has offered a hundred dollars for the iron alone.]),
    ("The Brass Birdcage", [The little door is padlocked from inside the cage, and the padlock bears a Philadelphia maker's name. A brass birdcage, domed, clean, with seed still in the dish and no bird. It was found hanging from a pine on the sand road. Old men in the Barrens say there were two birds in it once, one white and one black.]),
    ("The Boy's Cap", [Torn across the peak, as if caught on wire. A wool cap with earflaps, child's size, found on the Sweetwater fence and still faintly warm. Hedy Becker knitted one like it. The police say a pedlar was offering a cap like this for sale in Mount Holly a week before the boy went missing.]),
    ("The White Pebbles", [Somebody has written a number in pencil on every one, small and neat: 1, 2, 3, and on into the hundreds. White quartz pebbles from a stream bed, smooth as eggs, a pocketful in a cloth bag. A geologist at Rutgers says this quartz is not from the Barrens, or from anywhere in New Jersey.]),
  ),
)
