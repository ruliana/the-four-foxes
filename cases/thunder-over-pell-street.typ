// Case Leaflet — The Four Foxes, 1926
// Thunder Over Pell Street
//
// Layout and print instructions live in ../_case-template.typ.

#import "../_case-template.typ": case-leaflet

#show: case-leaflet.with(
  // ── Colour palette ───────────────────────────────────────────────────────
  accent:      rgb("4d6b62"),
  dark-accent: rgb("304841"),
  dim:         rgb("5f6663"),
  footer-dim:  rgb("6a716d"),
  text-col:    rgb("211b18"),

  // ── Cover ────────────────────────────────────────────────────────────────
  title:       ("Thunder Over", "Pell Street"),
  tagline:     ["Lantern silk, tong pistols, wedding drums, and an old storm demanding a bride."],
  summary:     [A wedding procession on Pell Street walks into gunfire, and thunder cracks out of a clear sky. When the lanterns are lit again, the bride is gone. By midnight half the quarter is looking for her, and not everyone who wants her found wants her alive and unmarried.],
  use-when:    [Use it for crowded streets, rooftop chases, comic bravado, and an old, patient dread under the noise. A good first case: the trouble starts in public, and the foxes can already be standing in the crowd.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [Three cards start a case. Pick a different three and the same quarter gives a different mystery.],
  seeds: (
    ("Wedding Seed", [The Runaway Bride + Mott Street Wedding Hall + The Jade Marriage Seal. A kidnapping played as a chase across rooftops, banquet halls, and tunnels. Find the bride before a ceremony that must not be finished, and decide what to do with her once you have.]),
    ("Tong Seed", [The Tong Treasurer + The Funeral Gunfight + The Storm Bottle. An underworld case of debts and leverage, where a dead man's funeral hides a trade and every tong in the quarter is short of money. Nobody wants the police; everybody wants a witness.]),
    ("Occult Seed", [The Herbalist Cellar + The Magistrate in Exile + The Black-Lacquer Spectacles. A slow case of sealed doors, old scripts, and a court that should have died centuries ago. The kidnapping is only the noise on top; the danger is in what everyone is too polite to say.]),
  ),
  crossovers: (
    ("The Storm Court", [born in this case; also in _The Engine Beneath the Black Tide_ and _The Tournament at Black Reef_.]),
    ("The Deep Choir", [born in _The Engine Beneath the Black Tide_; also in _The Glass Men of Bleak Arcade_.]),
    ("The Black Reef Syndicate", [born in _The Tournament at Black Reef_; also in _The Ark Beneath the Sand_.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [On the wettest night of the spring, a wedding procession turns onto Pell Street in New York's Chinatown and walks into pistol fire. By morning the quarter is shut tight: tong guards on every doorstep, police wagons circling, shutters down. The old men in the tea houses say this has happened before, a long time ago, in another country, and that that bride was never found.],
  tone: (
    [Rain on lacquered brick, firecracker smoke, wet paper lanterns, and telephone wires that hum just before lightning lands.],
    [Comedy and gunplay in the street; something very old and very patient behind the shutters.],
  ),
  events: (
    ("The Wedding Procession Shattered", [Drums and cymbals, then shots from an upstairs window and a thunderclap with no cloud above it. When the lanterns are relit, the bride's chair is empty and its curtains are scorched.]),
    ("The Funeral Gunfight", [Shooting breaks out among mourners at the Doyers Street bend. Two men die, and the bearers run off with the coffin, carrying it like it holds nothing at all.]),
    ("The Raid on the Gambling Hall", [Police wagons block both ends of the street at two in the morning. Fan-tan tables go over, forty men are arrested, and one of them is taken aside for a private word.]),
    ("The Herb Shop Burned", [Fire guts a shop full of dried roots and porcelain jars before dawn. The firemen find no body, but the cellar door was locked from the inside.]),
    ("The Rooftop Storm Rite", [Above the telephone exchange, someone has set a wedding altar under open sky: red silk, two cups, an empty chair. The wind is rising off the river, and the storm is coming in early.]),
  ),
  powers: (
    ("The Storm Court", [An exiled court of wind and thunder that wants living bodies to wear again. Here: one marriage completed under thunder before dawn, and one of its courtiers walks the quarter in flesh, with a title and servants.]),
    ("The Deep Choir", [Something below the sea that pulls iron, light, and dreaming minds downward. Here: it hates the Storm Court as the sea hates the sky. Men at the river docks have started humming the same hymn in their sleep.]),
    ("The Black Reef Syndicate", [Moves narcotics, weapons, relics, and hired muscle behind honest-looking fronts. Here: it holds the paper on half the quarter's debts, and wants the tongs paying, quiet, and owing it more after tonight.]),
  ),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Runaway Bride", [Chu Mei Lin, nineteen, in red wedding silk torn off at the knee for running. One pearl earring; the other is gone. She talks fast, lies badly, and looks up every time thunder speaks. She wants to be out of the city tonight. She will not say who she was marrying, or why she agreed.]),
    ("The Tong Treasurer", [Lew Kwan, a narrow man in a grey English suit, carrying a furled umbrella he never opens. Polite in four languages, warm in none. He wants tonight's losses written off by morning and the police gone from the street. He will not say what the wedding cost, or who paid for it.]),
    ("The Magistrate in Exile", [An old man in a cloud-embroidered robe no tailor has cut in two hundred years. Skin like yellowed paper, long clean nails, dark spectacles he never removes. His English is courteous and very old-fashioned. He wants the bride returned to him, unharmed. He will not say how old he is.]),
    ("The Herbalist Widow", [Mrs. Ng, sixty, grey hair pinned hard, ink on her cuffs and camphor on her hands. She weighs roots on a brass scale and listens more than she talks. She wants the police and the tongs out of her shop. She knows what the old men in the tea houses mean, and will not say it to strangers.]),
    ("The Police Interpreter", [Harry Sung, round hat, city shoes, notebook always open. Born on Mott Street, paid by the precinct, trusted by neither. He translates more slowly than he understands. He wants a big arrest with his name on it. He will not say who else pays him.]),
  ),
  places: (
    ("Mott Street Wedding Hall", [A banquet room over a fish market, red banners on every wall, roast duck going cold on the platters. The guests are still here, afraid to leave and afraid to stay, while an uncle argues with a policeman in two languages. On the family altar the incense has burned down black.]),
    ("Pell Street Arcade", [A covered passage of signboards, birdcages, and steaming noodle counters, under too many upstairs windows. Tonight every window has someone behind it. The songbirds have gone silent and will not sing until the weather breaks. Anyone can vanish here in ten steps; anyone can be seen doing it.]),
    ("The Herbalist Cellar", [Down a ladder under a herb shop: roots hanging from the beams, porcelain jars in ranks, bitter smoke from a brazier. Cooler than the street, and very quiet. At the back is a small door lacquered black and locked, and every jar on the shelf beside it is cracked.]),
    ("The Telephone Exchange Roof", [Seven storeys up among water towers and fans of telephone wire, with the whole quarter lit below. The wind never stops here, and the wires sing in a key that sets the teeth on edge. Someone has chalked old characters along the parapet, and the rain has not washed them off.]),
    ("The River Tunnel Dock", [A brick tunnel from a Doyers Street cellar to a stone landing on the East River. Black water, coal grit, ropes swollen with damp. Launches come and go without lights or papers. The watchman sits on a crate with a shotgun across his knees and swears he has seen nothing all week.]),
  ),
  objects: (
    ("The Jade Marriage Seal", [A thumb-sized cylinder of dark green jade carved with bands of cloud. It is cold, and stays cold in a closed hand. The base is cut with a seal in an archaic script that no shop on Mott Street will read aloud. A hairline crack runs through it. Pawnbrokers say it is worth a house, or nothing.]),
    ("The Storm Bottle", [A clear medicine flask wired in brass, half full of grey vapour that moves by itself. The neck is warm. When the weather turns, the vapour flickers like distant lightning. A pharmacy label from a Canton shop has been half scraped off. Sailors say you can buy a wind in a bottle; nobody says the price.]),
    ("The Black-Lacquer Spectacles", [Round dark lenses in a folding frame, glossy as wet ink, the silver hinges shaped like tiny thunderheads. Through them the street looks like a winter night, and some of the people in it look different. An optician would date the frame to an emperor two centuries dead.]),
    ("The Paper Funeral Effigy", [A paper servant nearly a man's height, painted in silks and made to be burned at a funeral. It never was. It is singed at the hem, stiff with damp, and far heavier than paper should be. Its face was repainted recently, with care, by someone who knew the dead man well.]),
    ("The Brass Thunder Key", [A long ceremonial key with jagged teeth, its ring cast as a dragon coiled around an empty hole. Small scorched fingerprints, like a woman's, are burned into the shaft. No lock on Pell Street fits it. The empty ring looks made to hold something round.]),
  ),
)
