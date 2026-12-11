// Case Leaflet — The Four Foxes, 1926
// The Tournament at Black Reef
//
// Layout and print instructions live in ../_case-template.typ.

#import "../_case-template.typ": case-leaflet

#show: case-leaflet.with(
  // ── Colour palette ───────────────────────────────────────────────────────
  accent:      rgb("7a5a42"),
  dark-accent: rgb("553b2a"),
  dim:         rgb("6a625b"),
  footer-dim:  rgb("746c65"),
  text-col:    rgb("241c18"),

  // ── Cover ────────────────────────────────────────────────────────────────
  title:       ("The Tournament", "at Black Reef"),
  tagline:     ["Invitation cards, cliffside matches, hidden ledgers, and an island house where every guest is being judged."],
  summary:     [A celebrated patron of sport invites forty guests to a fighting tournament on his island beyond the shipping lanes. The matches are real. So are the blackmail, the contraband, and the quiet sorting of who can be bought and who must disappear. A guest is already dead in the boathouse, and the launch home does not run until Sunday.],
  use-when:    [Use it for stylish danger, physical bravado, and a closed circle where everyone has a second reason to be there.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [Three cards start a case. Pick a different three and the same island hides a different prey.],
  seeds: (
    ("Tournament Seed", [The Veteran Boxer + The Cliffside Arena + The Enamel Invitation. A competition, a hidden mission, and guests slowly realising the house has other uses. One fox may have to fight.]),
    ("Spy Seed", [The House Musician + The Wireless Room + The Ledger of Silk Accounts. Signals, code phrases, and quiet movement through a house pretending to be only luxurious. Nobody is who their invitation says.]),
    ("Underworld Seed", [The Harbor Pilot + The Boathouse Corpse + The Dragon Cane. A dirtier case of smuggling routes, supply launches, and debts collected under tropical moonlight.]),
  ),
  crossovers: (
    ("The Black Reef Syndicate", [Born here; also in _Thunder Over Pell Street_ and _The Ark Beneath the Sand_.]),
    ("The Storm Court", [From _Thunder Over Pell Street_; also in _The Engine Beneath the Black Tide_.]),
    ("The Foreign Occult Bureau", [From _The Ark Beneath the Sand_; also in _The Glass Men of Bleak Arcade_.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [Black Reef is a fortified island estate two hours past the harbour mouth. Each spring its owner hosts a fighting tournament and invites boxers, gamblers, officers, heiresses, and journalists. The matches are real enough. The real business happens in side rooms, launch sheds, and locked galleries: blackmail, contraband, recruitment, and the sorting of who can be bought, broken, or quietly removed.],
  tone: (
    [Sea salt on polished stone, silk jackets over bruised ribs, gramophone music down humid corridors, and applause that feels like surveillance.],
    [Elegant hospitality up front; coercion and criminal logistics behind every curtain.],
  ),
  events: (
    ("The Opening Exhibition", [Lanterns around the ring, bookmakers in white suits, champagne. In the first bout one of the host's own men is told, loudly, to lose. He refuses. He is carried out, and the crowd is told he slipped.]),
    ("The Boathouse Corpse", [A guest's body hidden among fuel drums and skiffs, found an hour before the tide would have taken it. His knuckles are unmarked, his evening shoes are on the wrong feet, and his invitation card is gone.]),
    ("The Midnight Search", [Shutters closed, lamps lowered, guards turning the guest wing inside out room by room while guests wait in the corridor in their nightclothes. The host apologises charmingly. Nobody says what is missing.]),
    ("The Wireless Goes Silent", [At ten past two the island stops transmitting. The operator is found locked in from outside, unharmed, his code book burned in the stove and his hands black with ink.]),
    ("The Typhoon Night", [A storm closes the island; no launch can cross. Lightning strikes the arena flagpole three times in an hour. In the morning one of the fighters walks differently, speaks differently, and wins every bout.]),
  ),
  powers: (
    ("The Black Reef Syndicate", [A criminal combine of shipping clerks, bankers, and hired muscle behind honest-looking fronts. It wants narcotics, weapons, relics, and people moving through its hands, and everyone owing it. It never acts without a contract, and it honours every contract it signs.]),
    ("The Storm Court", [An exiled court of wind and thunder: princes, magistrates, and servants who lost their bodies centuries ago and now travel inside storms. It wants living bodies to wear again, and a throne on dry land. It cannot cross a threshold unless someone inside invites it.]),
    ("The Foreign Occult Bureau", [A foreign state office of scholars, soldiers, and clerks with diplomatic papers, cataloguing every miracle and relic it can reach. It wants impossible things in its vaults, turned into state power. It cannot act openly on foreign soil: every move must be deniable.]),
  ),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Island Host", [Lucien Vane: immaculate dinner jacket, lacquered hair, courteous hands, and the smiling stillness of a man who has had people beaten for less than boredom. He remembers every guest's name and every guest's debts. He wants the tournament to run on time. He will not say how he made his money, and he has never been photographed.]),
    ("The Veteran Boxer", [Joe "Saint" Malloy: broken nose, formal manners, cheap cufflinks polished to a shine, shoulders half raised even at rest. Thirty-eight, with one good year left. He wants the prize purse, enough to buy a garage in Newark. He will not say who paid his passage to the island, or what they asked in return.]),
    ("The House Musician", [Celeste Arden: satin gown, cigarette holder, a voice soft enough to hide how much she notices. She sings in the orchid courtyard every night and sees every entrance. She wants passage off the island for two. She will not say who the second passage is for.]),
    ("The Harbor Pilot", [Manny Ortega: sun-browned, cap low, rope-burned palms, the wary face of a man who knows exactly how many armed launches serve the island. He brings the guests over and takes cargo back. He wants out of his contract alive. He will not say what the cargo is, but he will say what it weighs.]),
    ("The Woman in White Gloves", [Ingrid Sorensen: tailored linen, careful lipstick, a walk more like drill than elegance. She seems to be the host's secretary until doors need closing, and gives the guards orders in a language the guests do not speak. She wants the missing document found. She will not say who she reports to.]),
  ),
  places: (
    ("The Cliffside Arena", [A ring under white canvas at the cliff edge: sea glare, ropes stiff with salt, spectators close enough to smell blood. Bookmakers work the stands in white suits. Across the ring, a shuttered private box lets someone watch every fight without being seen.]),
    ("The Orchid Courtyard", [Lantern light on wet stone, clipped orchids, hidden speakers for the music, and servants moving silently through the perfumed dark. This is where the guests drink and the deals are made. The fountain is deep, and the koi in it are fed something other than bread.]),
    ("The Guest Wing", [Ceiling fans, travel trunks, locked writing desks, and windows built for the view, not the exit. Plush, temporary, and watched. The walls are thinner than they look. Each room has a bell to call a servant, and every bell wire runs to the same small room.]),
    ("The Wireless Room", [Coils, valves, green pilot lamps, and code books: the island's radio telegraph, in a stone tower above the house. The operator never leaves; he eats at his desk and sleeps on a cot. Every message off the island goes through him. Pages are missing from his log, torn out neatly.]),
    ("The Boathouse", [Fuel tins, damp planks, fishing nets, and launches bumping softly in black water. The only way on or off the island, locked at night. The smell of oil does not quite hide something else. A door at the back opens on a stair cut into the cliff, going down.]),
  ),
  objects: (
    ("The Enamel Invitation", [A heavy cream card edged in black enamel, embossed with a reef crest, scented with tobacco and sea salt. Each one is numbered by hand. This one's 17 has been changed to 11 with a careful pen. A card like it is the only way past the boathouse guard.]),
    ("The Dragon Cane", [A malacca rattan cane with a silver-capped tip and a carved dragon-head grip, worn smooth where the thumb rests. It is heavier at the tip than it should be. A jeweller's mark inside the collar points to a Shanghai shop that burned down in 1921.]),
    ("The Ledger of Silk Accounts", [A narrow ledger bound in red silk: names in cipher, sums in plain figures, and whole columns ruled in a second, more secret hand. Several names are struck through in black. Three guests on the island this weekend are in it, and one of them knows it.]),
    ("The Weighted Gloves", [Soft leather hand wraps stitched over hidden pouches of lead shot, supple enough to pass inspection until they land. The stitching is new; the leather is old and stained dark. Sewn inside one cuff is a tag from the island's own laundry.]),
    ("The Silver Signal Bell", [A palm-sized silver bell with a blackwood handle and a tone so fine and sharp it feels private even in a crowded room. Every servant stops when they hear it. The clapper has been replaced with a gold one, and the hallmark filed off.]),
  ),
)
