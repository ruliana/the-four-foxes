// Folheto de caso: Trovão sobre a Pell Street
// The Four Foxes, 1926 · português do Brasil
// Tradução de cases/thunder-over-pell-street.typ: mudou lá, mude aqui.

#import "../../_case-template.typ": case-leaflet
#import "_powers.typ": *

#show: case-leaflet.with(
  lang: "pt",

  accent:      rgb("4d6b62"),
  dark-accent: rgb("304841"),
  dim:         rgb("5f6663"),
  footer-dim:  rgb("6a716d"),
  text-col:    rgb("211b18"),

  // ── Capa ─────────────────────────────────────────────────────────────────
  title:       ("Trovão sobre", "a Pell Street"),
  tagline:     ["Seda de lanterna, pistolas de tong, tambores de casamento e um trovão no céu limpo."],
  summary:     [Um cortejo de casamento na Pell Street topa com um tiroteio, e um trovão estala no céu limpo. Quando as lanternas são reacesas, a noiva sumiu. À meia-noite, metade do bairro está atrás dela, e nem todos que a querem de volta a querem viva e solteira.],
  use-when:    [Use para ruas lotadas, perseguições nos telhados, bravatas cômicas e uma tempestade fora de hora. A encrenca começa em público, e os Fox já podem estar no meio da multidão.],

  // ── Aba: outras sementes ─────────────────────────────────────────────────
  seeds-intro: [Três fichas começam um caso. Escolha outras três, e o mesmo bairro dá outro mistério.],
  seeds: (
    ("Semente do Casamento", [A Noiva em Fuga + O Salão de Casamentos da Mott Street + O Selo Nupcial de Jade. Um sumiço jogado como perseguição por telhados e túneis. Encontrem a noiva antes de todos os outros que a procuram.]),
    ("Semente do Tong", [O Tesoureiro do Tong + O Tiroteio no Funeral + A Garrafa da Tempestade. Um caso do submundo, de dívidas e chantagens, em que o funeral de um morto esconde uma troca. Ninguém quer a polícia; todos querem uma testemunha.]),
    ("Semente Oculta", [O Porão da Herbalista + O Magistrado no Exílio + Os Óculos de Laca Preta. Um caso lento de portas lacradas, escritas antigas e um visitante de modos séculos fora de moda.]),
  ),
  crossovers: (
    ("A Corte da Tempestade", [Nasce aqui; também em _A Máquina sob a Maré Negra_, _O Torneio do Recife Negro_ e em _O Longo Inverno_.]),
    ("O Coro das Profundezas", [De _A Máquina sob a Maré Negra_; também em _Os Homens de Vidro da Galeria Bleak_.]),
    ("O Consórcio do Recife Negro", [De _O Torneio do Recife Negro_; também em _A Arca sob a Areia_.]),
  ),

  // ── Premissa ─────────────────────────────────────────────────────────────
  premise: [Na noite mais chuvosa da primavera, um cortejo de casamento entra na Pell Street, na Chinatown de Nova York, e topa com tiros de pistola. De manhã o bairro está trancado: guardas dos tongs, as irmandades juradas do bairro, em cada soleira, camburões rondando, portas de aço baixadas. Os velhos das casas de chá dizem que isso já aconteceu, há muito tempo, em outro país, e que aquela noiva nunca foi encontrada.],
  tone: (
    [Chuva em tijolo laqueado, fumaça de rojão, lanternas de papel molhadas e fios de telefone que zumbem logo antes de o raio cair.],
    [Comédia e tiroteio na rua; atrás das portas fechadas, gente que já viu isso antes e fala baixo.],
  ),
  events: (
    ("O Cortejo Desfeito", [Tambores e pratos, depois tiros de uma janela no alto e uma trovoada sem nuvem nenhuma. Quando as lanternas são reacesas, a liteira da noiva está vazia, com as cortinas chamuscadas.]),
    ("O Tiroteio no Funeral", [Um tiroteio estoura entre os enlutados na curva da Doyers Street. Dois homens morrem, e os carregadores fogem com o caixão, levando-o como se não pesasse nada.]),
    ("A Batida na Casa de Jogo", [Camburões fecham as duas pontas da rua às duas da manhã. Mesas de fan-tan, em que se aposta num monte de feijões, vão ao chão; quarenta homens são presos, e um deles é levado para uma conversa em particular.]),
    ("A Loja de Ervas Incendiada", [Um incêndio destrói uma loja cheia de raízes secas e jarros de porcelana antes do amanhecer. Os bombeiros não acham corpo nenhum, mas a porta do porão estava trancada por dentro.]),
    ("O Rito da Tempestade no Telhado", [No alto da central telefônica, alguém montou um altar de casamento a céu aberto: seda vermelha, duas taças, uma cadeira vazia. O vento sobe do rio, e a tempestade está chegando cedo.]),
  ),
  powers: (storm-court, deep-choir, black-reef-syndicate),

  // ── Pessoas · Lugares · Objetos ──────────────────────────────────────────
  people: (
    ("A Noiva em Fuga", [Chu Mei Lin, dezenove anos, vestido de seda vermelha rasgado no joelho para correr. Um brinco de pérola; o outro sumiu. Fala rápido, mente mal e olha para cima toda vez que troveja. Quer estar fora da cidade esta noite. Perguntam do noivo, e ela responde sobre o tempo.]),
    ("O Tesoureiro do Tong", [Lew Kwan, um homem estreito de terno inglês cinza, com um guarda-chuva fechado que nunca abre. Educado em quatro línguas, caloroso em nenhuma. As perdas da noite fora dos livros até de manhã e a polícia fora da rua: parece não pedir mais do que isso. Sabe de cor o preço de tudo, menos o do casamento, que diz precisar consultar.]),
    ("O Magistrado no Exílio", [Um velho de túnica bordada de nuvens que nenhum alfaiate corta há duzentos anos. Pele de papel amarelado, unhas longas e limpas, óculos escuros que nunca tira. Seu inglês é cortês e muito antiquado. Quer a noiva devolvida a ele, ilesa. Fala de imperadores mortos como outros velhos falam de antigos vizinhos.]),
    ("A Viúva Herbalista", [Mrs. Ng, sessenta anos, cabelo grisalho bem preso, tinta nos punhos e cânfora nas mãos. Pesa raízes numa balança de latão e ouve mais do que fala. Gostaria da polícia e dos tongs fora da sua loja. Quando os velhos das casas de chá começam a contar sua história, ela se põe a moer alguma coisa bem barulhenta.]),
    ("O Intérprete da Polícia", [Harry Sung, chapéu redondo, sapatos de cidade, caderneta sempre aberta. Nasceu na Mott Street, recebe da delegacia, e nenhum dos dois lados confia nele. Traduz mais devagar do que entende. Quer uma grande prisão com seu nome nela. Aqueles sapatos custam mais do que a delegacia lhe paga num mês.]),
  ),
  places: (
    ("O Salão de Casamentos da Mott Street", [Um salão de banquetes em cima de uma peixaria, faixas vermelhas em todas as paredes, pato assado esfriando nas travessas. Os convidados continuam ali, com medo de sair e com medo de ficar, enquanto um tio discute com um policial em duas línguas. No altar da família, o incenso queimou até ficar preto.]),
    ("A Galeria da Pell Street", [Uma passagem coberta de letreiros, gaiolas e balcões fumegantes de macarrão, sob janelas demais. Hoje à noite há alguém atrás de cada uma. Os pássaros se calaram e não vão cantar até o tempo virar. Qualquer um some aqui em dez passos; qualquer um pode ser visto sumindo.]),
    ("O Porão da Herbalista", [Por uma escada de mão, embaixo de uma loja de ervas: raízes penduradas nas vigas, jarros de porcelana em fileiras, a fumaça amarga de um braseiro. Mais fresco que a rua, e muito quieto. No fundo há uma portinha laqueada de preto, trancada, e todos os jarros da prateleira ao lado estão rachados.]),
    ("O Telhado da Central Telefônica", [Sete andares acima, entre caixas-d'água e leques de fios de telefone, com o bairro inteiro aceso embaixo. Aqui o vento nunca para, e os fios cantam num tom que dá aflição nos dentes. Alguém escreveu caracteres antigos a giz na mureta, e a chuva não os apagou.]),
    ("O Cais do Túnel do Rio", [Um túnel de tijolos que vai de um porão na Doyers Street a um embarcadouro de pedra no East River. Água preta, pó de carvão, cordas inchadas de umidade. Lanchas vêm e vão sem luzes nem papéis. O vigia fica sentado num caixote com uma espingarda no colo e jura que não viu nada a semana toda.]),
  ),
  objects: (
    ("O Selo Nupcial de Jade", [Um cilindro de jade verde-escuro, do tamanho de um polegar, entalhado com faixas de nuvens. É frio, e continua frio na mão fechada. Na base, um sinete em escrita arcaica que nenhuma loja da Mott Street aceita ler em voz alta. Uma rachadura fina o atravessa. Donos de penhor dizem que vale uma casa, ou nada.]),
    ("A Garrafa da Tempestade", [Um frasco de remédio transparente, amarrado com arame de latão, com um vapor cinza até a metade que se move sozinho. O gargalo é morno. Quando o tempo vira, o vapor pisca como relâmpago ao longe. O rótulo de uma farmácia de Cantão foi meio raspado. Marinheiros dizem que dá para comprar um vento engarrafado; ninguém diz o preço.]),
    ("Os Óculos de Laca Preta", [Lentes redondas e escuras numa armação dobrável, brilhante como tinta fresca, com dobradiças de prata em forma de pequenas nuvens de trovoada. Através deles, a rua parece uma noite de inverno, e algumas das pessoas nela parecem diferentes. Um óptico dataria a armação do tempo de um imperador morto há dois séculos.]),
    ("A Efígie Fúnebre de Papel", [Um criado de papel quase da altura de um homem, pintado em trajes de seda e feito para ser queimado num funeral. Nunca foi. Está chamuscado na barra, duro de umidade e muito mais pesado do que papel deveria ser. O rosto foi repintado há pouco, com cuidado, por alguém que conhecia bem o morto.]),
    ("A Chave de Latão do Trovão", [Uma longa chave cerimonial de dentes irregulares, com a argola em forma de dragão enrolado num buraco vazio. Pequenas marcas de dedos, como os de uma mulher, estão queimadas na haste. Nenhuma fechadura da Pell Street serve nela. A argola vazia parece feita para segurar algo redondo.]),
  ),
)
