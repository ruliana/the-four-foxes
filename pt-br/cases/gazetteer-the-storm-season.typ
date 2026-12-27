// Guia de lugares — The Four Foxes, 1926 · português do Brasil
// A Estação das Tempestades: os lugares dos cinco casos do arco, primavera de 1926.
// Tradução de cases/gazetteer-the-storm-season.typ: mudou lá, mude aqui.
//
// O layout fica em cases/_gazetteer.typ.

#import "../../cases/_gazetteer.typ": gazetteer

#gazetteer(
  lang: "pt",

  accent:      rgb("4d6b62"),
  dark-accent: rgb("304841"),
  arc: ("A Estação das", "Tempestades"),
  season: "primavera de 1926",
  cover-line: ["Leve pouca bagagem. Leve passaporte."],
  cover-text: [
    Onde acontecem os cinco casos de _A Estação das Tempestades_, como eram esses lugares na primavera de 1926: uma Chinatown chuvosa, uma cidade do deserto, uma cidade japonesa em plena expansão, um porto de pesca de pérolas e uma ilha particular numa costa de piratas.

    #v(0.45em)

    Para o mestre. Nada aqui é pista; é o mundo onde as pistas estão.
  ],
  verses: (
    [_Primavera de 1926._],
    [_Chuva na Pell Street, poeira no deserto,_\
      _letreiros elétricos em Osaka,_\
      _neblina sobre os bancos de pérolas,_\
      _um tufão numa ilha particular._],
    [_Cinco casos, a meio mundo um do outro._],
  ),
  world: (
    [*Impérios ainda mandam na maior parte do mapa.* Grã-Bretanha e França têm colônias e mandatos da África ao Pacífico. A Liga das Nações se reúne em Genebra.],
    [*A Rússia agora é a União Soviética.* Mais de um milhão de russos fugiram da revolução e da guerra civil e vivem no exterior como refugiados sem país.],
    [*A China não tem governo de verdade.* Senhores da guerra controlam as províncias; os nacionalistas de Cantão se preparam para marchar ao norte.],
    [*Viaja-se por mar e trilho.* Cruzar o Atlântico leva cerca de uma semana; da Europa a Xangai, cinco ou seis semanas de vapor, por Suez. Aviões fazem trechos curtos na Europa e levam correio; ninguém cruza um oceano voando.],
    [*As notícias vão por cabo e telégrafo sem fio.* Telefones funcionam dentro de um país, não através do oceano: isso começa em 1927.],
    [*Passaportes e vistos*, novidade desde a Grande Guerra, são conferidos em toda fronteira.],
    [*Dinheiro.* A Grã-Bretanha voltou ao padrão-ouro em 1925, a 4,86 dólares americanos por libra. Cada lugar aqui dentro diz qual é sua moeda.],
  ),
  places: (
    (
      name: "Chinatown de Nova York",
      case: "Trovão sobre a Pell Street",
      line: [Três ruas tortas, Mott, Pell e Doyers, abaixo do Bowery, em Manhattan.],
      facts: (
        ("Em 1926", [Alguns milhares de pessoas, quase só homens: a lei dos Estados Unidos barra a maioria dos imigrantes chineses desde 1882, e as esposas raramente conseguiam entrar. Turistas vêm em ônibus de passeio atrás de chop suey e de falsas casas de ópio, encenadas para eles.]),
        ("Quem manda", [No papel, a polícia da cidade. Na rua, a Associação Beneficente Chinesa Consolidada resolve as disputas, e dois tongs, irmandades juradas, controlam o jogo: o On Leong na Mott Street, o Hip Sing na Pell. A última guerra entre eles tomou 1924 e 1925.]),
        ("Dinheiro", [O dólar americano, de 100 centavos.]),
        ("Lei", [A lei seca: álcool é ilegal em todos os Estados Unidos desde 1920. Jogo e ópio também são ilegais, e estão em toda parte.]),
        ("Como chegar", [Os transatlânticos atracam nos píeres do rio Hudson. O trem elevado da Terceira Avenida para na Chatham Square, a um quarteirão.]),
        ("Palavras", [_Tong_, irmandade jurada. _Lobbygow_, um faz-tudo que guia turistas. _The Bloody Angle_, "a Curva Sangrenta", na Doyers Street.]),
      ),
    ),
    (
      name: "A Cidade do Deserto",
      case: "A Arca sob a Areia",
      line: [O caso nunca diz o nome. Pode ser o Cairo, ou Jerusalém sob domínio britânico.],
      facts: (
        ("Em 1926", [Desde que uma equipe britânica abriu a tumba de um faraó no Vale dos Reis, em 1922, todo museu e todo governo quer um achado próprio. Estrangeiros chefiam as escavações com licença; trabalhadores locais cavam, por pouco dinheiro.]),
        ("Quem manda", [O Egito é um reino desde 1922, com o rei Fuad, mas tropas britânicas ainda guardam o Cairo e o canal de Suez. A Palestina e a Transjordânia são mandatos britânicos, em nome da Liga das Nações.]),
        ("Dinheiro", [A libra egípcia, de 100 piastras. Também vale na Palestina.]),
        ("Lei", [O Serviço de Antiguidades do Egito, sob um diretor francês, licencia cada escavação e fica com os melhores achados. Contrabandear antiguidades para fora é crime, e é comum.]),
        ("Como chegar", [Navio até Alexandria ou Port Said, depois trem até o Cairo. Jerusalém fica a uma noite de trem do Cairo, pelo Sinai.]),
        ("Palavras", [_Dragomano_, guia e intérprete. _Baksheesh_, gorjeta ou propina. _Effendi_, cavalheiro. _Felá_, lavrador.]),
      ),
    ),
    (
      name: "Osaka",
      case: "Os Homens de Vidro da Galeria Bleak",
      line: [A maior cidade do Japão, com o porto e as fábricas mais movimentados.],
      facts: (
        ("Em 1926", [A "Manchester do Oriente": tecelagens e chaminés, e dois milhões de habitantes desde que a cidade absorveu os subúrbios, em 1925. Novas avenidas, lojas de departamentos, salões de dança e cafés; moças e rapazes de roupa ocidental se dizem modernos.]),
        ("Quem manda", [O gabinete e o parlamento do Japão, sob o imperador. O imperador Taishō está doente, e o príncipe herdeiro governa como regente. Todos os homens acima de vinte e cinco anos ganharam o voto em 1925; no mesmo ano, a Lei de Preservação da Paz permitiu prender quem conspire contra o Estado ou a propriedade privada.]),
        ("Dinheiro", [O iene, de 100 sen.]),
        ("Lei", [A polícia da cidade e a Polícia Superior Especial, a "polícia do pensamento", que vigia sindicatos e radicais. A maioria dos estrangeiros mora em Kobe, a meia hora de trem.]),
        ("Como chegar", [Os transatlânticos param em Kobe. O expresso de Tóquio leva cerca de onze horas.]),
        ("Palavras", [_Sen_, um centésimo de iene. _Jokyū_, garçonete paga para sentar e conversar com os clientes. _Moga_, "garota moderna".]),
      ),
    ),
    (
      name: "As Rotas do Norte",
      case: "A Máquina sob a Maré Negra",
      line: [O caso nunca diz o nome do porto. Pelos barcos de pérolas, pode ser o estreito de Torres, no extremo norte da Austrália.],
      facts: (
        ("Em 1926", [A ilha Thursday é um porto de pérolas. Frotas de luggers, pequenos veleiros de madeira, trabalham nos bancos de conchas enquanto mergulhadores andam no fundo do mar com capacetes de cobre. A concha, cortada para botões, rende mais que as pérolas. Vapores passam na rota entre a Austrália e a Ásia.]),
        ("Quem manda", [A Austrália, domínio autônomo do Império Britânico desde 1901; o estreito pertence a Queensland. A Marinha Real Australiana guarda a costa.]),
        ("Dinheiro", [A libra australiana: 20 xelins, cada um de 12 pence.]),
        ("Lei", [A política da Austrália Branca barra a maioria dos imigrantes asiáticos, mas os donos de barcos podem trazer mergulhadores japoneses, malaios e filipinos por contrato. Os ilhéus do estreito de Torres trabalham nos barcos sob rígido controle do governo.]),
        ("Como chegar", [Uma semana ou mais de vapor costeiro desde Brisbane, ou nos vapores postais entre Sydney e Singapura ou o Japão.]),
        ("Palavras", [_Lugger_, barco de pérolas. _Tender_, quem cuida da mangueira de ar e da corda do mergulhador. _The bends_, a paralisia que mata quem sobe rápido demais.]),
      ),
    ),
    (
      name: "A Ilha do Recife Negro",
      case: "O Torneio do Recife Negro",
      line: [O caso nunca diz o nome do porto. Pelos tufões e pela pista de Xangai, pode ser o mar da China Meridional, perto de Hong Kong.],
      facts: (
        ("Em 1926", [Hong Kong é uma colônia britânica numa costa em guerra consigo mesma. Desde junho de 1925, uma greve com boicote, convocada de Cantão, esvazia as docas e as lojas. Piratas embarcam nos vapores costeiros disfarçados de passageiros.]),
        ("Quem manda", [Um governador britânico em Hong Kong. Portugal tem Macau, a poucas horas de vapor, onde o jogo é legal.]),
        ("Dinheiro", [O dólar de Hong Kong, moeda de prata de 100 centavos. Dólares de prata chineses e mexicanos circulam por toda a costa.]),
        ("Lei", [A polícia de Hong Kong e a Marinha Real; guardas armados viajam nos vapores contra os piratas. O ópio é vendido por monopólio do governo.]),
        ("Como chegar", [Cerca de cinco semanas de navio desde a Europa, por Suez; três dias de vapor desde Xangai.]),
        ("Palavras", [_Sampana_, pequeno barco de porto. _Taipan_, chefe de uma casa comercial. _Comprador_, agente chinês de uma firma estrangeira.]),
      ),
    ),
  ),
  between: (
    [Nova York a Alexandria: cerca de duas semanas de navio.],
    [Port Said a Kobe: cerca de quatro semanas, por Colombo e Singapura.],
    [Kobe a Hong Kong: quatro ou cinco dias.],
    [Hong Kong à ilha Thursday: cerca de duas semanas, por Manila ou Singapura.],
  ),
)
