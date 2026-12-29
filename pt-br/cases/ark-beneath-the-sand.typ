// Folheto de caso: A Arca sob a Areia
// The Four Foxes, 1926 · português do Brasil
// Tradução de cases/ark-beneath-the-sand.typ: mudou lá, mude aqui.

#import "../../_case-template.typ": case-leaflet
#import "_powers.typ": *

#show: case-leaflet.with(
  lang: "pt",

  accent:      rgb("7a6040"),
  dark-accent: rgb("55402a"),
  dim:         rgb("6a6157"),
  footer-dim:  rgb("70675d"),
  text-col:    rgb("241d19"),

  // ── Capa ─────────────────────────────────────────────────────────────────
  title:       ("A Arca", "sob a Areia"),
  tagline:     ["Poeira, escrituras, combustível de avião e uma caixa que não há duas pessoas que descrevam do mesmo jeito."],
  summary:     [Um medalhão de bronze é roubado de um museu de Nova York, e o professor que o catalogou desaparece dois dias depois. Dizem que os dois levam a uma câmara sob o deserto e a uma arca das escrituras lá dentro. Agentes estrangeiros com papéis diplomáticos já andam fazendo as mesmas perguntas, armados.],
  use-when:    [Use para aventura pulp que viaja: de um museu a uma cidade do deserto, com perseguições nos telhados, escavadores rivais e uma relíquia que faz gente sensata cochichar.],

  // ── Aba: outras sementes ─────────────────────────────────────────────────
  seeds-intro: [Três fichas começam um caso. Escolha outras três, e a mesma relíquia dá outro mistério.],
  seeds: (
    ("Semente da Expedição", [A Arqueóloga + A Cidade do Deserto + A Arca Selada. Escavações rivais, agentes estrangeiros e uma corrida até uma câmara enterrada, com os Fox longe de casa e sem ninguém a quem pedir ajuda.]),
    ("Semente da Noite", [A Dona do Café + O Roubo no Museu + O Medalhão de Bronze. Uma noite febril: colecionadores, ladrões e uma relíquia trocando de mãos até o amanhecer. O deserto fica só no boato, e o perigo são as pessoas que acreditam nele.]),
    ("Semente da Biblioteca", [A Sala da Universidade + Os Fragmentos do Mapa do Deserto + A Ponteira de Cristal. Um caso lento de traduções forjadas e páginas perdidas, em que a revelação chega numa biblioteca muito antes de alguém pisar na areia.]),
  ),
  crossovers: (
    ("O Bureau Estrangeiro do Oculto", [Nasce aqui; também em _Os Homens de Vidro da Galeria Bleak_ e _O Torneio do Recife Negro_.]),
    ("O Consórcio do Recife Negro", [De _O Torneio do Recife Negro_; também em _Trovão sobre a Pell Street_.]),
    ("O Mercado Mnemônico", [De _Os Homens de Vidro da Galeria Bleak_; também em _A Máquina sob a Maré Negra_.]),
  ),

  // ── Premissa ─────────────────────────────────────────────────────────────
  premise: [Conta-se que há três mil anos uma arca de cedro e ouro foi enterrada no deserto para que nenhum exército voltasse a carregá-la. Na primavera de 1926, as peças aparecem todas de uma vez: um medalhão roubado, os cadernos sumidos de um professor, fragmentos de mapa vendidos numa mesa de café e uma equipe estrangeira de topógrafos cavando onde não há ruína marcada. Todos em volta falam como se tesouro e juízo fossem a mesma coisa.],
  tone: (
    [Ar tremendo de calor, ferragens de latão, ar parado de tumba e motores de avião que soam frágeis demais para voar.],
    [Aventura na frente; logo atrás, a sensação de ter entrado sem convite.],
  ),
  events: (
    ("O Roubo no Museu", [Durante uma palestra à noite, as luzes falham por noventa segundos. Quando voltam, um medalhão de bronze sumiu da vitrine, e no lugar há uma cópia grosseira, ainda quente da fundição.]),
    ("A Sala do Professor Revirada", [Uma sala da universidade revirada durante a noite: gavetas no chão, caixotes arrombados, uma lâmpada ainda acesa. O casaco do professor está no gancho. Uma página do diário dele foi cortada com navalha.]),
    ("O Tiroteio no Café", [Tiros num café de pátio na cidade do deserto. Mesas viradas, um garçom ferido, um pedaço de mapa antigo espetado com uma faca embaixo de uma xícara. A dona trancou a porta e está recarregando a arma.]),
    ("A Escavação no Deserto", [Topógrafos estrangeiros abrem uma câmara pintada ao entardecer, sob a própria bandeira. Os trabalhadores locais largam as ferramentas e vão embora sem receber. Debaixo da areia, algo começou a zumbir.]),
    ("O Embarque no Aeródromo", [Um caixote lacrado, dois caminhões armados e um avião de carga já com os motores ligados. Papéis carimbados por três governos. Parte à primeira luz, antes que alguém possa perguntar o que há dentro.]),
  ),
  powers: (foreign-occult-bureau, black-reef-syndicate, mnemonic-market),

  // ── Pessoas · Lugares · Objetos ──────────────────────────────────────────
  people: (
    ("A Arqueóloga", [Dra. Ruth Calloway, quarenta anos, queimada de sol e nunca totalmente limpa, roupa cáqui de campo sob a beca da universidade. Dá palestras lindas e briga sujo. Quer que a câmara seja achada antes que alguém de uniforme a ache. Se perguntam da última expedição, da qual voltou sozinha, ela conta uma piada muito boa.]),
    ("A Dona do Café", [Nadia Haddad tem o café mais fresco da cidade do deserto e a mesa de cartas mais quente. Cabelo escuro, mãos firmes, um revólver embaixo do caixa. Já enterrou um marido e um sócio e não tem pressa de somar um terceiro. Parece trabalhar só para quitar suas dívidas. Há uma gaveta trancada atrás do balcão, e sempre que a conversa chega nela a próxima bebida é por conta da casa.]),
    ("O Antiquário Rival", [Émile Brossard, linho creme, botas lustradas, modos perfeitos em cinco línguas. Elogia o trabalho do rival logo antes de roubá-lo. Está atrás do achado, do crédito e das fotografias, nessa ordem. Nunca pagou uma expedição do próprio bolso, e todos os seus livros são dedicados a "um amigo".]),
    ("O Escavador do Deserto", [Yusuf Rahman, largo, curtido, de olhar caloroso, chefe de quarenta trabalhadores e amigo de nenhum dos estrangeiros. Lê pedra, areia e gente mais rápido que qualquer um no acampamento. Quer seus homens pagos e vivos. O avô contava uma história sobre o lugar onde estão cavando, e por causa dela ele já mudou as barracas dos homens duas vezes.]),
    ("O Oficial Estrangeiro", [Major von Haldern, uniforme impecável, luvas no calor, uma voz calma demais para as coisas que ordena. Trata todo lugar sagrado como propriedade confiscada e toda pergunta como insolência. Só fala da arca, encaixotada e no ar à primeira luz. Assina ele mesmo cada ordem e deixa em branco a linha do superior.]),
  ),
  places: (
    ("A Sala da Universidade", [No fim de um corredor escuro do quarto andar: pó de livro, chuva na janela, estátuas lascadas, caixotes que ninguém abre há anos. A porta está entreaberta e o aquecedor estala. Alguém revistou a mesa a fundo, e não notou o fundo falso da última gaveta.]),
    ("O Café do Pátio", [Toldo de pano, café amargo, fumaça de carteado, ventiladores de teto. É onde os estrangeiros da cidade do deserto compram o que não podem pedir às claras. A conversa morre uma mesa cedo demais quando entra um estranho. O pianista toca sempre as mesmas três músicas, e troca a ordem quando chega alguém importante.]),
    ("A Cidade do Deserto", [Paredes brancas, toldos, moscas, gritos de feira e telhados próximos o bastante para saltar de um a outro. Ao meio-dia, o calor faz todo mundo parecer meio irreal. Todo guia do mercado se oferece para levar os Fox à escavação, e cada um dá o nome de um lugar diferente.]),
    ("A Câmara Enterrada", [Pedra pintada e ar parado, o teto sustentado por três mil anos e algumas escoras novas de cedro. As paredes estão cobertas de avisos em quatro escritas, algumas bem mais recentes que as outras. A areia do chão está intacta, exceto por uma única linha de pegadas, entrando.]),
    ("O Aeródromo do Deserto", [Uma faixa de areia batida, um hangar de lona, tambores de combustível e um avião de carga que soa frágil demais para voar. Guardas com dois uniformes diferentes vigiam mais uns aos outros do que o portão. A biruta aponta para a escavação, sopre o vento para onde soprar.]),
  ),
  objects: (
    ("O Ídolo de Ouro", [Uma figura atarracada de ouro, do comprimento de um antebraço, com órbitas fundas e mãozinhas delicadas cruzadas na barriga. Mais pesada do que parece. Há um número de inventário de museu pintado na base, e tinta por cima dele. Os escavadores não aceitam passar a noite com ela na barraca.]),
    ("O Medalhão de Bronze", [Um disco de bronze do tamanho da palma da mão, gasto nas bordas, furado bem no meio, gravado nas duas faces com linhas que não chegam a ser escrita. Alguém riscou há pouco uma fileira de números numa das faces, com um alfinete. Colecionadores discutem qual lado é o de cima.]),
    ("A Ponteira de Cristal", [Uma peça de bronze do tamanho de um punho, segurando uma lente de pedra transparente, feita para encaixar no topo de um cajado e captar a luz. A lente é precisa demais para a idade. Erguida ao meio-dia, projeta um ponto de luz que não bate direito com a posição do sol.]),
    ("A Arca Selada", [Uma arca de cedro revestida de ouro fosco, do tamanho de um baú de viagem, carregada em varas compridas. Duas figuras aladas se encaram sobre a tampa. À noite, é morna ao toque. Ninguém que a viu concorda sobre como está selada, e ninguém tentou abri-la. Ainda.]),
    ("Os Fragmentos do Mapa do Deserto", [Três pedaços rasgados de papel quebradiço: medidas apagadas, rumos de bússola e notas em quatro caligrafias, uma delas recente e a lápis. Há areia entranhada em cada dobra. Falta um quarto pedaço, e os rasgos dizem que era o do meio.]),
  ),
)
