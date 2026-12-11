// Case Leaflet — The Four Foxes, 1926
// The Glass Men of Bleak Arcade
//
// Layout and print instructions live in ../_case-template.typ.

#import "../_case-template.typ": case-leaflet

#show: case-leaflet.with(
  // ── Colour palette ───────────────────────────────────────────────────────
  accent:      rgb("655b73"),
  dark-accent: rgb("453d52"),
  dim:         rgb("69636f"),
  footer-dim:  rgb("77717e"),
  text-col:    rgb("201d22"),

  // ── Cover ────────────────────────────────────────────────────────────────
  title:       ("The Glass Men", "of Bleak Arcade"),
  tagline:     ["Wet tram rails, bottled memories, porcelain hands, and manufactured souls trying not to die on schedule."],
  summary:     [Five artificial people have walked out of the laboratory that made them. They have learned how short their lives were meant to be, and they want more time. The newspapers call them escaped lunatics. The company that built them calls them defective property, and has hired a man to retire them quietly, one by one.],
  use-when:    [Use it for rain-soaked noir, a manhunt with a conscience, and the question of who counts as a person.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [Three cards start a case. Pick a different three and the same rain falls on a different mystery.],
  seeds: (
    ("Manhunt Seed", [The Copy Hunter + Bleak Arcade + The Celluloid Identity Card. Fugitives in the rain and a hunter on their heels. Sooner or later the foxes must decide whose side the agency is on.]),
    ("Memory Seed", [The Runaway Chorus Girl + The Photographic Studio + The Wax Memory Cylinder. A sad case of stolen pasts and invented love, where someone's childhood was bought at auction and someone else wants it back.]),
    ("Labour Seed", [The Laboratory Blackout + The Dynamo Basement + The Radium Heart Battery. Industrial secrecy and disposable workers. The question is not who escaped, but whether made things are allowed to refuse.]),
  ),
  crossovers: (
    ("The Mnemonic Market", [Born here; also in _The Ark Beneath the Sand_ and _The Engine Beneath the Black Tide_, and in _The Long Winter_.]),
    ("The Foreign Occult Bureau", [From _The Ark Beneath the Sand_; also in _The Tournament at Black Reef_.]),
    ("The Deep Choir", [From _The Engine Beneath the Black Tide_; also in _Thunder Over Pell Street_.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [Behind a respectable brass plate downtown, Halvorsen Galvanic has been building people: celluloid plastic and wax, porcelain and galvanic tissue that twitches with electric current, and memories bought from the poor at a dollar a year. The copies were sold as servants, nurses, and chauffeurs, each made to last four years. Five have run. They are looking for the man who designed them before their time is up, and the company wants them found first.],
  tone: (
    [Rain on electric signs, hot projector dust, perfume in lift cages, tram sparks over puddles, and rooms lit too brightly.],
    [Noir pursuit up front; industrial blasphemy and fragile personhood underneath.],
  ),
  events: (
    ("The Rooftop Flight", [A barefoot woman runs across the arcade's glass roof in the rain, a man in a raincoat behind her. The crowd below thinks it is a stunt for the moving pictures and applauds. She clears a gap nobody should clear.]),
    ("The Hotel Anatomist Opened Up", [A celebrated anatomist dead in his hotel suite, in silk pyjamas, his instruments laid out neatly. His pockets have been searched like a filing cabinet. Every photograph in the room has had its face cut out.]),
    ("The Laboratory Blackout", [Every dynamo in the laboratory fails at once, and violet emergency lamps burn for eleven minutes. When power returns, five cots are empty, the night watchman is sitting very still, and the drawers hang open.]),
    ("The Memory Auction", [A hotel ballroom after midnight, bidders raising paddles for wax phonograph cylinders. Lot 14 is "A happy childhood, Ohio, with dog." It sells for the price of a house. Someone in the back row is weeping.]),
    ("The Body in the Doorway", [A man shot twice in a doorway on Bleak Arcade. Under the skin of his wrist, where veins should be, there is fine copper wire. The body is taken away before the morgue can open its books.]),
  ),
  powers: (
    ("The Mnemonic Market", [A trade with no premises: brokers, bottlers, and buyers who draw memory out of people and sell it in stoppered glass. It wants memory as alibi, leverage, and identity, and everyone's past for sale. It can only take a memory from someone asleep, drunk, or willing.]),
    ("The Foreign Occult Bureau", [A foreign state office of scholars, soldiers, and clerks with diplomatic papers, cataloguing every miracle and relic it can reach. It wants impossible things in its vaults, turned into state power. It cannot act openly on foreign soil: every move must be deniable.]),
    ("The Deep Choir", [Something vast below the sea, heard as a hymn by sleepers and divers. It wants iron, light, and dreaming minds pulled down into the dark. It has no hands on land, only those who have heard it.]),
  ),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Copy Hunter", [Jack Morrow: raincoat, soft hat, sleepless eyes, and a revolver he cleans more than he fires. Ex-police, now on a company retainer. He looks at hands before faces. He wants this to be his last job. He will not say how he tells a copy from a man, and lately he has stopped being sure.]),
    ("The Runaway Chorus Girl", [Lila Dane: pinned curls, fox-fur collar, a perfect smile that drops the moment she thinks nobody is looking. She remembers a childhood in Ohio in perfect detail, down to a dog called Rufus. She wants a doctor who will not ask questions. She will not say where she slept last night.]),
    ("The Memory Surgeon", [Dr. Ansel Varga: clean cuffs, silver spectacles, a soft voice and very gentle hands. He calls his patients clients and his work transcription. He wants his missing records back. He will not say whose memories are in his own head, and sometimes he pauses mid-sentence as if checking.]),
    ("The Tycoon Engineer", [Erik Halvorsen: patent-leather shoes, white gloves indoors, the warmth of a host who believes owning a thing is a kind of love. His name is on the brass plate and on forty patents. He wants this closed before the shareholders meet. He will not say how long he expects to live.]),
    ("The Hotel Pianist", [Felix Arno: thin wrists, nicotine fingers, a cheap dinner jacket. He plays every night in the Rain Hotel bar and watches the room in the mirror above the keys. He wants to be left alone with his music. He will not say why his hands never shake, or why he has never played a wrong note.]),
  ),
  places: (
    ("Bleak Arcade", [A glass-roofed arcade four blocks long: electric signs, shuttered stalls, wet tiles, footsteps that echo twice. After midnight it belongs to the lonely, the sleepless, and men selling things that fell off trucks. Everyone here has seen the runaways. Nobody will tell the police.]),
    ("The Photographic Studio", [Third floor over a pawnshop: painted backdrops, hot lamps, powder puffs, trays of chemicals. One wall is pinned with hundreds of portraits of strangers, each labelled with a date and a price. Some faces appear twice, years apart, in different clothes, and have not aged.]),
    ("The Dynamo Basement", [Under the laboratory: sweating brick, humming generators, cables thick as a wrist. A metal taste settles on the tongue before the lights flicker. Five cots stand in a row with leather straps, and each has a name scratched into the underside of its frame.]),
    ("The Municipal Archive", [Steel drawers, dust sheets, green reading lamps, and enough paper to bury a life twice over. The clerk is helpful and very slow. Births, deaths, marriages, patents. The files the foxes want were signed out last week, under a name that is on no staff list.]),
    ("The Rain Hotel Roof", [Water tanks, slate tiles, the frame of a dead electric sign, and the tram wires humming just past the parapet. High, slick, and nowhere to go but down. Someone has been sleeping up here: a blanket, an empty tin of peaches, and a child's drawing of a dog.]),
  ),
  objects: (
    ("The Celluloid Identity Card", [A translucent card with typed lettering sealed inside: a name, a serial number, a date of manufacture, and an expiry. Warm at the edges and too flexible, it feels wrong in the fingers. The photograph is of a stranger. The serial number has been scratched out and written in again by hand.]),
    ("The Wax Memory Cylinder", [A brown phonograph cylinder wrapped in tissue, faintly perfumed, with a fingerprint pressed deep into one end before the wax cooled. A label in a neat hand reads "Summer, 1911. Lake. Mother." On an ordinary phonograph it plays only rain.]),
    ("The Radium Heart Battery", [A metal capsule the size of a hen's egg, ribbed for grip, ticking softly. Through a slit, a blue-green light pulses about once a second. It is warm, and getting warmer. A watchmaker would say the ticking is slowing down. A doctor would tell you to put it down.]),
    ("The Iris-Shutter Glass Eye", [A blown-glass eye with a brass shutter nested in the pupil, beautiful and unmistakably made. The shutter still opens and closes on its own, slowly, as if adjusting to the light. The maker's mark on the back is a tiny H inside a circle.]),
    ("The Unfinished Porcelain Hand", [Pale ceramic fingers on a wire wrist, life-sized, smooth everywhere except one thumb left rough with tool marks. A pencilled tag on the wrist reads "For L. Do not finish." The fingerprints on the other four fingers are perfect, and belong to someone real.]),
  ),
)
