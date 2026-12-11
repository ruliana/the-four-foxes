// Case Leaflet — The Four Foxes, 1926
// The Shortcut Through the Canal District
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
  title:       ("The Shortcut Through", "the Canal District"),
  tagline:     ["A red hat everyone knows, a satchel of whiskey money, a charming stranger, and a voice behind the door that is almost right."],
  summary:     [Every Sunday a bootlegger's granddaughter carries the week's takings across the worst streets in Buffalo to the old woman who runs the family. This Sunday a well-dressed stranger walked her part of the way and showed her a quicker route. She arrived late. She came out an hour later without the money, and has not said a word since.],
  use-when:    [Use it for a crime family closing ranks, a frozen river at night, a charming man nobody can quite describe, and the dread of a familiar voice that has changed.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [Any three cards start a case. A different three, a different mystery.],
  seeds: (
    ("Family Seed", [The Girl in the Red Cloche + Mother Grady's Rooms + The Cash Satchel. A crime family's private emergency: who is behind the bedroom door, and what happened to the money.]),
    ("River Seed", [The Ice Cutter + The Frozen Crossing + The Sled Through the Ice. A rum-running war on the Niagara ice, where one side swears it is being hunted by something on two legs.]),
    ("Stranger Seed", [The Gentleman Stranger + The Dreamland Ballroom + The Calling Card. A manhunt for a man every witness remembers fondly and nobody can describe.]),
  ),
  crossovers: (
    ("The Storm Court", [From _Thunder Over Pell Street_; also in _The House That Would Not Blow Down_ and _The Slipper Left at Midnight_.]),
    ("The Cornerstone Lodge", [From _The House That Would Not Blow Down_; also in _The Sugar House in the Pines_.]),
    ("The House of Midnight", [From _The Slipper Left at Midnight_; also in _The Sleeper in the Little Bed_.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [Buffalo, January. Canadian whiskey comes across the frozen Niagara by sled at night, and for twenty years the Grady family has run it from rooms above a funeral parlour on Canal Street. Old Mother Grady has not left her bed since Christmas; her orders come through the bedroom door. Every Sunday her granddaughter walks the week's takings to her, in a red cloche hat, snug and bell-shaped, that the whole district knows on sight. Nobody bothers her. Last Sunday somebody did.],
  tone: (
    [Snow blowing in off Lake Erie, coal smoke, canal ice groaning at night, carnations in a funeral parlour, and dance-hall brass leaking into the street.],
    [Gangland bravado up front; something patient and hungry wearing a familiar face behind it.],
  ),
  events: (
    ("The Late Delivery", [Rosie Grady reached the funeral parlour forty minutes late, by a route nobody in the family uses. She came down the back stairs an hour later without the satchel, white as paper. Upstairs, a long scratch runs down the inside of the bedroom door at the height of a tall man's hand, and the room smells of somewhere else.]),
    ("The Sled Through the Ice", [Halfway across the frozen river a whiskey sled goes through the ice with its driver and forty cases. The second driver turned his team and ran for the Canadian shore, and will only say that something walked out of the snow ahead of them, upright, and the ice cracked under it.]),
    ("The Wake With No Body", [The Gradys have announced a wake for Saturday at their own funeral parlour. Nobody will say whose. The rival families will come, so will the police, and so, the district says, will the stranger. The undertaker has been told to order a coffin a size too large.]),
    ("The Lock-Keeper's Fire", [The house of the keeper who worked the Erie Canal lock gates burned in the winter of 1896 with a family inside. The Canal District says dogs howled round it until dawn. That same winter a girl of sixteen arrived in Buffalo with fine luggage and no surname.]),
    ("The Dance That Will Not End", [The Saturday dance at the Dreamland Ballroom runs past three because none of the girls want to walk home alone. A tall stranger in a grey coat with a fur collar has danced with half of them and asked each one, very politely, which way she usually walks.]),
  ),
  powers: (
    ("The Storm Court", [An exiled court of wind and thunder that wants living bodies to wear again. It is drawn to promises, weddings, and bodies, strong or failing. Signs here: a voice that is almost right, and blizzards off the lake out of a clear sky.]),
    ("The Cornerstone Lodge", [A builders' lodge that buries a price under every cornerstone, and wants the whole country standing on foundations it owns. It is drawn to foundations, deeds, and old bargains. Signs here: a square-and-arch mark on the canal locks, and masons paid never to repair them.]),
    ("The House of Midnight", [A society couture house that lends people better lives until midnight, and wants every good name in the country on its books. It is drawn to ambition, vanity, and borrowed things. Signs here: fine clothes in the wrong wardrobes, and old people who talk as if they used to be someone else.]),
  ),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Girl in the Red Cloche", [Her cousins say Rosie Grady, sixteen, could talk her way past any cop on Canal Street. Now she writes the same three words over and over, and scribbles them out until the pencil tears the paper. She smells of cloves and snow. She seems to want the satchel back, and asks for it twice a day. Each time she tells the route, it changes.]),
    ("The Gentleman Stranger", [Everyone remembers his smile and nobody agrees on his face. Tall, grey overcoat with a fur collar, a voice like a warm room. He calls himself Mr. Fenwick, lies easily about where he is from, and badly about where he sleeps. All he appears to want is to be helpful; he is always offering to walk someone home.]),
    ("Old Mother Grady", [Her bootleggers say Mother Grady can smell a short count through a closed door. Seventy-odd, bent nearly double in a man's wool coat and a girl's lace collar, she came to Buffalo in 1896 with good luggage and no past. She seems to want to be rid of the business, or of someone in it. Nobody outside the family has seen her face since Christmas.]),
    ("The Ice Cutter", [Big Jan Novak saws ice on the river for the brewers and hauls whiskey across it for the Gradys, and sharpens his tools on anything that will take an edge. Hands split like old oak, two fingers missing. He keeps asking about the lock-keeper's fire, who was there and who got out. He seems to want to find a man in a grey coat he saw once, long ago, through smoke.]),
    ("The Undertaker", [Silas Brann moves without a sound and stands too close. Black coat, folded hands, the sweet chemical smell of embalming fluid. He has rented the Gradys his ground floor for twenty years and buried several of their enemies at a discount. His one concern is the wake, over and done by Saturday night. He says, unasked, that the old lady is resting comfortably.]),
  ),
  places: (
    ("Mother Grady's Rooms", [A grandson sits on the landing with a shotgun and lets no one past without a password that changed on Sunday. Above the funeral parlour: three overheated rooms, curtains drawn, a stove roaring. The bedroom door stays shut; orders come through it in a hoarse whisper. In the parlour, every family photograph has been turned to face the wall.]),
    ("The Shortcut", [Snow squeaks underfoot in a narrow way between warehouses, under a railway trestle, and along the frozen canal bank. It cuts ten minutes off the walk, and no one born in the district uses it. The wind finds every gap in a coat. Halfway along, a lamp burns in a window that has been bricked up from the inside.]),
    ("The Frozen Crossing", [The Niagara at night: three miles of ridged ice, lanterns on sleds, the Canadian shore a line of lights. Horses refuse a stretch of it near the middle and must be led blindfolded. The ice booms and settles in the dark. Someone has planted a row of willow wands there, the way ice cutters mark thin ice, and no cutter admits to it.]),
    ("The Dreamland Ballroom", [Hot brass, a springy dance floor, sweat and face powder, five hundred dancers on a Saturday. It feels like the safest room in Buffalo. The cloakroom girl has had an unclaimed coat on her rack for a week: grey, fur collar, still warm on the inside. Musicians say the old ballroom used to belong to a society dressmaker.]),
    ("The Lock-Keeper's House", [The widow at the next lock swears she is alone up there. A burned shell beside the old Erie lock, black beams furred with frost, still smelling of wet char after thirty winters. The lock gates are frozen shut, and yet some nights they open. Down in the cellar, the foundation has been dug at with bare hands.]),
  ),
  objects: (
    ("The Red Cloche", [Soft felt, deep red, warm even after a night in the snow, as if someone had only just taken it off. Far too fine for a bootlegger's granddaughter: a Paris label under the band. The lining was replaced recently in black silk, by an expert hand. A dressmaker on Main Street says the felt was cut down from a much older evening hat.]),
    ("The Cash Satchel", [Turned up empty in a snowbank on the shortcut, the strap bitten through, the leather crushed on one side as if gripped by something wider than a hand. Inside: a clean handkerchief, a bottle of cough syrup with a doctor's label, and a smell of fresh bread. A rival family has offered fifty dollars for it, and will not explain.]),
    ("The Calling Card", [A gentleman's card, heavy ivory stock, engraved "Mr. A. Fenwick" with no address. On the back, in soft pencil, a neat map of the shortcut with one spot marked by a small cross. Every girl at the Dreamland seems to have one. A printer on Seneca Street says the plate was cut in London before the war.]),
    ("The Ice Hook", [An iron ice-harvesting hook as long as a man's arm, the shaft worn bright by hands. The maker's mark is a smithy that closed in 1850. The point has been ground recently and the handle rewrapped in new tarred cord. Ice cutters say there used to be two, and the other went through the ice with its owner.]),
    ("The Lock Plate", [A bronze plate the size of a family Bible, prised off the burned lock-keeper's house with a crowbar. The masons' mark is a square inside an arch, with a date that makes the plate fifty years older than the house. The green tarnish has been cleaned off one corner only. On Canal Street, nobody will even ask who took it down.]),
  ),
)
