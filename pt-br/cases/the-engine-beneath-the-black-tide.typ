// Folheto de caso: A Máquina sob a Maré Negra
// The Four Foxes, 1926 · português do Brasil
// Tradução de cases/the-engine-beneath-the-black-tide.typ: mudou lá, mude aqui.

#import "../../_case-template.typ": case-leaflet
#import "_powers.typ": *

#show: case-leaflet.with(
  lang: "pt",

  accent:      rgb("53697c"),
  dark-accent: rgb("37495a"),
  dim:         rgb("626b73"),
  footer-dim:  rgb("707780"),
  text-col:    rgb("1c1a1a"),

  // ── Capa ─────────────────────────────────────────────────────────────────
  title:       ("A Máquina", "sob a Maré Negra"),
  tagline:     ["Esteiras de fósforo, cascos partidos, pulmões de latão e algo lá embaixo que escolhe o que afunda."],
  summary:     [Navios voltam ao porto rasgados por baixo, e de cada um sumiu uma única coisa do porão. Sobreviventes falam de uma forma se movendo sob a neblina. Uns dizem que era de aço. Outros dizem que cantava. Todos foram pagos para parar de falar.],
  use-when:    [Use para maravilhas do mar, ganância de salvamento e o pavor crescente de descer fundo demais.],

  // ── Aba: outras sementes ─────────────────────────────────────────────────
  seeds-intro: [Três fichas começam um caso. Escolha outras três, e o mesmo mar dá outro mistério.],
  seeds: (
    ("Semente do Salvamento", [O Mergulhador de Salvamento + O Campo de Destroços + A Carta de Madrepérola. Maravilhas científicas, ganância de salvamento e tesouros subindo de navios arruinados. Todos querem descer; poucos querem dizer o que viram.]),
    ("Semente do Porto", [O Comissário do Porto + O Laboratório do Porto + O Arpão de Eletro. Um caso discreto de acobertamentos e patentes, em que cada fragmento que o mar devolve some num armário oficial.]),
    ("Semente Mítica", [A Catedral Submersa + O Coro das Profundezas + A Lanterna de Pressão. Um caso lento de sinos, adormecidos e mergulhadores que voltam mudados. O que se move sob a maré negra talvez nem seja um navio.]),
  ),
  crossovers: (
    ("O Coro das Profundezas", [Nasce aqui; também em _Trovão sobre a Pell Street_ e _Os Homens de Vidro da Galeria Bleak_.]),
    ("A Corte da Tempestade", [De _Trovão sobre a Pell Street_; também em _O Torneio do Recife Negro_.]),
    ("O Mercado Mnemônico", [De _Os Homens de Vidro da Galeria Bleak_; também em _A Arca sob a Areia_.]),
  ),

  // ── Premissa ─────────────────────────────────────────────────────────────
  premise: [Há três meses, navios nas rotas do norte são avariados sem aviso: um vapor postal, dois carvoeiros, um barco de pescadores de pérolas. Cada um foi aberto abaixo da linha-d'água com capricho cirúrgico, e cada um perdeu algo específico do porão. Os homens do salvamento dizem que alguma inteligência escolhe o que afunda. Os jornais dizem que é uma baleia. O Almirantado, o alto comando da marinha, não diz nada, e começou a comprar os destroços.],
  tone: (
    [Borrifos frios, latão enfumaçado, válvulas chiando, sinos de mergulho sobre madeira molhada e um horizonte que nunca parece vazio.],
    [Encanto romântico na frente; pressão, segredo e água negra por baixo.],
  ),
  events: (
    ("O Vapor Postal Rasgado", [Passageiros tremem numa lancha de resgate enquanto o vapor postal balança, meio cortado ao meio. O cofre foi aberto por baixo, com muito capricho. O ouro ficou. Sumiu um saco de cartas registradas, do tipo que leva valores.]),
    ("O Leilão de Pérolas Interrompido", [No meio de um leilão de pérolas resgatadas, no cais, um dos compradores se levanta, anuncia um número de lote numa voz que não é bem a dele e caminha até cair da ponta do píer. Ninguém o vê voltar à tona.]),
    ("A Abordagem na Neblina", [Uma lancha longa e baixa encosta num cargueiro na neblina, com as lâmpadas cobertas. Homens de oleado preto sobem a bordo sem um tiro e saem vinte minutos depois com um caixote e um passageiro. A tripulação jura que eles não disseram uma palavra.]),
    ("O Farol se Apaga", [A luz do quebra-mar falha por uma noite. Ao amanhecer, encontram o faroleiro na galeria, encharcado, embora não tenha chovido, cantarolando. O registro da noite é uma única linha, escrita de novo e de novo.]),
    ("A Tempestade Fora de Época", [Uma borrasca se ergue da calmaria em dez minutos: nuvem negra sobre água verde, raios caindo no mar sempre no mesmo ponto. Quando passa, a água ali está fervendo, e algo grande está subindo.]),
  ),
  powers: (deep-choir, storm-court, mnemonic-market),

  // ── Pessoas · Lugares · Objetos ──────────────────────────────────────────
  people: (
    ("O Comandante Exilado", [Capitão Elias Thorne: casaco preto, botas de mar, barba aparada, olhos acesos de luto e desprezo em partes iguais. Parece um retrato naval que saiu da moldura. Sabe o que cada navio perdido levava, e fala com mais carinho das tripulações que dos donos. Procura um nome nas listas de passageiros. Quando alguém fala em "pátria", ele sai da sala.]),
    ("O Mergulhador de Salvamento", [Big Tom Kearney: mãos marcadas de borracha, nariz achatado, olhos sempre apertados, o andar balançado de quem confia mais em cordas que em conveses. Vinte anos no fundo do porto. Quer os direitos de salvamento do vapor postal. Não dorme desde o último mergulho, e mantém uma lamparina acesa em pleno dia.]),
    ("A Filósofa Natural", [Professora Adeline Marsh, cientista à moda antiga: colarinho perfeito, caderno embrulhado em oleado, um rosto que só se ilumina com o perigo quando ele promete um espécime. Publicou dois artigos em que ninguém acredita. Só pede uma amostra do que cortou aqueles cascos. Seu laboratório é bem equipado demais para alguém em quem ninguém acredita, e os caixotes chegam com as etiquetas raspadas.]),
    ("O Comissário do Porto", [Walter Breck: ombros largos sob o tweed civil, sal no bigode, o jeito cansado de quem administra algo que não pode relatar. Gostaria das rotas abertas e dos jornais entediados. O Almirantado anda comprando destroços. A assinatura dele está nos papéis, e há pouco tempo ele passou a usar outra.]),
    ("O Contrabandista de Pérolas", [Sol Abernathy: terno creme lustroso nos cotovelos, anel no mindinho, um sorriso acolhedor até começar a contagem. Compra tudo o que sobe do fundo. O leilão de pérolas tem que acontecer, diz a todos, duas vezes. Suas melhores pérolas são negras e estão sempre frias, e a cada venda ele cita um banco de ostras diferente.]),
  ),
  places: (
    ("O Observatório do Quebra-Mar", [Uma sala redonda na ponta do quebra-mar: vidros sacudidos pelo vento, cartas úmidas, um telescópio de latão, gaivotas batendo nas vidraças. O oficial de serviço registra cada navio, tempestade e luz no mar. As três últimas noites estão na letra dele, e descrevem navios que não existem.]),
    ("O Laboratório do Porto", [Formol para conservar espécimes, lona molhada, frascos etiquetados e um piso de ladrilho sempre escorregadio de água do mar. No maior tanque, uma bomba elétrica mantém viva alguma coisa pálida. O assistente da noite a alimenta às onze, e não gosta de ficar na sala depois.]),
    ("O Campo de Destroços", [A duas milhas da costa: mastros boiando, uma mancha de óleo nas cores do arco-íris, boias salva-vidas e um mar frio e picado que não para de trazer coisas que não constam em manifesto nenhum. As gaivotas não pousam aqui. Em dia calmo, com o ouvido no casco, dá para escutar algo lá embaixo, lento e ritmado, como uma congregação.]),
    ("O Cais da Gruta", [Uma gruta marinha sob os penhascos, transformada em cais secreto: abóbada de pedra, argolas de ferro, correntes que ecoam. As ondas correm para dentro, então toda chegada vem com um impulso e um estrondo. Marcas recentes de ferramenta, um monte de carvão e uma vaga grande demais para qualquer barco que o porto conheça.]),
    ("A Catedral Submersa", [Colunas que só aparecem quando a água fica verde, peixes prateados atravessando a nave e sinos que nenhuma mão da superfície poderia tocar. Vasta, paciente, mais velha que a cidade. Mergulhadores voltam dela com os relógios parados, todos descrevendo o mesmo vitral, que não poderiam ter visto no escuro.]),
  ),
  objects: (
    ("A Carta de Madrepérola", [Uma carta náutica dobrável forrada de lâminas de concha, com manchas iridescentes. Sondagens de profundidade foram escritas por cima em três tintas, por três mãos diferentes. O número mais fundo, na tinta mais nova, é impossível: nenhuma linha poderia medi-lo. Alguém o circulou duas vezes.]),
    ("O Arpão de Eletro", [Uma lança longa e equilibrada, de eletro, liga pálida de ouro e prata, com farpas como espinhas de peixe e um olhal gasto pelo uso. Leve demais para o tamanho. Não há marca de fabricante, mas a liga fascinaria qualquer metalurgista, e as farpas foram afiadas há pouco.]),
    ("A Lanterna de Pressão", [Uma lâmpada atarracada de latão numa gaiola de arame, com vidro grosso como fundo de garrafa, embaçado de sal por dentro. Não tem pavio nem reservatório. Mergulhadores dizem que acende sozinha no fundo. Alguém riscou uma cruz na base, como os marinheiros marcam o que pertence ao mar.]),
    ("O Capacete de Mergulho", [Cobre martelado, três vigias redondas, amassados antigos sem polir, vedações de couro que ainda cheiram a óleo de baleia. Subiu do campo de destroços sem mergulhador nenhum, com a mangueira de ar cortada rente. O visor está riscado por dentro, em linhas curtas e cuidadosas, como uma contagem.]),
    ("O Diário de Vidro Negro", [Um livro estreito de capa impermeável, com todas as páginas pretas e lustrosas até a escrita pegar a luz, em prata. Lista navios, posições e cargas, e ao lado de cada um, um veredito: Poupado ou Atingido. As últimas páginas estão em outra letra, trêmula, com datas adiantadas.]),
  ),
)
