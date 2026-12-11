// Case Leaflet — The Four Foxes, 1926
// The Slipper Left at Midnight
//
// Layout and print instructions live in ../_case-template.typ.

#import "../_case-template.typ": case-leaflet

#show: case-leaflet.with(
  // ── Colour palette ───────────────────────────────────────────────────────
  accent:      rgb("4b5a88"),
  dark-accent: rgb("323f66"),
  dim:         rgb("60646f"),
  footer-dim:  rgb("6c707c"),
  text-col:    rgb("1a1b22"),

  // ── Cover ────────────────────────────────────────────────────────────────
  title:       ("The Slipper Left", "at Midnight"),
  tagline:     ["Glass beads, a borrowed limousine, a ballroom on a rooftop, and a shoe that fits nobody at all."],
  summary:     [A girl nobody knows walks into a New Year's ball on a hotel roof, dances only with the richest young man in New York, and runs at the first stroke of midnight. She leaves one glass slipper on the stairs. He has sworn to marry whoever it fits. Half the city is queuing to try it on, and someone is already wearing her face.],
  use-when:    [Use it for high society, ballrooms and kitchens, a frantic search across the city, and bargains that come due on the stroke of the hour.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [Any three cards start a case. A different three, a different mystery.],
  seeds: (
    ("Ball Seed", [The Heir + The Starlight Roof + The Glass Slipper. A race across New York for the girl from the ball, against the press and a crowd of impostors.]),
    ("Kitchen Seed", [The Scullery Girl + The Tremont House + The Dance Card. A household case of stepfamilies, debts, and a servant nobody looks at, with more to lose than a shoe.]),
    ("Bargain Seed", [The Couturière + The Salon of Madame Marraine + The Gold Watch Key. A slow case about what was lent for one night, and who has to pay it back.]),
  ),
  crossovers: (
    ("The House of Midnight", [Born here; also in _The Shortcut Through the Canal District_ and _The Sleeper in the Little Bed_.]),
    ("The Storm Court", [From _Thunder Over Pell Street_; also in _The Shortcut Through the Canal District_ and _The House That Would Not Blow Down_.]),
    ("The Mnemonic Market", [From _The Glass Men of Bleak Arcade_; also in _The Sleeper in the Little Bed_ and _The Sugar House in the Pines_.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [On New Year's Eve, Julian Delacorte, heir to the Delacorte department stores, gave a masked ball on the Starlight Roof and let it be known he would choose a wife there. At a quarter to twelve a girl nobody knew arrived in a gown of glass beads. At midnight she ran. She left one glass slipper on the service stairs. The white limousine that brought her was found at dawn in the Washington Market, burned out, smelling of roast pumpkin.],
  tone: (
    [Champagne and cold air on a rooftop, jazz from a hotel band, coal ash and soap in a basement kitchen, and the city's clocks all striking a little out of time.],
    [Glamour and a citywide romance up front; a loan coming due behind it.],
  ),
  events: (
    ("The Midnight Run", [Eight hundred guests see her run at the first stroke of twelve and cheer, taking it for a game. A doorman saw a second woman go down the service stairs after her, carrying a parcel the size of a shoebox. A trail of glass beads runs down eleven flights and stops at a basement door that should have been locked.]),
    ("The Slipper Trials", [At the Delacorte store on Sixth Avenue, girls queue round the block to try on the slipper while newsreel cameras grind for the picture houses. It has not fitted one of them. The cameraman has noticed the same face behind the heir's shoulder in every reel he has shot, and it does not belong to anyone on the staff.]),
    ("The First Mrs. Delacorte", [In 1902 the old Mr. Delacorte married a bride nobody knew at a midnight ceremony and buried her a year later. Her jewels were never found. In the family vault in Green-Wood, her niche is empty, and the keeper says it always smells of orange blossom in there, even in January.]),
    ("The Engagement Notice", [On Sunday the Times will print that Julian Delacorte is engaged to the girl from the ball. Nobody at the paper agrees who telephoned it in: a young man, an old woman, a girl with a cold. The typed copy that followed by messenger carries a thumbprint in silver paint.]),
    ("The Raid on the Card Party", [Prohibition agents break into Mrs. Tremont's bridge party halfway through the second rubber of games. Gin goes down the sink. A maid runs out of the area door below the street with something wrapped in a dish towel. Left on the card table is a black beaded evening bag like a thousand others, and not one guest will own it.]),
  ),
  powers: (
    ("The House of Midnight", [A society couture house that lends gowns, cars, names, and whole better lives, all due back at midnight. It wants every good name in the country on its books. It cannot reclaim a single thing before the clock strikes twelve.]),
    ("The Storm Court", [An exiled court of wind and thunder: princes, magistrates, and servants who lost their bodies centuries ago and now travel inside storms. It wants living bodies to wear again, and a throne on dry land. It cannot cross a threshold unless someone inside invites it.]),
    ("The Mnemonic Market", [A trade with no premises: brokers, bottlers, and buyers who draw memory out of people and sell it in stoppered glass. It wants memory as alibi, leverage, and identity, and everyone's past for sale. It can only take a memory from someone asleep, drunk, or willing.]),
  ),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Scullery Girl", [Nell Ashby has ash ground into the creases of her knuckles and smells of coal and yellow soap. She sits up very straight, like someone taught to. She flinches every time a clock strikes. She seems to want to be forgiven, by someone she will not name, for something she says she did not mean to keep.]),
    ("The Chauffeur", [Frank Ratner owes his job to an employer he has never met and has been paid every Friday for six years by envelope. Short, quick, whiskers trimmed to a point; his hands are always cold and always busy, rolling cigarettes he never smokes. He seems to want to be left alone. Children on his street say his old car is worth a fortune to somebody uptown.]),
    ("The Stepmother", [Her bridge partners say Lavinia Tremont could sell a dead horse to the man who shot it. Handsome, grey-eyed, a gaze that tots up what everything in a room is worth. She carries a little enamelled pill box and hides what is in it. Her one visible aim is a good match for one of her two daughters, any good match, before the bank calls in the house.]),
    ("The Heir", [Dockers say his father used to meet a ship every New Year's Eve. Julian Delacorte, twenty-four, sits in the family store in a dinner jacket at ten in the morning, the glass slipper in his lap like a bird. Every hour he describes the girl's face again, and every hour it changes. He seems to want to find her more than anything.]),
    ("The Couturière", [Madame Marraine is always measuring: a sleeve, a waist, a stranger's wrist, with a yellow tape she carries round her neck. A tiny, upright woman in black, straight-backed as a hatpin. She wants the slipper trials stopped, it appears, at once, and will not say why. A rival house says her patterns came from somewhere in Europe that no longer exists.]),
  ),
  places: (
    ("The Starlight Roof", [The great clock above the bandstand has no hands, and nobody on the staff will touch it. A ballroom twenty storeys up, a glass roof that slides open to the stars, palm trees in tubs, a jazz band that plays till three. Everyone who comes is seen; the society columns have a man at every table. Coat-check girls say the cloakroom is never quite as cold as the air outside.]),
    ("The Tremont House", [Gaslight still, on Gramercy Park, because Mrs. Tremont has not paid for the electric. Upstairs, mirrors and dust sheets; downstairs, the kitchen, hot and lit by the coal range. The family left the parlour in a hurry after the raid: cards face up, chairs pushed back. By night the house is grand; by day the creditors can see through the windows.]),
    ("The Washington Market at Dawn", [Old Mr. Pagano, who sells squash and onions, found the car. Frozen slush and cabbage leaves underfoot, crates and horse carts, porters' breath steaming. The scorched patch where the limousine burned has been scrubbed so clean it shines among the filth. Pagano's son, who unloads the first wagon every morning, has not turned up since New Year's Day.]),
    ("The Salon of Madame Marraine", [Seamstresses sew in silence in a long upper room off Fifth Avenue, under a skylight. The air smells of pressing irons, starch, and something sweeter. The cutting tables are older than the building, carved with dates two centuries back. Behind the fitting mirrors is a narrow room that only shows to someone who searches. Old tailors on Orchard Street say Marraine's girls used to work for the Delacortes.]),
    ("The Clock Room", [The great clock in the Metropolitan Life tower runs by machinery the size of a locomotive. It is warm up there, out of the wind, and feels safe. The door to the clockworks is bolted from inside, and the keeper has a key only for the outside. Somebody has been sleeping on the floor by the escapement: a blanket, a cup. The police say a girl was asking the way up on New Year's Eve.]),
  ),
  objects: (
    ("The Glass Slipper", [There are two of them, and both are for the left foot. Clear glass, cut like a decanter, heavy and cold. Inside the heel of each is a gilt label: a couture house's mark and a lot number, the numbers one apart. The heir has one; the other turned up in a pawnshop on Delancey Street. Pawnbrokers say whoever wears a pair will never take them off.]),
    ("The Gold Watch Key", [Smooth and heavy, warm in the hand, on a short black ribbon worn soft. It is the key for winding a fine watch, stamped by a Swiss maker, and it fits no watch the Delacortes own. It was found in the burned limousine. Delacorte's dead wife's family say it once belonged to her and was buried with her.]),
    ("The Limousine Mascot", [A silver figure of a dancing girl, wrenched off the radiator cap of the burned car, blackened on one side and dented across the face. Set on a table, it turns, slowly, overnight, until it faces east. The Herald says there were two white limousines in the city that night, and only one ever went back to its garage.]),
    ("The Invitation", [The name on it has been cut out with nail scissors, cleanly, leaving a window in the card. Otherwise it is a stiff square of white board, engraved in silver: the Starlight Roof, New Year's Eve, masks obligatory. On the back, in a lady's hand, a warning: "Not one minute past."]),
    ("The Dance Card", [A ballroom dance card, for noting who has claimed each dance, with a silver pencil on a cord. Every line, waltz and foxtrot alike, is filled with the same name, "J.D.", in eleven different hands. A torn corner has been mended with stamp paper. The mother of a rival debutante has offered two hundred dollars for it, no questions.]),
  ),
)
