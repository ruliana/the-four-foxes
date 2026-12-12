// Case Leaflet — The Four Foxes, 1926
// The Sugar House in the Pines
//
// Layout and print instructions live in ../_case-template.typ.

#import "../_case-template.typ": case-leaflet
#import "_powers.typ": *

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
  use-when:    [Use it for lost children, moonshiners, a charity too good to be true, and the slow realisation that the kindest person in the case is the most frightening.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [Any three cards start a case. A different three, a different mystery.],
  seeds: (
    ("Pines Seed", [The Girl Who Came Back + The Sand Road + The White Pebbles. A search for a lost boy in the winter woods, and for what happened to his sister's memory of home.]),
    ("Sugar Seed", [The Sugar Runner + The Boiling Room + The Raid on the Still. Moonshiners, prohibition police, and a candy company with far more sugar than it could ever sell.]),
    ("Furnace Seed", [The Sugar Mistress + The Old Iron Furnace + The Furnace Door. A slow, dreadful case about an oven that has been lit for a very long time, and what keeps it hot.]),
  ),
  crossovers: (
    ("The Foundling Society", [Born here; also in _The House That Would Not Blow Down_ and _The Sleeper in the Little Bed_.]),
    ("The Mnemonic Market", [From _The Glass Men of Bleak Arcade_; also in _The Sleeper in the Little Bed_ and _The Slipper Left at Midnight_.]),
    ("The Cornerstone Lodge", [From _The House That Would Not Blow Down_; also in _The Shortcut Through the Canal District_.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [Finland has banned alcohol since 1919, and in the pine forests of North Karelia sugar is worth more than rye this winter: every moonshine still in the province wants it. Hannu and Kerttu Lehto, ten and eight, the children of a ruined crofter, walked into the pines for firewood on a Tuesday. Kerttu walked out alone on Friday. The Sötvatten sugar house makes penny candy, runs a home for lost children, and has never once had a child run away.],
  tone: (
    [Pine resin and black bog water, white sand roads along the ridges, frost on the bogs, and over everything the smell of hot sugar on the wind.],
    [A folk-tale search through the woods up front; appetite and charity behind it, and an oven that never goes out.],
  ),
  events: (
    ("The Pebble Trails", [Every morning another farm in the parish finds a line of white quartz pebbles starting at its doorstep and running off into the pines. The rural police reached the first one before anyone else, and photographed a drag mark beside it, shaped like a full sack. Tar burners, the old families of the forest, say a trail like it once ran out of the Korpela ironworks.]),
    ("The Christmas Shipment", [On Saturday night three trucks of Sötvatten penny candy leave for the city, and the company photographer has already taken the picture for the trade papers: proud staff, stacked crates, forty smiling children. In the back of the picture, one crate is marked for nowhere. From the woods behind the loading dock, somebody whistles a hymn.]),
    ("The Furnace Children", [When the Korpela ironworks went cold in 1846, the parish auctioned off a dozen pauper children to whoever would keep them cheapest. Not one ever reached a farm. The ironmaster's account book for that year is gone from the parish archive, and the only picture of the furnace crew shows a woman in an apron with her back turned.]),
    ("The Search of the Pines", [Fifty men with lanterns and hounds comb the pines in lines, calling the boy's name, every night this week. Every one of them comes back with a different story: a light in a bog, a child laughing, a woman offering sweets on a sand road. Something is being carried through the woods ahead of them, always just out of sight.]),
    ("The Raid on the Still", [Police and customs men hit a moonshine still deep in the bog before dawn. Halfway through the arrests a child screams from the trees, and one constable drops his rifle and runs and does not stop. The still's sugar sacks are stamped Sötvatten. Something smoked in the fire there, and the smell of it is on every man who came back.]),
  ),
  powers: (foundling-society, mnemonic-market, cornerstone-lodge),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Father", [Antti Lehto splits kindling he does not need, all day, in the yard, and keeps asking the searchers which way the wind was blowing on Tuesday. A tall man who has started to stoop, as if ducking under something. His rye froze and failed; he owes the bank. He seems to want to be forgiven, by his son first, and by his wife second.]),
    ("The Stepmother", [Helmi Lehto lies, badly, about who suggested sending the children for firewood. A sharp, pretty face gone thin, eyes red from crying or from wood smoke. She works a sugar-sack apron between her fingers when she talks. All she appears to want is to finish packing for her sister's in Viipuri before the next search party comes back.]),
    ("The Girl Who Came Back", [The searchers say Kerttu Lehto came out of the pines singing. Now she sits by the stove, pink and well fed, and smells of burnt sugar however often she is washed. She says she has never seen this house; then she calls the cat by name. She seems to want to see "Mother" once more, and does not mean Helmi. Pawnbrokers say her new coat came from a church sale in Joensuu.]),
    ("The Sugar Mistress", [Soft white hands, nails clipped short, never a mark of work on them. Mrs. Agnes Sötvik runs the sugar house in starched grey and spectacles thick as bottle ends. She has a kind word for every child and remembers every name. Protecting her children from everyone, families included, looks like her whole aim. She will not say how long she has lived in the pines.]),
    ("The Sugar Runner", [Eetu Malinen drives a canvas-backed truck and always has a bag of liquorice drops to offer round. He tells anyone, unasked, that he only hauls candy. He seems to want to be believed about what he saw on the sand road on Tuesday night. A rival gang in Viipuri says somebody is still looking for his last load.]),
  ),
  places: (
    ("The Sand Road", [Half a mile along the white sand there is not one bird, and the tracks of every animal turn aside at the same pine. The road runs dead straight along a ridge between birch and pine, sand squeaking with frost underfoot. A signpost stands with no sign on it. Locals drive round by the main road rather than use it. A newspaper once wrote that whoever walks it twice never walks it a third time.]),
    ("The Boiling Room", [It is loud first: copper kettles roaring, steam valves shrieking, wooden paddles thumping in syrup. The heat is hostile, hard enough to blister. Forty children in white aprons pull and twist candy on marble slabs and sing while they work. Behind the sugar bins, a heavy door with no handle, to a room only a searcher finds.]),
    ("The Lehto Croft", [The neighbour women come and go with pies and gossip; the kettle never stops. Bogs lie frozen black around the house, and the place smells of wet wool and of birch smoke. The front step has been freshly scrubbed white, one stone only. Children in the village say Lehto used to work for the sugar house.]),
    ("The Children's Dormitory", [Mrs. Sötvik shows it with pride: forty iron beds in a row, a quilt on each, a sweet on each pillow. The air tastes faintly of peppermint. It is the cosiest room in the pines and nobody sleeps in it badly. One bed in the corner is made up and cold to the touch, though it is nearest the stove. A dead boy's family say it is worth everything they own to them.]),
    ("The Old Iron Furnace", [Cold settles in the stone stack of the Korpela ironworks, a ruin in the pines since 1846. The mill race is choked with leaves, the casting floor sunk in sand. Shadows move with no wind to move them. By day it is a ruin. By night the firing arch glows a dull, steady red, and the sand around it is warm.]),
  ),
  objects: (
    ("The Sötvatten Candy Tin", [Light, round, cold enough to sting the fingers. A tin of penny candy with a bright lithographed lid: children dancing round a house made of sweets. The lid is dented and scorched on one side, and the maker's batch number has been scraped off. Boys in the villages dare each other to eat what is inside.]),
    ("The Furnace Door", [A cast-iron oven door the size of a church Bible, with a sliding peephole, from the furnace's first years: 1780, by the casting. It has been rehung on new hinges, by a careful hand. A square inside an arch is stamped fresh on the new hinge pins. A scrap man has offered four thousand marks for the iron alone.]),
    ("The Brass Birdcage", [The little door is padlocked from inside the cage, and the padlock bears a St. Petersburg maker's name. A brass birdcage, domed, clean, with seed still in the dish and no bird. It was found hanging from a pine on the sand road. Old men in the villages say there were two birds in it once, one white and one black.]),
    ("The Boy's Cap", [Torn across the peak, as if caught on wire. A wool cap with earflaps, child's size, found on the Sötvatten fence and still faintly warm. Helmi Lehto knitted one like it. The police say a pedlar was offering a cap like this for sale in Ilomantsi a week before the boy went missing.]),
    ("The White Pebbles", [Somebody has written a number in pencil on every one, small and neat: 1, 2, 3, and on into the hundreds. White quartz pebbles from a stream bed, smooth as eggs, a pocketful in a cloth bag. A geologist at the University of Helsinki says this quartz is not from Karelia, or from anywhere in Finland.]),
  ),
)
