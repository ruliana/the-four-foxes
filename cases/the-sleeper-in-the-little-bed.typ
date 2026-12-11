// Case Leaflet — The Four Foxes, 1926
// The Sleeper in the Little Bed
//
// Layout and print instructions live in ../_case-template.typ.

#import "../_case-template.typ": case-leaflet

#show: case-leaflet.with(
  // ── Colour palette ───────────────────────────────────────────────────────
  accent:      rgb("88702a"),
  dark-accent: rgb("5e4c1a"),
  dim:         rgb("6a6555"),
  footer-dim:  rgb("767060"),
  text-col:    rgb("221d14"),

  // ── Cover ────────────────────────────────────────────────────────────────
  title:       ("The Sleeper in", "the Little Bed"),
  tagline:     ["Three bowls, a broken chair, a gold-haired stranger asleep upstairs, and not one memory in her head."],
  summary:     [A family comes home from a winter walk to find their porridge eaten, a chair broken, and a young woman with gold hair asleep in their son's bed. She remembers nothing, not even her name. By evening three families want her back, and no two of them describe the same girl.],
  use-when:    [Use it for a snowbound country house, a stolen identity, and polite people telling enormous lies over tea. Play it slow and close, then crack it open.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [Any three cards start a case. A different three, a different mystery.],
  seeds: (
    ("House Seed", [The Sleeper + The Ursell House Nursery + The Three Porridge Bowls. Who is she? A snowbound house mystery where every answer anyone offers is a lie that helps them.]),
    ("Claimant Seed", [The Society Mother + The Railway Hotel + The Hearing Before the Judge. Three families claim one girl: a case of wills, impostors, and a mother who may want the wrong daughter.]),
    ("Memory Seed", [The Mnemonic Market + The Memory Parlour + The Blue Medicine Bottle. What was taken out of her head, who bought it, and what they mean to do with it.]),
  ),
  crossovers: (
    ("The Mnemonic Market", [From _The Glass Men of Bleak Arcade_; also in _The Slipper Left at Midnight_ and _The Sugar House in the Pines_.]),
    ("The House of Midnight", [From _The Slipper Left at Midnight_; also in _The Shortcut Through the Canal District_.]),
    ("The Foundling Society", [From _The Sugar House in the Pines_; also in _The House That Would Not Blow Down_.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [Ursell House stands above a frozen millpond in the Catskills, built on the fortune of a patent liniment, a cure-all rub. One January morning the Ursells walked out for half an hour while their porridge cooled. They came back to an open door, an empty bowl, a broken chair, and a stranger asleep in their son's bed. She woke polite, frightened, and empty. Three families have telephoned to claim her since. A county judge will decide on Monday.],
  tone: (
    [Frost ferns on the windows, porridge and brown sugar, coal fires, starched linen, and snow so deep the house creaks under it.],
    [A comedy of manners up front; a girl with nothing inside her, and a market for what was taken.],
  ),
  events: (
    ("The Breakfast Left to Cool", [Three bowls on the table, one scraped clean; a small chair in pieces by the fire; a stranger asleep upstairs. By lunchtime the village has decided she is a burglar's girl and the burglar is still about. On the doormat, nobody has yet looked closely at the print of a woman's heeled shoe, in something dark red.]),
    ("The Three Telephone Calls", [The village switchboard operator puts through three calls to Ursell House in one evening, each claiming the girl. The third is cut off mid-sentence: she hears a train whistle and a man say, "She's taken it with her." Then the operator leaves her board, walks out into the snow, and does not come back.]),
    ("The Highcrest Escape", [Three winters ago a patient walked out of the Highcrest tuberculosis sanatorium in her nightgown, into a blizzard, and was never found. That same night her room was emptied down to the bedstead and the bedstead taken away. Nobody saw it go. The night nurses still say they hear a tune in that corridor, very faintly, when the wind drops.]),
    ("The Hearing Before the Judge", [On Monday the county judge will rule on who the girl belongs to. Three claimants have filed. A fourth set of papers arrived by post this morning, unsigned, with a lock of gold hair in a twist of tissue. The clerk saw the man who posted it only from behind, and swears he carried a hatbox.]),
    ("The Sleepwalker", [Every night the girl walks the house in her sleep and tries every bed in it. Mr. Ursell has rigged a flash camera on the landing. The photographic plates show her clearly, and in two of them a second figure at the end of the hall, seen from behind. Each morning there are wet footprints on the back stairs, larger than hers, going up only.]),
  ),
  powers: (
    ("The Mnemonic Market", [Steals, bottles, and sells memory as alibi, leverage, and identity. It is drawn to secrets, grief, and witnesses. Signs here: a girl with nothing in her head, and a beauty parlour whose customers come out calmer than they went in.]),
    ("The House of Midnight", [A society couture house that lends people better lives until midnight, and wants every good name in the country on its books. It is drawn to ambition, vanity, and borrowed things. Signs here: a frock too fine for anyone who claims her, with a couture label and a lot number.]),
    ("The Foundling Society", [A charitable society that takes in lost children, and wants to raise a generation that will never go home. It is drawn to the lost, the unwanted, and family secrets. Signs here: papers that prove whatever their holder needs, and claimants who already know her name.]),
  ),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Sleeper", [Grey eyes that find every door in a room, gold hair cut short and badly, as if in the dark. She calls herself "Miss Smith" and blushes. Polite, hungry, frightened of mirrors. She seems to want only to be told who she is, and believes whoever tried last. She lies, badly, about the thin white scar around her wrist.]),
    ("Mr. Ursell", [For twenty years Otto Ursell has paid one bill on the first of every month and never said to whom. A huge, slow man who stoops through doorways and sits in chairs as if apologising to them; he wrestled a bear twice nightly in a circus before the liniment made him rich. He seems to want to be left alone, and the girl gone, gently.]),
    ("Mrs. Ursell", [The cook says Margit Ursell has not slept since the girl came. She carries the house keys on a chatelaine chain at her waist and a folded letter in her apron pocket, which she touches like a sore tooth. She seems to want to get out of the country and back to the city. Albany pawnbrokers say she used to work for a dressmaker on Fifth Avenue.]),
    ("The Society Mother", [Mrs. Cornelia Vanderloo dabs her eyes with a handkerchief that is always dry. She arrived at eleven in the morning in an ermine evening wrap and diamonds, and tells everyone, unasked, that her daughter was always "a difficult girl." She seems to want her daughter back, and badly wants to get even with whoever took her.]),
    ("The Ursell Boy", [Teddy Ursell, nine, smells of peppermint and wet mittens and is frightened of the girl in a way he cannot hide; he leaves any room she enters. It was his bed. He seems to want to be forgiven for something: he keeps saying the back door was not his fault. He has a new silver dollar he will not explain.]),
  ),
  places: (
    ("The Ursell House Nursery", [Christmas paper chains still loop the ceiling, and a birthday cake is already ordered for Sunday. A small bed under the eaves, its covers turned back; a toy fort; a coal fire. One floorboard by the window creaks, and only that one. A rival liniment maker says the house was built from his plans. The window is latched from the outside, two storeys up.]),
    ("The Railway Hotel", [Two keys hang on hook twelve, and the register shows the room let once. The Kingston railway hotel smells of coal smoke and boiled coffee, and after midnight it fills with salesmen and quieter people. Room twelve was left in a hurry: a stocking, a train timetable, the bed not slept in. Children in the yard say whoever sleeps there has bad dreams.]),
    ("The Highcrest Sanatorium", [The cold is the first thing: every window open to the mountain air, patients in fur rugs on long verandas, coughing quietly. The doctors are kind and very busy. Birds will not nest on the east wing, and a newspaper says a hearse came up the hill twice last week. In the third-floor corridor, a door has been papered over.]),
    ("The Memory Parlour", [Madame Rosalind, in a lilac smock, runs it as a beauty parlour on Wall Street in Kingston: hot-iron marcel waves, manicures, and "restful treatments" in a curtained back room. Bright electric light, scented steam, fresh paint over an old sign. The town's women go; the town's men will not set foot inside. Sailors say there used to be two parlours, one in each river town.]),
    ("The Millpond Ice Fair", [Brass band, roast chestnuts, skates rasping on hard ice, and a strongman lifting a pony for a nickel. The whole town is out on the millpond, loud and rough with cold. In the middle, someone has sawn a perfect square hole in the ice, and roped it, and nobody mentions it or skates near it.]),
  ),
  objects: (
    ("The Three Porridge Bowls", [Three blue bowls, large, middle, and small, in a glaze a museum man dates to 1750. That is impossible: the Ursells bought them new at Christmas. Painted inside each rim is a name, and the name in the small bowl is not Teddy. The cook refuses to wash them, and has warned the maids never to eat from them.]),
    ("The Music Box", [Cold walnut, smooth from handling, with a lid that will not stay shut. Inside, a brass comb and drum stamped by a Geneva maker, playing half a waltz. It plays on its own in the night, never the second half. The hall boy has bet the footman a dollar that it plays louder when the girl is in the room.]),
    ("The Little Chair", [The boy's chair has been mended before: new pegs, new glue, an old crack bound in wire. Now it is in five pieces. A cabinetmaker from the village turns over the splintered legs and says, flatly, that a slim young woman could never have broken it this way. Something much heavier sat in it.]),
    ("The Blue Medicine Bottle", [A small cobalt bottle with a glass stopper, found under the pillow the girl woke on, still warm and smelling of cloves. The label has been soaked off and the pharmacist's code scratched from the base. It is empty. A dead patient's family at Highcrest say a bottle like it is worth more than the house it was found in.]),
    ("The Pawn Ticket", [Someone wrote "Do not redeem" across a pawnbroker's ticket in brown ink, in a careful convent-school hand. It is for lot 1189, pledged at a shop on the Bowery for eleven dollars, and found sewn into the girl's hem. A newspaper once reported the pawnbroker used to work for a society house uptown.]),
  ),
)
