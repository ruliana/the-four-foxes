// Guia de lugares — The Four Foxes, 1926 · português do Brasil
// O Longo Inverno: os lugares dos cinco casos do arco, inverno de 1926.
// Tradução de cases/gazetteer-the-long-winter.typ: mudou lá, mude aqui.
//
// O layout fica em cases/_gazetteer.typ.

#import "../../cases/_gazetteer.typ": gazetteer

#gazetteer(
  lang: "pt",

  accent:      rgb("4b5a88"),
  dark-accent: rgb("323f66"),
  arc: ("O Longo", "Inverno"),
  season: "inverno de 1926",
  cover-line: ["Agasalhe-se bem. Leve passaporte."],
  cover-text: [
    Onde acontecem os cinco casos de _O Longo Inverno_, como eram esses lugares no inverno de 1926: uma cidade de fronteira cheia de contrabandistas, um subúrbio à beira-mar vendido no mapa, uma cidade russa na China, os pinhais do leste da Finlândia e uma velha capital imperial acertando os relógios.

    #v(0.45em)

    Para o mestre. Nada aqui é pista; é o mundo onde as pistas estão.
  ],
  verses: (
    [_Inverno de 1926._],
    [_Gelo no Niagara e no Sungari,_\
      _neve nos pinhais da Carélia,_\
      _um vendaval vindo do Atlântico,_\
      _relógios novos batendo em Istambul._],
    [_Cinco casos, a meio mundo um do outro._],
  ),
  world: (
    [*Impérios ainda mandam na maior parte do mapa.* Grã-Bretanha e França têm colônias e mandatos da África ao Pacífico. A Liga das Nações se reúne em Genebra.],
    [*A Rússia agora é a União Soviética.* Mais de um milhão de russos fugiram da revolução e da guerra civil. Vivem no exterior como refugiados sem país, em Harbin, Istambul, Paris e em todo lugar no meio.],
    [*Alguns países proíbem o álcool.* Os Estados Unidos desde 1920, a Finlândia desde 1919. Contrabandistas e destiladores clandestinos vão bem.],
    [*Viaja-se por mar e trilho.* Cruzar o Atlântico leva cerca de uma semana. No norte, rios e lagos congelam firme, e trenós e caminhões andam sobre o gelo. Ninguém cruza um oceano voando.],
    [*As notícias vão por cabo e telégrafo sem fio.* Telefones funcionam dentro de um país, não através do oceano: isso começa em 1927.],
    [*Passaportes e vistos*, novidade desde a Grande Guerra, são conferidos em toda fronteira. Refugiados russos levam no lugar o "passaporte Nansen", da Liga das Nações.],
    [*Dinheiro.* A Grã-Bretanha voltou ao padrão-ouro em 1925, a 4,86 dólares americanos por libra. Cada lugar aqui dentro diz qual é sua moeda.],
  ),
  places: (
    (
      name: "Buffalo",
      case: "O Atalho pelo Bairro do Canal",
      line: [Um porto de grãos na ponta leste do lago Erie, onde o rio Niagara corre para o Canadá.],
      facts: (
        ("Em 1926", [Meio milhão de habitantes, siderúrgicas, moinhos e silos de grãos mais altos que igrejas. O canal Erie termina aqui, e seu Bairro do Canal, junto às docas, é conhecido há um século por bares, bordéis e brigas de faca.]),
        ("Quem manda", [A cidade e o estado de Nova York. No rio, a alfândega dos Estados Unidos e a Patrulha de Fronteira, criada em 1924.]),
        ("Dinheiro", [O dólar americano, de 100 centavos. O dólar canadense vale quase o mesmo e é aceito nas lojas.]),
        ("Lei", [Lei seca em todos os Estados Unidos. Do outro lado do rio, Ontário também proíbe a venda de bebida, mas suas destilarias podem fazer uísque para exportação. Os contrabandistas cuidam do resto.]),
        ("Como chegar", [Uma noite de trem desde a cidade de Nova York, pela ferrovia New York Central. Para o Canadá, uma balsa até Fort Erie; a ponte ainda está em construção.]),
        ("Palavras", [_Bootlegger_, vendedor de bebida ilegal. _Speakeasy_, bar clandestino. _Rum-runner_, quem contrabandeia bebida.]),
      ),
    ),
    (
      name: "Costa Sul de Long Island",
      case: "A Casa que o Vento Não Derrubou",
      line: [Areia, brejo salgado e subúrbios novos, uma hora a leste da cidade de Nova York.],
      facts: (
        ("Em 1926", [Uma febre de terrenos. Incorporadores cortam plantações de batata e brejos em lotes e os vendem no mapa, com banda de música e almoço grátis; muitos lotes nunca verão uma casa. Os ricos têm mansões na costa norte; a costa sul tem pescadores, caçadores de pato e gente que trabalha na cidade.]),
        ("Quem manda", [Municípios e os condados de Nassau e Suffolk. A cidade de Nova York acaba no Brooklyn e no Queens.]),
        ("Dinheiro", [O dólar americano, de 100 centavos.]),
        ("Lei", [Lei seca. Em alto-mar, fora das águas americanas, a "Rum Row", uma fila de navios ancorados, vende bebida a lanchas rápidas toda noite.]),
        ("Como chegar", [A ferrovia Long Island Rail Road, da Pennsylvania Station, cerca de uma hora.]),
        ("Palavras", [_Plat map_, planta de um loteamento à venda. _Binder_, pequeno sinal que reserva um lote. _Rum Row_, a "Fila do Rum".]),
      ),
    ),
    (
      name: "Harbin, Manchúria",
      case: "A Adormecida na Caminha",
      line: [Uma cidade russa em solo chinês, construída para uma ferrovia, no rio Sungari congelado.],
      facts: (
        ("Em 1926", [A Rússia a fundou em 1898 para a Ferrovia Oriental Chinesa, que cruza a Manchúria até Vladivostok. Desde a revolução, encheu-se de refugiados russos, príncipes e oficiais que hoje servem mesas, ao lado de comerciantes chineses, judeus, poloneses e japoneses. Cúpulas em forma de cebola, cafés, uma ópera e trinta graus negativos em janeiro.]),
        ("Quem manda", [O senhor da guerra Zhang Zuolin governa a Manchúria a partir de Mukden. China e União Soviética administram juntas a ferrovia desde 1924, então ferroviários soviéticos e refugiados dividem as ruas e se odeiam. O Japão observa do sul.]),
        ("Dinheiro", [Dólares de prata chineses e uma confusão de cédulas locais. Os velhos rublos do czar não valem nada.]),
        ("Lei", [Polícia e tribunais chineses substituíram os russos no começo dos anos 1920. Um refugiado sem país não tem cônsul a quem recorrer.]),
        ("Como chegar", [Cerca de duas semanas desde a Europa pela Transiberiana; ou por mar até Dairen, e depois trem para o norte.]),
        ("Palavras", [_Datcha_, casa de campo. _Pristan_, o bairro comercial à beira do rio. _Fujiadian_, o bairro chinês. _Kitaiskaya_, a rua principal.]),
      ),
    ),
    (
      name: "Carélia do Norte, Finlândia",
      case: "A Casa de Açúcar no Pinhal",
      line: [Pinhais, lagos e brejos na fronteira leste da Finlândia com a União Soviética.],
      facts: (
        ("Em 1926", [A Finlândia é independente desde 1917, e a guerra civil de 1918, Vermelhos contra Brancos, é uma lembrança em carne viva. No leste, arrendatários, lenhadores e queimadores de alcatrão vivem longe uns dos outros em cristas de areia entre os lagos; a cidade é Joensuu. A neve fica funda de novembro a abril.]),
        ("Quem manda", [Uma república jovem, com um presidente em Helsinque. A Guarda Branca, milícia voluntária armada do lado que venceu a guerra civil, é forte no campo.]),
        ("Dinheiro", [O marco finlandês, de 100 pennis.]),
        ("Lei", [Lei seca desde 1919. A bebida vem por mar, da Estônia, ou de alambiques na mata, muitas vezes feita de açúcar. Até uma lei de 1922, as paróquias leiloavam crianças pobres a quem as sustentasse por menos.]),
        ("Como chegar", [Cerca de um dia de trem desde Helsinque, por Viipuri; depois, trenó ou caminhão.]),
        ("Palavras", [_Torppari_, arrendatário; desde 1918 pode comprar sua terra. _Pontikka_, bebida clandestina. _Viipuri_, o porto do leste que os russos chamam de Vyborg.]),
      ),
    ),
    (
      name: "Istambul",
      case: "O Sapatinho Deixado à Meia-Noite",
      line: [A velha capital imperial no Bósforo, hoje a maior cidade de uma república de dois anos.],
      facts: (
        ("Em 1926", [Os sultões se foram e a capital mudou para Ancara, mas Istambul ainda é a cidade mais rica e misturada do país: turcos, gregos, armênios, judeus, velhas famílias europeias e refugiados russos. As reformas vêm por lei: o fez foi proibido em 1925; em 1º de janeiro de 1926, os relógios e o calendário europeus substituem os antigos; um novo código civil vem ainda este ano.]),
        ("Quem manda", [A República da Turquia, proclamada em 1923, com o presidente Mustafa Kemal e um partido único. Tropas aliadas ocuparam a cidade até 1923.]),
        ("Dinheiro", [A lira turca, de 100 kuruş.]),
        ("Lei", [Polícia e tribunais turcos. Desde o Tratado de Lausanne, em 1923, os estrangeiros não têm mais tribunais próprios.]),
        ("Como chegar", [Cerca de três dias desde Paris no Expresso do Oriente; ou de vapor desde Marselha, Trieste ou os portos do mar Negro.]),
        ("Palavras", [_Pera_, o bairro europeu. _Stamboul_, a cidade velha, do outro lado do Chifre de Ouro. _Hamal_, carregador. _Kuruş_, um centésimo de lira.]),
      ),
    ),
  ),
  between: (
    [Nova York a Buffalo: uma noite de trem.],
    [Nova York à Europa: cerca de uma semana de navio.],
    [Paris a Istambul: cerca de três dias de trem.],
    [Paris a Harbin: cerca de duas semanas de trem, por Moscou.],
    [Helsinque a Harbin: cerca de duas semanas, por Leningrado e Moscou.],
  ),
)
