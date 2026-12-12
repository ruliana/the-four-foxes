// Gazetteer — The Four Foxes, 1926
// The Storm Season: the places of the arc's five cases, spring 1926.
//
// Layout lives in _gazetteer.typ.

#import "_gazetteer.typ": gazetteer

#gazetteer(
  accent:      rgb("4d6b62"),
  dark-accent: rgb("304841"),
  arc: ("The Storm", "Season"),
  season: "Spring 1926",
  cover-line: ["Pack light. Bring a passport."],
  cover-text: [
    Where the five cases of _The Storm Season_ happen, as those places were in the spring of 1926: a rainy Chinatown, a desert city, a boom town in Japan, a pearling port, and a private island on a pirate coast.

    #v(0.45em)

    For the game master. Nothing here is a clue; it is the world the clues sit in.
  ],
  verses: (
    [_Spring, 1926._],
    [_Rain on Pell Street, dust in the desert,_\
      _electric signs in Osaka,_\
      _fog over the pearl beds,_\
      _a typhoon on a private island._],
    [_Five cases, half a world apart._],
  ),
  world: (
    [*Empires still rule most of the map.* Britain and France hold colonies and mandates from Africa to the Pacific. The League of Nations meets in Geneva.],
    [*Russia is now the Soviet Union.* Over a million Russians fled its revolution and civil war, and live abroad as refugees with no country.],
    [*China has no real government.* Warlords hold its provinces; the Nationalists in Canton are preparing to march north.],
    [*Travel is by sea and rail.* An Atlantic crossing takes about a week; Europe to Shanghai, five or six weeks by steamer through Suez. Aeroplanes fly short hops in Europe and carry mail; nobody flies an ocean.],
    [*News goes by cable and wireless telegraph.* Telephones work inside a country, not across an ocean: that service starts in 1927.],
    [*Passports and visas*, new since the Great War, are checked at every border.],
    [*Money.* Britain went back on gold in 1925, at 4.86 American dollars to the pound. Each place inside names its own coin.],
  ),
  places: (
    (
      name: "New York's Chinatown",
      case: "Thunder Over Pell Street",
      line: [Three crooked streets, Mott, Pell, and Doyers, below the Bowery in Manhattan.],
      facts: (
        ("In 1926", [A few thousand people, nearly all men: United States law has kept out most Chinese immigrants since 1882, and wives rarely got in. Tourists come by sightseeing bus for chop suey and fake opium dens staged for them.]),
        ("Who runs it", [The city police, on paper. In the street, the Chinese Consolidated Benevolent Association settles disputes, and two tongs, sworn brotherhoods, run the gambling: the On Leong on Mott Street, the Hip Sing on Pell. Their last war ran through 1924 and 1925.]),
        ("Money", [The US dollar, 100 cents.]),
        ("Law", [Prohibition: alcohol has been illegal across the United States since 1920. Gambling and opium are illegal too, and everywhere.]),
        ("Getting there", [Liners dock at the Hudson River piers. The Third Avenue elevated railway stops at Chatham Square, a block away.]),
        ("Words", [_Tong_, a sworn brotherhood. _Lobbygow_, a hanger-on who guides tourists. _The Bloody Angle_, the sharp bend in Doyers Street.]),
      ),
    ),
    (
      name: "The Desert City",
      case: "The Ark Beneath the Sand",
      line: [The case never names it. It fits Cairo, or Jerusalem under British rule.],
      facts: (
        ("In 1926", [Since a British team opened a pharaoh's tomb in the Valley of the Kings in 1922, every museum and government wants a find of its own. Foreigners lead the digs under licence; local workmen do the digging, for little pay.]),
        ("Who runs it", [Egypt has been a kingdom since 1922, under King Fuad, but British troops still guard Cairo and the Suez Canal. Palestine and Transjordan are British mandates, run for the League of Nations.]),
        ("Money", [The Egyptian pound, 100 piastres. It is legal money in Palestine too.]),
        ("Law", [Egypt's Antiquities Service, under a French director, licenses every dig and keeps the best finds. Smuggling antiquities abroad is a crime, and common.]),
        ("Getting there", [Liner to Alexandria or Port Said, then the train to Cairo. Jerusalem is a night's train from Cairo, across Sinai.]),
        ("Words", [_Dragoman_, a guide and interpreter. _Baksheesh_, a tip or a bribe. _Effendi_, a gentleman. _Fellahin_, farm labourers.]),
      ),
    ),
    (
      name: "Osaka",
      case: "The Glass Men of Bleak Arcade",
      line: [Japan's largest city, and its busiest port and factory town.],
      facts: (
        ("In 1926", [The "Manchester of the East": cotton mills and smokestacks, and two million people since the city took in its suburbs in 1925. New boulevards, department stores, dance halls, and cafés; young women and men in Western clothes call themselves modern.]),
        ("Who runs it", [Japan's cabinet and parliament, under the emperor. Emperor Taishō is ill, and the crown prince rules as regent. All men over twenty-five got the vote in 1925; the same year, the Peace Preservation Law let police arrest anyone plotting against the state or private property.]),
        ("Money", [The yen, 100 sen.]),
        ("Law", [City police, and the Special Higher Police, the "thought police", who watch unions and radicals. Most foreigners live in Kobe, half an hour away by train.]),
        ("Getting there", [Liners call at Kobe. The express from Tokyo takes about eleven hours.]),
        ("Words", [_Sen_, a hundredth of a yen. _Jokyū_, a café waitress paid to sit and talk with customers. _Moga_, a "modern girl".]),
      ),
    ),
    (
      name: "The Northern Sea Lanes",
      case: "The Engine Beneath the Black Tide",
      line: [The case never names the harbour. With its pearl luggers, it fits the Torres Strait, at the northern tip of Australia.],
      facts: (
        ("In 1926", [Thursday Island is a pearling port. Fleets of luggers, small wooden sailing boats, work the shell beds while divers walk the sea floor in copper helmets. The shell, cut for buttons, pays more than the pearls. Steamers pass on the run between Australia and Asia.]),
        ("Who runs it", [Australia, a self-governing dominion of the British Empire since 1901; the strait belongs to Queensland. The Royal Australian Navy guards the coast.]),
        ("Money", [The Australian pound: 20 shillings, each of 12 pence.]),
        ("Law", [The White Australia policy keeps out most Asian immigrants, but pearling masters may bring Japanese, Malay, and Filipino divers in on contract. Torres Strait Islanders work the boats under tight government control.]),
        ("Getting there", [A week or more by coastal steamer from Brisbane, or on the mail steamers between Sydney and Singapore or Japan.]),
        ("Words", [_Lugger_, a pearling boat. _Tender_, the man who minds a diver's air hose and lifeline. _The bends_, the paralysis that kills divers who come up too fast.]),
      ),
    ),
    (
      name: "The Island of Black Reef",
      case: "The Tournament at Black Reef",
      line: [The case never names the harbour. Its typhoons and its Shanghai trail fit the South China Sea, off Hong Kong.],
      facts: (
        ("In 1926", [Hong Kong is a British colony on a coast at war with itself. Since June 1925 a strike and boycott called from Canton has emptied its docks and shops. Pirates board coastal steamers disguised as passengers.]),
        ("Who runs it", [A British governor in Hong Kong. Portugal holds Macau, a few hours away by steamer, where gambling is legal.]),
        ("Money", [The Hong Kong dollar, a silver coin of 100 cents. Chinese and Mexican silver dollars pass all along the coast.]),
        ("Law", [Hong Kong police and the Royal Navy; armed guards ride the steamers against pirates. Opium is sold by a government monopoly.]),
        ("Getting there", [About five weeks from Europe by liner through Suez; three days by steamer from Shanghai.]),
        ("Words", [_Sampan_, a small harbour boat. _Taipan_, the head of a trading house. _Comprador_, a Chinese agent for a foreign firm.]),
      ),
    ),
  ),
  between: (
    [New York to Alexandria: about two weeks by liner.],
    [Port Said to Kobe: about four weeks, by Colombo and Singapore.],
    [Kobe to Hong Kong: four or five days.],
    [Hong Kong to Thursday Island: about two weeks, by Manila or Singapore.],
  ),
)
