// Case Leaflet — The Four Foxes, 1926
// The Wolf in Grandmother's Bed
//
// Layout and print instructions live in ../_case-template.typ.

#import "../_case-template.typ": case-leaflet

#show: case-leaflet.with(
  // ── Colour palette ───────────────────────────────────────────────────────
  accent:      rgb("8a4a46"),
  dark-accent: rgb("62302d"),
  dim:         rgb("6b6260"),
  footer-dim:  rgb("766c6a"),
  text-col:    rgb("231a19"),

  // ── Cover ────────────────────────────────────────────────────────────────
  title:       ("The Wolf in", "Grandmother's Bed"),
  tagline:     ["Red wool, a woods road, a basket left in the snow, and a voice that is almost Grandmother's."],
  summary:     [A girl in a red hood walks into the woods with a basket for her grandmother and comes back down the road at a run, without it. She has not said a word since. The old woman is gone, her bed is still warm, and the tracks in the snow outside change shape halfway across the yard.],
  use-when:    [Use it for snowbound woods, small-town suspicion, hunters who may be the hunted, and something wearing a familiar face. It starts small and close, with one missing old woman, and grows teeth.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [Any three cards start a case. A different three, a different mystery.],
  seeds: (
    ("Woods Seed", [The Girl in the Red Hood + Grandmother's Cabin + The Wicker Basket. A missing-person case in deep snow. Find the old woman, and find out who answered her door on Sunday.]),
    ("Timber Seed", [The Timber Agent + The Logging Camp Mess Hall + The Mill Cornerstone Plate. A land grab dressed as a wolf scare: forged deeds, convenient accidents, and a hill somebody needs empty by spring.]),
    ("Hunter Seed", [The Wolfer + The Wolf Bounty Doubled + The Silver Bullet Mould. A hunt across the frozen valley where every rifle is out and nobody agrees on what they are hunting.]),
  ),
  crossovers: (
    ("The Storm Court", [From _Thunder Over Pell Street_; also in _The House That Would Not Blow Down_ and _The Slipper Left at Midnight_.]),
    ("The Cornerstone Lodge", [From _The House That Would Not Blow Down_; also in _The Sugar House in the Pines_.]),
    ("The House of Midnight", [From _The Slipper Left at Midnight_; also in _The Sleeper in the Little Bed_.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [Hollis Falls is a logging town at the end of a railway branch line, snowed in from November to April. Every Sunday a girl in a red hood walks the three miles of woods road to her grandmother's cabin. This Sunday the door was answered. There have been no wolves in these hills for thirty years, the old men say. This winter the dogs will not go out after dark, and the county has started paying for pelts again.],
  tone: (
    [Blue snow at dusk, woodsmoke, frozen laundry, lamp oil, wet wool steaming by a stove, and the long silence of pines under weight.],
    [A cosy small town up front; hunger and borrowed faces in the trees behind it.],
  ),
  events: (
    ("The Basket in the Snow", [Halfway up the woods road a wicker basket lies on its side, a jar of broth frozen solid beside it and a loaf gone from under the cloth. Fresh footprints circle it twice and go back up the hill. They were made by someone heavy, walking slowly, in a woman's shoes.]),
    ("The Freight Stopped on the Trestle", [The midnight freight brakes hard on the Black Creek railway trestle for a figure standing between the rails. The crew climb down with lanterns and find only a lace nightcap on the ties. One brakeman ran the two miles back to town and will not say what he saw from the cab.]),
    ("The Wolf Bounty Doubled", [On Monday morning a notice is tacked to the bounty office door: twenty dollars a pelt instead of ten, paid in advance, in gold, signed with a name the clerk has never heard. By noon every rifle in the valley is being cleaned. The first pelts come in on Wednesday.]),
    ("The Mill Fire, Thirty Years Gone", [The old mill on the falls burned one winter night in 1896 with the owner's family inside. Everyone in town heard wolves howling round it until dawn, the last wolves anyone heard. Someone has been sweeping the snow off one grave in the mill yard, every morning, since the first of December.]),
    ("The Dance That Will Not End", [The Saturday dance at the farmers' Grange Hall runs past two in the morning because nobody wants to walk home in the dark. A stranger in a long grey coat has danced with half the girls in the room and asked each one, very politely, the quickest way through the woods.]),
  ),
  powers: (
    ("The Storm Court", [An exiled court of wind and thunder that wants living bodies to wear again. Here: one of its courtiers has learned to wear the old and the sick, who are not missed for days. Blizzards fall out of a clear sky here, and something walks in them.]),
    ("The Cornerstone Lodge", [A builders' lodge that buries a price under every cornerstone, and wants the whole country standing on foundations it owns. Here: the town's first church, mill, and bridge were laid by Lodge masons, and the payment under the mill is thirty years overdue.]),
    ("The House of Midnight", [A society couture house that lends people better lives until midnight, and wants every good name in the country on its books. Here: an old woman in these hills once borrowed a far better life and never gave it back. The House has sent someone up the woods road to collect.]),
  ),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Girl in the Red Hood", [Her schoolteacher says Rosie Kettering, eleven, was the best talker in the valley until Sunday. Now she draws: the same long shape, over and over, pressing until the pencil goes through the paper. She smells of cloves and woodsmoke. She seems to want her basket back, and asks for it twice a day. When she whispers, the way she ran changes every time.]),
    ("The Wolfer", [Abel Strand has one blue eye and one brown, and closes the brown one to aim. He hunts for the county bounty and sells the skins twice, once to the clerk and once to a furrier downriver. He lies badly about where he was on Sunday. He seems to want to be forgotten by someone in town: he never sits with his back to a door.]),
    ("The Timber Agent", [Laurence Pike of the Northern Pulp & Timber Company winds his watch every few minutes, in city spats over his shoes on a logging road. He is buying every lot on the hill, for cash, before the thaw, and seems to want out of the valley before the next snowfall. He owes a large sum to somebody who never sends letters, only visitors.]),
    ("The Grandmother", [Elsa Kettering, seventy-four, is bent nearly double and wears a man's wool coat and a girl's lace collar. Neighbours say she came to the valley in 1897 with fine luggage and no husband, and never once spoke of where from. For years she has seemed to want to be rid of the cabin and the land. Nobody has seen her since Saturday.]),
    ("The Woodcutter", [Big Jan Novak sharpens his axe on anything that will take an edge: a step, a whetstone, his own boot nail. His hands are split like old oak and he is missing two fingers. He keeps asking about the mill fire, who was there and who got out. He seems to want to find a man in a grey coat he saw once, long ago, through smoke.]),
  ),
  places: (
    ("Grandmother's Cabin", [A neighbour comes twice a day to feed the cat and leaves at a run. One room of logs at the end of the woods road, stove still warm though nobody has fed it in three days. Pillows are heaped under the quilt in the shape of someone sleeping. Inside the door, at a tall man's height, a hand has scratched a tally of marks. Trappers say the cabin sits on an older cellar.]),
    ("The Logging Camp Mess Hall", [The dogs will not cross the threshold. Inside, sixty lumberjacks eat beans and salt pork under a tin roof that bangs in the wind, and nobody talks above a mutter. The cook keeps a shotgun by the coffee urn. One bunk in the sleeping shed is empty, made up neat, with a pair of boots still waiting underneath.]),
    ("The Bounty Office", [Lamplight and a red-hot stove in the county clerk's back room, where pelts are counted, weighed, and paid for in cash. It feels like the safest room in town. The clerk keeps a ledger in two inks. The scale is wrong: one fresh grey pelt, hanging on the hook, weighs as much as a grown man's coat full of stones.]),
    ("The Black Creek Trestle", [Iced timbers and loose ballast underfoot, thirty feet above a creek that never freezes all the way. The wind finds every gap in a coat. A section of the guard rail has been bent outward, not inward, and nobody on the track section gang will say it out loud. At night the water underneath sounds like breathing.]),
    ("The Burned Mill", [The widow Abernathy keeps the mill yard and swears she is alone up there. Black timbers stand over the falls, and the place still smells of wet char after thirty winters. The waterwheel is frozen solid in the race, and yet some nights it turns. Under the snow by the foundation, someone has been digging with their hands.]),
  ),
  objects: (
    ("The Red Wool Hood", [Heavy, soft, and warm even after a night in the snow, as if someone had only just taken it off. It is far too fine for a farm girl: hand-cut, with a city tailor's label sewn under the collar. The lining was replaced recently with black silk, by an expert hand. A dressmaker in town says the cloth was cut down from a lady's evening cloak.]),
    ("The Wicker Basket", [The lid strap is chewed through and the wicker on one side is crushed, as if gripped by something wider than a hand. Inside: a clean napkin, a jar of broth, a bottle of cough syrup with a doctor's label, and the smell of fresh bread long after the bread is gone. Pike has offered fifty dollars for it, and will not explain.]),
    ("The Two Nightcaps", [Two lace nightcaps, white, threadbare, identical down to a darn above the left ear. One came off the trestle; one is still on Grandmother's pillow. Every sewn-in name tape has been unpicked. The dressmaker turns them in her hands for a long time and then says the same woman made both, about forty years ago, and could not have made them twice.]),
    ("The Silver Bullet Mould", [A two-piece gunsmith's mould in iron, cast for a calibre nobody in the valley shoots. Around the sprue, the hole the lead is poured into, in worn letters, is a German motto about faith and the night. The handles are missing; someone has wired on new ones of bent fence wire. Old men in the barbershop say there were once two moulds, and the other one was used.]),
    ("The Mill Cornerstone Plate", [A bronze plate the size of a family Bible, prised off the burned mill's foundation with a crowbar. The masons' mark is a square inside an arch, with a date that makes the plate fifty years older than the mill. The verdigris has been cleaned off one corner only. In Hollis Falls, nobody will even ask who took it down.]),
  ),
)
