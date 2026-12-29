// Folheto de caso: A Casa de Açúcar no Pinhal
// The Four Foxes, 1926 · português do Brasil
// Tradução de cases/the-sugar-house-in-the-pines.typ: mudou lá, mude aqui.

#import "../../_case-template.typ": case-leaflet
#import "_powers.typ": *

#show: case-leaflet.with(
  lang: "pt",

  accent:      rgb("7c4762"),
  dark-accent: rgb("573044"),
  dim:         rgb("6a6066"),
  footer-dim:  rgb("766b72"),
  text-col:    rgb("221a1e"),

  // ── Capa ─────────────────────────────────────────────────────────────────
  title:       ("A Casa de Açúcar", "no Pinhal"),
  tagline:     ["Pedrinhas brancas, uma estrada de areia, uma fábrica de doces no fundo da mata e uma menina que voltou para casa como uma estranha."],
  summary:     [Duas crianças entram no pinhal para buscar lenha e não voltam. Três dias depois, a menina sai sozinha, gordinha, alegre e certa de que nunca viu a família antes. O irmão continua lá dentro, em algum lugar. Toda trilha de pedrinhas brancas na mata acaba na mesma estrada de areia, e a estrada acaba numa casa de açúcar.],
  use-when:    [Use para crianças perdidas, destiladores clandestinos, uma busca pela mata de inverno e uma menina que voltou para casa feliz e, de algum jeito, errada.],

  // ── Aba: outras sementes ─────────────────────────────────────────────────
  seeds-intro: [Quaisquer três fichas começam um caso. Outras três, outro mistério.],
  seeds: (
    ("Semente do Pinhal", [A Menina que Voltou + A Estrada de Areia + As Pedrinhas Brancas. A busca por um menino perdido na mata de inverno, e pelo que houve com a lembrança que a irmã tinha de casa.]),
    ("Semente do Açúcar", [O Transportador de Açúcar + A Sala dos Tachos + A Batida no Alambique. Destiladores clandestinos, a polícia da lei seca e uma fábrica de doces com muito mais açúcar do que jamais poderia vender.]),
    ("Semente da Fornalha", [A Senhora do Açúcar + A Velha Fornalha de Ferro + A Porta da Fornalha. Um caso lento e terrível sobre um forno aceso há muito tempo, e o que o mantém quente.]),
  ),
  crossovers: (
    ("A Sociedade dos Enjeitados", [Nasce aqui; também em _A Casa que o Vento Não Derrubou_ e _A Adormecida na Caminha_.]),
    ("O Mercado Mnemônico", [De _Os Homens de Vidro da Galeria Bleak_; também em _A Adormecida na Caminha_ e _O Sapatinho Deixado à Meia-Noite_.]),
    ("A Loja da Pedra Angular", [De _A Casa que o Vento Não Derrubou_; também em _O Atalho pelo Bairro do Canal_.]),
  ),

  // ── Premissa ─────────────────────────────────────────────────────────────
  premise: [A Finlândia proíbe o álcool desde 1919, e nos pinhais da Carélia do Norte o açúcar vale mais que o centeio neste inverno: todo alambique clandestino da província o quer. Hannu e Kerttu Lehto, dez e oito anos, filhos de um arrendatário arruinado, entraram no pinhal para buscar lenha numa terça-feira. Kerttu saiu sozinha na sexta. A casa de açúcar Sötvatten faz balas baratas, mantém um lar para crianças perdidas e nunca, nem uma vez, teve uma criança que fugisse.],
  tone: (
    [Resina de pinho e água preta de brejo, estradas de areia branca pelas cristas, geada nos charcos e, por cima de tudo, o cheiro de açúcar quente no vento.],
    [Uma busca de conto popular pela mata na frente; por trás, gente demais, um pouco contente demais em ajudar.],
  ),
  events: (
    ("As Trilhas de Pedrinhas", [Toda manhã, mais uma fazenda da paróquia acha uma linha de pedrinhas de quartzo branco que começa na soleira e some no pinhal. A polícia rural chegou à primeira antes de todos e fotografou, ao lado dela, uma marca de arrasto com a forma de um saco cheio. Os queimadores de alcatrão, velhas famílias da mata, dizem que uma trilha assim já saiu da siderúrgica Korpela.]),
    ("O Carregamento de Natal", [Na noite de sábado, três caminhões de balas Sötvatten partem para a cidade, e o fotógrafo da empresa já tirou o retrato para as revistas do ramo: funcionários orgulhosos, caixotes empilhados, quarenta crianças sorrindo. No fundo da foto, um caixote não tem destino marcado. Da mata atrás da doca, alguém assobia um hino.]),
    ("As Crianças da Fornalha", [Quando a siderúrgica Korpela se apagou, em 1846, a paróquia leiloou uma dúzia de crianças pobres a quem as sustentasse por menos. Nenhuma chegou a fazenda alguma. O livro de contas do dono naquele ano sumiu do arquivo da paróquia, e a única imagem da equipe da fornalha mostra uma mulher de avental, de costas.]),
    ("A Busca no Pinhal", [Cinquenta homens com lanternas e cães varrem o pinhal em linha, chamando o menino pelo nome, todas as noites desta semana. Cada um volta com uma história diferente: uma luz no brejo, uma criança rindo, uma mulher oferecendo doces numa estrada de areia. Algo está sendo carregado pela mata à frente deles, sempre fora de vista por pouco.]),
    ("A Batida no Alambique", [Policiais e homens da alfândega caem sobre um alambique clandestino no fundo do brejo, antes do amanhecer. No meio das prisões, uma criança grita entre as árvores, e um guarda larga o fuzil, sai correndo e não para. Os sacos de açúcar do alambique têm o carimbo Sötvatten. Algo fumegava no fogo ali, e o cheiro está em cada homem que voltou.]),
  ),
  powers: (foundling-society, mnemonic-market, cornerstone-lodge),

  // ── Pessoas · Lugares · Objetos ──────────────────────────────────────────
  people: (
    ("O Pai", [Antti Lehto racha lenha de que não precisa, o dia todo, no quintal, e vive perguntando às equipes de busca para onde soprava o vento na terça. Um homem alto que começou a se curvar, como quem passa por baixo de alguma coisa. O centeio dele congelou e se perdeu; ele deve ao banco. Parece querer ser perdoado, primeiro pelo filho, depois pela mulher.]),
    ("A Madrasta", [Helmi Lehto mente, mal, sobre quem sugeriu mandar as crianças buscar lenha. Um rosto bonito e afiado que emagreceu, olhos vermelhos de choro ou de fumaça. Enquanto fala, amassa entre os dedos um avental feito de saco de açúcar. Só parece querer terminar as malas para a casa da irmã, em Viipuri, antes que a próxima equipe de busca volte.]),
    ("A Menina que Voltou", [As equipes de busca dizem que Kerttu Lehto saiu do pinhal cantando. Agora fica junto ao fogão, corada e bem alimentada, e cheira a açúcar queimado por mais que a lavem. Diz que nunca viu esta casa; depois chama o gato pelo nome. Parece querer ver "Mamãe" mais uma vez, e não fala de Helmi. Donos de penhor dizem que o casaco novo dela veio de um bazar de igreja em Joensuu.]),
    ("A Senhora do Açúcar", [Mãos brancas e macias, unhas bem curtas, nunca uma marca de trabalho. Mrs. Agnes Sötvik comanda a casa de açúcar de cinza engomado e óculos grossos como fundo de garrafa. Tem uma palavra gentil para cada criança e se lembra de todos os nomes. Proteger suas crianças de todos, famílias inclusive, parece ser tudo o que quer. Vive no pinhal, diz ela, "desde que as crianças eram pequenas".]),
    ("O Transportador de Açúcar", [Eetu Malinen dirige um caminhão de lona e sempre tem um saquinho de balas de alcaçuz para oferecer. Diz a todos, sem que perguntem, que só transporta doces. Parece querer que acreditem no que ele viu na estrada de areia na noite de terça. Uma quadrilha rival em Viipuri diz que alguém ainda procura seu último carregamento.]),
  ),
  places: (
    ("A Estrada de Areia", [Por quase um quilômetro de areia branca não há um só pássaro, e o rastro de todo animal se desvia no mesmo pinheiro. A estrada corre reta por uma crista entre bétulas e pinheiros, com a areia gelada rangendo sob os pés. Há um poste sem placa. Os moradores dão a volta pela estrada principal para não usá-la. Um jornal já escreveu que quem a percorre duas vezes nunca a percorre a terceira.]),
    ("A Sala dos Tachos", [O barulho vem primeiro: tachos de cobre rugindo, válvulas de vapor guinchando, pás de madeira batendo na calda. O calor é hostil, forte a ponto de fazer bolha. Quarenta crianças de avental branco puxam e torcem balas em mesas de mármore e cantam enquanto trabalham. Atrás dos depósitos de açúcar, uma porta pesada sem maçaneta, para uma sala que só acha quem procura.]),
    ("O Sítio dos Lehto", [As vizinhas entram e saem com tortas e mexericos; a chaleira nunca para. Os brejos congelados cercam a casa de preto, e o lugar cheira a lã molhada e fumaça de bétula. O degrau da entrada foi esfregado há pouco até ficar branco, uma pedra só. As crianças da aldeia dizem que Lehto já trabalhou para a casa de açúcar.]),
    ("O Dormitório das Crianças", [Mrs. Sötvik o mostra com orgulho: quarenta camas de ferro em fila, uma colcha em cada uma, uma bala em cada travesseiro. O ar tem um leve gosto de hortelã. É o cômodo mais aconchegante do pinhal, e ninguém dorme mal ali. Uma cama no canto está feita e fria ao toque, embora seja a mais perto do fogão. A família de um menino morto diz que ela vale tudo o que possui.]),
    ("A Velha Fornalha de Ferro", [O frio se assenta na torre de pedra da siderúrgica Korpela, uma ruína no pinhal desde 1846. O canal do moinho está entupido de folhas, o piso de fundição, afundado na areia. Sombras se movem sem vento que as mova. De dia, é uma ruína. À noite, a boca da fornalha brilha num vermelho fosco e constante, e a areia em volta é morna.]),
  ),
  objects: (
    ("A Lata de Balas Sötvatten", [Leve, redonda, fria a ponto de arder nos dedos. Uma lata de balas baratas com tampa litografada em cores vivas: crianças dançando em volta de uma casa feita de doces. A tampa está amassada e chamuscada de um lado, e o número do lote foi raspado. Os meninos das aldeias desafiam uns aos outros a comer o que há dentro.]),
    ("A Porta da Fornalha", [Uma porta de forno em ferro fundido, do tamanho de uma Bíblia de igreja, com um visor de correr, dos primeiros anos da fornalha: 1780, segundo a fundição. Foi recolocada em dobradiças novas, por mão cuidadosa. Um quadrado dentro de um arco está carimbado, recente, nos pinos das dobradiças. Um sucateiro ofereceu quatro mil marcos só pelo ferro.]),
    ("A Gaiola de Latão", [A portinha está trancada por dentro da gaiola, e o cadeado traz o nome de um fabricante de São Petersburgo. Uma gaiola de latão, abaulada, limpa, com alpiste ainda no pratinho e pássaro nenhum. Foi achada pendurada num pinheiro da estrada de areia. Os velhos das aldeias dizem que já houve dois pássaros nela, um branco e um preto.]),
    ("O Gorro do Menino", [Rasgado na aba, como se tivesse enganchado em arame. Um gorro de lã com orelheiras, tamanho infantil, achado na cerca da Sötvatten e ainda um pouco morno. Helmi Lehto tricotou um parecido. A polícia diz que um mascate vendia um gorro como este em Ilomantsi uma semana antes de o menino sumir.]),
    ("As Pedrinhas Brancas", [Alguém escreveu um número a lápis em cada uma, pequeno e caprichado: 1, 2, 3 e assim por diante, até as centenas. Pedrinhas de quartzo branco de leito de riacho, lisas como ovos, um punhado num saquinho de pano. Um geólogo da Universidade de Helsinque diz que esse quartzo não é da Carélia, nem de lugar algum da Finlândia.]),
  ),
)
