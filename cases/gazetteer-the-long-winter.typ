// Gazetteer — The Four Foxes, 1926
// The Long Winter: the places of the arc's five cases, winter 1926.
//
// Layout lives in _gazetteer.typ.

#import "_gazetteer.typ": gazetteer

#gazetteer(
  accent:      rgb("4b5a88"),
  dark-accent: rgb("323f66"),
  arc: ("The Long", "Winter"),
  season: "Winter 1926",
  cover-line: ["Wrap up warm. Bring a passport."],
  cover-text: [
    Where the five cases of _The Long Winter_ happen, as those places were in the winter of 1926: a border city of smugglers, a seaside suburb sold off a map, a Russian city in China, the pine forests of eastern Finland, and an old imperial capital resetting its clocks.

    #v(0.45em)

    For the game master. Nothing here is a clue; it is the world the clues sit in.
  ],
  verses: (
    [_Winter, 1926._],
    [_Ice on the Niagara and the Sungari,_\
      _snow in the Karelian pines,_\
      _a gale off the Atlantic,_\
      _new clocks striking in Istanbul._],
    [_Five cases, half a world apart._],
  ),
  world: (
    [*Empires still rule most of the map.* Britain and France hold colonies and mandates from Africa to the Pacific. The League of Nations meets in Geneva.],
    [*Russia is now the Soviet Union.* Over a million Russians fled its revolution and civil war. They live abroad as refugees with no country, in Harbin, Istanbul, Paris, and everywhere between.],
    [*Some countries ban alcohol.* The United States since 1920, Finland since 1919. Smugglers, bootleggers, and moonshiners do well.],
    [*Travel is by sea and rail.* An Atlantic crossing takes about a week. Rivers and lakes freeze hard in the north, and sleds and lorries drive across the ice. Nobody flies an ocean.],
    [*News goes by cable and wireless telegraph.* Telephones work inside a country, not across an ocean: that service starts in 1927.],
    [*Passports and visas*, new since the Great War, are checked at every border. Russian refugees carry League of Nations "Nansen passports" instead.],
    [*Money.* Britain went back on gold in 1925, at 4.86 American dollars to the pound. Each place inside names its own coin.],
  ),
  places: (
    (
      name: "Buffalo",
      case: "The Shortcut Through the Canal District",
      line: [A grain port at the eastern end of Lake Erie, where the Niagara River runs out to Canada.],
      facts: (
        ("In 1926", [Half a million people, steel mills, flour mills, and grain elevators taller than churches. The Erie Canal ends here, and its Canal District by the docks has been known for saloons, brothels, and knife fights for a century.]),
        ("Who runs it", [The city and the State of New York. At the river, United States Customs and the Border Patrol, founded in 1924.]),
        ("Money", [The US dollar, 100 cents. The Canadian dollar is worth about the same and passes in shops.]),
        ("Law", [Prohibition across the United States. Across the river, Ontario has its own ban on selling drink, but its distillers may legally make whisky for export. The smugglers do the rest.]),
        ("Getting there", [Overnight from New York City on the New York Central railroad. To Canada, a ferry to Fort Erie; the road bridge is still being built.]),
        ("Words", [_Bootlegger_, a seller of illegal drink. _Speakeasy_, an illegal bar. _Rum-runner_, a smuggler of drink.]),
      ),
    ),
    (
      name: "Long Island's South Shore",
      case: "The House That Would Not Blow Down",
      line: [Sand, salt marsh, and new suburbs, an hour east of New York City.],
      facts: (
        ("In 1926", [A land boom. Promoters cut potato fields and marsh into lots and sell them off maps, with brass bands and free lunches; many lots will never see a house. The rich keep mansions on the north shore; the south shore has fishermen, duck hunters, and commuters.]),
        ("Who runs it", [Towns and the counties of Nassau and Suffolk. New York City stops at Brooklyn and Queens.]),
        ("Money", [The US dollar, 100 cents.]),
        ("Law", [Prohibition. Out at sea, beyond American waters, "Rum Row", a line of anchored ships, sells liquor to fast boats every night.]),
        ("Getting there", [The Long Island Rail Road from Pennsylvania Station, about an hour.]),
        ("Words", [_Plat map_, a surveyor's map of lots for sale. _Binder_, a small deposit that holds a lot. _Rum Row_.]),
      ),
    ),
    (
      name: "Harbin, Manchuria",
      case: "The Sleeper in the Little Bed",
      line: [A Russian city on Chinese soil, built for a railway, on the frozen Sungari river.],
      facts: (
        ("In 1926", [Russia founded it in 1898 for the Chinese Eastern Railway, which crosses Manchuria to Vladivostok. Since the revolution it has filled with Russian refugees, princes and officers now waiting tables, beside Chinese merchants, Jews, Poles, and Japanese. Onion domes, cafés, an opera, and thirty below in January.]),
        ("Who runs it", [The warlord Zhang Zuolin rules Manchuria from Mukden. China and the Soviet Union have run the railway jointly since 1924, so Soviet railwaymen and refugees share the streets and hate each other. Japan watches from the south.]),
        ("Money", [Chinese silver dollars and a muddle of local banknotes. Old tsarist roubles are worth nothing.]),
        ("Law", [Chinese police and courts took over from the Russian ones in the early 1920s. A refugee with no country has no consul to call.]),
        ("Getting there", [About two weeks from Europe by the Trans-Siberian railway; or by sea to Dairen, then the railway north.]),
        ("Words", [_Dacha_, a country house. _Pristan_, the riverside business quarter. _Fujiadian_, the Chinese quarter. _Kitaiskaya_, the main street.]),
      ),
    ),
    (
      name: "North Karelia, Finland",
      case: "The Sugar House in the Pines",
      line: [Pine forest, lakes, and bog on Finland's eastern border with the Soviet Union.],
      facts: (
        ("In 1926", [Finland has been independent since 1917, and its civil war of 1918, Reds against Whites, is a raw memory. In the east, crofters, loggers, and tar burners live far apart on sandy ridges between the lakes; the town is Joensuu. Snow lies deep from November to April.]),
        ("Who runs it", [A young republic, with a president in Helsinki. The White Guard, an armed volunteer militia of the side that won the civil war, is strong in the countryside.]),
        ("Money", [The Finnish mark, 100 pennies.]),
        ("Law", [Prohibition since 1919. Spirits come in by sea from Estonia, or are distilled in forest stills, often from sugar. Until a 1922 law, parishes auctioned pauper children to whoever would keep them cheapest.]),
        ("Getting there", [About a day by train from Helsinki, by way of Viipuri; then sledge or lorry.]),
        ("Words", [_Crofter_, a tenant farmer; since 1918 crofters may buy their land. _Pontikka_, moonshine. _Viipuri_, the eastern port Russians call Vyborg.]),
      ),
    ),
    (
      name: "Istanbul",
      case: "The Slipper Left at Midnight",
      line: [The old imperial capital on the Bosporus, now the largest city of a two-year-old republic.],
      facts: (
        ("In 1926", [The sultans are gone and the capital has moved to Ankara, but Istanbul is still the richest and most mixed city in the country: Turks, Greeks, Armenians, Jews, old European families, and Russian refugees. The reforms come by law: the fez was banned in 1925; on 1 January 1926 European clocks and the European calendar replace the old ones; a new civil code follows this year.]),
        ("Who runs it", [The Republic of Turkey, proclaimed in 1923, under President Mustafa Kemal and a single party. Allied troops occupied the city until 1923.]),
        ("Money", [The Turkish lira, 100 kuruş.]),
        ("Law", [Turkish police and courts. Since the Treaty of Lausanne in 1923, foreigners no longer have courts of their own.]),
        ("Getting there", [About three days from Paris on the Orient Express; or by steamer from Marseille, Trieste, or the Black Sea ports.]),
        ("Words", [_Pera_, the European quarter. _Stamboul_, the old city across the Golden Horn. _Hamal_, a porter. _Kuruş_, a hundredth of a lira.]),
      ),
    ),
  ),
  between: (
    [New York to Buffalo: overnight by train.],
    [New York to Europe: about a week by liner.],
    [Paris to Istanbul: about three days by train.],
    [Paris to Harbin: about two weeks by train, by way of Moscow.],
    [Helsinki to Harbin: about two weeks, by way of Leningrad and Moscow.],
  ),
)
