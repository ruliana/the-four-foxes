// Case Leaflet — The Four Foxes, 1926
// The House That Would Not Blow Down
//
// Layout and print instructions live in ../_case-template.typ.

#import "../_case-template.typ": case-leaflet

#show: case-leaflet.with(
  // ── Colour palette ───────────────────────────────────────────────────────
  accent:      rgb("66683a"),
  dark-accent: rgb("464828"),
  dim:         rgb("66665c"),
  footer-dim:  rgb("727266"),
  text-col:    rgb("1f1e17"),

  // ── Cover ────────────────────────────────────────────────────────────────
  title:       ("The House That Would", "Not Blow Down"),
  tagline:     ["Plaster, timber, brick, a gale with a grudge, and three brothers who will not open the door."],
  summary:     [A winter gale flattens two show houses in a half-built suburb and leaves every other house on the street standing. The three brothers who built them have shut themselves inside the third, the brick one. Every night something knocks and asks, very reasonably, to be let in.],
  use-when:    [Use it for a siege, a land swindle, a family that keeps its secrets from outsiders, and weather that takes sides. The foxes are brothers too; let the two families look at each other.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [Any three cards start a case. A different three, a different mystery.],
  seeds: (
    ("Siege Seed", [The Eldest Brother + The Brick Show House + The Knock at the Brick House. A siege by night in the suburbs: who is knocking, and why are the brothers so sure the door must stay shut?]),
    ("Swindle Seed", [The Middle Brother + The Sales Pavilion + The Plat Map. A real-estate fraud: lots sold twice, a suburb that exists mostly on paper, and a gale that came at a very convenient hour.]),
    ("Foundling Seed", [The Matron + St. Hubert's Home for Foundlings + The Foundling Token. A slow case about an old fire, a fourth boy, and a charity that keeps very careful books.]),
  ),
  crossovers: (
    ("The Cornerstone Lodge", [Born here; also in _The Shortcut Through the Canal District_ and _The Sugar House in the Pines_.]),
    ("The Foundling Society", [From _The Sugar House in the Pines_; also in _The Sleeper in the Little Bed_.]),
    ("The Storm Court", [From _Thunder Over Pell Street_; also in _The Shortcut Through the Canal District_ and _The Slipper Left at Midnight_.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [Seabright Gardens is a suburb sold off a map: forty lots on the south shore of Long Island, six houses built, a striped sales tent, and a brass band on Sundays. Three brothers, raised in a foundling home for abandoned babies, sank everything into three show houses on Juniper Lane. In January a gale came off the Atlantic and took down the plaster one and the timber one in under a minute. The brick one stood. The brothers went inside it and bolted the door.],
  tone: (
    [Wet sand and lime dust, raw timber, bunting snapping in a salt wind, coal smoke, and a chimney that never stops drawing.],
    [A brisk comedy of salesmen and brothers up front; an old debt howling at the door behind it.],
  ),
  events: (
    ("The Gale on Juniper Lane", [A sales photographer's glass plates show it: two houses coming apart like paper in a wind that barely stirs the bunting next door. One plate shows a figure standing in the road, facing the houses, too blurred to know. Something heavy was dragged out of the timber rubble before the police arrived; the drag marks go to the road and stop.]),
    ("The Knock at the Brick House", [Every night at ten there are three knocks at the brick house and a pleasant voice asking to come in out of the cold. The brothers answer through the door and never open it. The neighbours each swear to a different voice. In the morning the snow on the step is smooth, and the door knocker is warm.]),
    ("The Orphanage Fire of 1909", [St. Hubert's Home for Foundlings burned on a windy night in 1909. The newspapers called three boys heroes for carrying the little ones out. The night porter, before he left the city, swore he saw four boys go back in. The admissions register for that year was never found in the ashes.]),
    ("The Auction Stopped Halfway", [The sheriff's forced sale of the two flattened lots is barely started when a bidder falls to the pavilion floor, coughing brick dust. Police clear the tent. Afterwards the cash box is short, and so is one deed. The last bidder anyone remembers was a man in a camel coat, which describes half the men there.]),
    ("Storm Flags for Saturday", [The weather bureau has run up storm warning flags for Saturday night. A surveyor's boy ran back from the dunes swearing the clouds were already turning in a slow ring, right over Juniper Lane, and that the wind smelled of struck matches. The sales office has called in every buyer to sign before the weekend.]),
  ),
  powers: (
    ("The Cornerstone Lodge", [A builders' lodge that buries a price under every cornerstone, and wants the whole country standing on foundations it owns. It is drawn to foundations, deeds, and old bargains. Signs here: a square-and-arch mark on the oldest stones in town, and houses that fall when they ought to stand.]),
    ("The Foundling Society", [A charitable society that takes in lost children, and wants to raise a generation that will never go home. It is drawn to the lost, the unwanted, and family secrets. Signs here: grown men who still call a matron "Mother," and records that go missing.]),
    ("The Storm Court", [An exiled court of wind and thunder that wants living bodies to wear again. It is drawn to promises, weddings, and bodies, strong or failing. Signs here: a gale that has blown at one door all winter.]),
  ),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Eldest Brother", [Walter Pruett, bricklayer, forearms scarred white by lime burns, hands as steady as a level. He talks through the letterbox, slowly, choosing every word, and has not crossed his own threshold in nine days. Protecting his brothers and the house, in that order, looks like all he wants. Whatever he keeps in the cellar, he goes down to check on it every hour.]),
    ("The Middle Brother", [The salesmen at the pavilion call Harold Pruett "the Professor": tweed suit and clip-on pince-nez on a building site, plans under one arm, never a speck of mud. All he appears to want is for the bank to take him seriously; he quotes interest rates to people who did not ask. He owes money all over the county, and on one note his brother's signature is not his brother's.]),
    ("The Youngest Brother", [Eddie Pruett, plasterer, whistles under his breath every waking minute and stops only when the wind picks up. He sits hunched forward, ready to run. He tells anyone, unasked, that the gale was nobody's fault. He seems to want to finish a fourth house, on the corner lot, before spring, and will not say who it is for.]),
    ("The Wrecking Contractor", [Conrad Vauss keeps asking which of the three brothers is the eldest. A big, soft-spoken man in a fur collar, always carrying a little brass fireside bellows, which he puffs at his cigar to keep it lit. He clears ruined lots for the insurers. What he seems to want is one more look at the brick house, standing, before it comes down.]),
    ("The Matron", [Mrs. Agatha Lindqvist is afraid of wind, and shows it: she flinches at a door slamming, a curtain lifting. She smells of harsh carbolic soap and violet breath cachous. Matron at St. Hubert's for thirty years, she raised the Pruett boys and calls them "my three." She seems to want to be forgiven by one of them. The parish ladies say there was a different matron before the fire.]),
  ),
  places: (
    ("The Brick Show House", [Behind bolted shutters, a coal fire burns day and night, and the chimney stack is hot to the touch from the street. Bunting from the opening party still sags across the porch. The rooms are new, square, and too warm. Only someone who searches the cellar finds the second bolt on its door, fitted on the cellar side.]),
    ("The Ruins on Juniper Lane", [One plaster column stands alone in the wreckage of the first house, holding up nothing. The air tastes of lime and wet pine. By day insurance men in galoshes pace and measure; by night small lights move among the beams, and the dogs on the lane all bark at the same corner at once.]),
    ("The Sales Pavilion", [Lucille Draper, top saleswoman, sits under the striped canvas with her shoes off and cold coffee in three cups. The tent was left in a hurry after the auction: hymn sheets for the band, a broken chair, a gramophone still on its stand. There are two plat maps pinned to the board, and they do not agree. The builders' men won't step inside.]),
    ("St. Hubert's Home for Foundlings", [Rebuilt in grey brick in Flatbush, it smells of carbolic and boiled cabbage, and the floors shine. Forty children eat in a silence like church. In the hall a rocking horse moves a little, though no child is allowed near it. On the plaque for the fire of 1909, one name has been chiselled out, and every child walks past it daily.]),
    ("The Lodge Hall", [The square-and-arch sign above the hardware store creaks in the wind like something rusty being worked loose. Upstairs, behind a green baize door, felt-padded and soundless, long tables, a tiled floor, and a mason's apron folded on a chair, still warm. Someone has been here in the last hour. A dead mason's family say the chairs in this room are worth more than the building.]),
  ),
  objects: (
    ("The Cornerstone Tin", [The lid is soldered shut and engraved with four sets of initials. The fourth has been scratched out with a nail. It is a cornerstone tin, the size of a cigar box, meant to be sealed into a foundation and never seen again. Something inside it slides when it is tilted. On Juniper Lane the workmen are betting a week's wages that nobody opens it.]),
    ("The Brass Bellows", [A fireside bellows of brass and black leather, polished from long handling. Dogs bark at it; horses sidle away from it. A ship's name is engraved down the nozzle, and the leather has been replaced more than once. Pawnbrokers say an identical pair turned up after another house blew down, in another town, years ago.]),
    ("The Plat Map", [Lucille Draper says this map is worth five hundred dollars to the right buyer and nothing to anyone else. A surveyor's plan of Seabright Gardens, three feet long, inked on linen, stamped by a Brooklyn firm. Lot 3 on Juniper Lane has been burned clean out of it with a cigarette, and the ash brushed carefully away.]),
    ("The Chimney Kettle", [Heavy enough that it takes two men to lift it off the hook. An iron kettle the size of a washtub hangs in the brick house's hearth, always near the boil, though the fire under it is small. The Matron, told of it, says the lid must on no account be lifted. A riveted patch on its belly is newer than the iron, and the rivets were hammered in from the inside.]),
    ("The Foundling Token", [Half a playing card, the four of hearts, cut zigzag the way mothers did when they left a baby at the home, so the halves would match if anyone ever came back. On the back, in faded pencil, one word: "Fourth." It is creased from years in a wallet. A rival builder says the man who carried it used to work for the Lodge.]),
  ),
)
