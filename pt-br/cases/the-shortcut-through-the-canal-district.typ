// Folheto de caso: O Atalho pelo Bairro do Canal
// The Four Foxes, 1926 · português do Brasil
// Tradução de cases/the-shortcut-through-the-canal-district.typ: mudou lá, mude aqui.

#import "../../_case-template.typ": case-leaflet
#import "_powers.typ": *

#show: case-leaflet.with(
  lang: "pt",

  accent:      rgb("8a4a46"),
  dark-accent: rgb("62302d"),
  dim:         rgb("6b6260"),
  footer-dim:  rgb("766c6a"),
  text-col:    rgb("231a19"),

  // ── Capa ─────────────────────────────────────────────────────────────────
  title:       ("O Atalho pelo", "Bairro do Canal"),
  tagline:     ["Um chapéu vermelho que todos conhecem, uma bolsa com dinheiro de uísque, um estranho encantador e uma voz atrás da porta que é quase a certa."],
  summary:     [Todo domingo, a neta de uma família de contrabandistas de bebida leva a féria da semana pelas piores ruas de Buffalo até a velha que manda em todos. Neste domingo, um estranho bem-vestido a acompanhou por um trecho e lhe mostrou um caminho mais rápido. Ela chegou atrasada. Saiu uma hora depois sem o dinheiro, e desde então não disse uma palavra.],
  use-when:    [Use para uma família do crime cerrando fileiras, um rio congelado à noite, um homem encantador que ninguém sabe descrever direito e o pavor de uma voz conhecida que mudou.],

  // ── Aba: outras sementes ─────────────────────────────────────────────────
  seeds-intro: [Quaisquer três fichas começam um caso. Outras três, outro mistério.],
  seeds: (
    ("Semente da Família", [A Garota do Cloche Vermelho + Os Aposentos de Mother Grady + A Bolsa do Dinheiro. A emergência particular de uma família do crime: quem está atrás da porta do quarto, e o que houve com o dinheiro.]),
    ("Semente do Rio", [O Cortador de Gelo + A Travessia Congelada + O Trenó sob o Gelo. Uma guerra de contrabando de bebida no gelo do Niagara, em que um dos lados jura que está sendo caçado por algo que anda em duas pernas.]),
    ("Semente do Estranho", [O Cavalheiro Estranho + O Salão Dreamland + O Cartão de Visita. A caçada a um homem de quem toda testemunha se lembra com carinho e que ninguém sabe descrever.]),
  ),
  crossovers: (
    ("A Corte da Tempestade", [De _Trovão sobre a Pell Street_; também em _A Casa que o Vento Não Derrubou_ e _O Sapatinho Deixado à Meia-Noite_.]),
    ("A Loja da Pedra Angular", [De _A Casa que o Vento Não Derrubou_; também em _A Casa de Açúcar no Pinhal_.]),
    ("A Casa da Meia-Noite", [De _O Sapatinho Deixado à Meia-Noite_; também em _A Adormecida na Caminha_.]),
  ),

  // ── Premissa ─────────────────────────────────────────────────────────────
  premise: [Buffalo, janeiro. O uísque canadense atravessa o Niagara congelado de trenó, à noite, e há vinte anos a família Grady cuida do negócio nos aposentos em cima de uma funerária na Canal Street. A velha Mother Grady não sai da cama desde o Natal; suas ordens vêm pela porta do quarto. Todo domingo, a neta lhe leva a féria da semana a pé, com um chapéu cloche vermelho, justo e em forma de sino, que o bairro inteiro reconhece de longe. Ninguém mexe com ela. No domingo passado, alguém mexeu.],
  tone: (
    [Neve soprando do lago Erie, fumaça de carvão, o gelo do canal gemendo à noite, cravos numa funerária e metais de salão de baile vazando para a rua.],
    [Bravata de gângster na frente; por trás, coisas conhecidas que mudaram, e uma família que muda de assunto.],
  ),
  events: (
    ("A Entrega Atrasada", [Rosie Grady chegou à funerária quarenta minutos atrasada, por um caminho que ninguém da família usa. Desceu pela escada dos fundos uma hora depois, sem a bolsa, branca como papel. Lá em cima, um arranhão comprido corre por dentro da porta do quarto, na altura da mão de um homem alto, e o ambiente cheira a outro lugar.]),
    ("O Trenó sob o Gelo", [No meio do rio congelado, um trenó de uísque afunda no gelo com o condutor e quarenta caixas. O segundo condutor deu meia-volta e correu para a margem canadense, e só diz que algo saiu da neve na frente deles, de pé, e o gelo rachou sob o peso.]),
    ("O Velório sem Corpo", [Os Grady anunciaram um velório para sábado, em sua própria funerária. Ninguém diz de quem. As famílias rivais virão, a polícia também, e também, diz o bairro, o estranho. O agente funerário recebeu ordem de encomendar um caixão um número maior.]),
    ("O Incêndio do Guarda da Eclusa", [A casa do guarda que operava as comportas do canal Erie queimou no inverno de 1896, com uma família dentro. O Bairro do Canal diz que cães uivaram em volta até o amanhecer. No mesmo inverno, uma garota de dezesseis anos chegou a Buffalo com malas finas e sem sobrenome.]),
    ("O Baile que Não Acaba", [O baile de sábado no Salão Dreamland passa das três porque nenhuma das moças quer voltar sozinha. Um estranho alto, de casaco cinza com gola de pele, dançou com metade delas e perguntou a cada uma, com muita educação, por onde costuma voltar.]),
  ),
  powers: (storm-court, cornerstone-lodge, house-of-midnight),

  // ── Pessoas · Lugares · Objetos ──────────────────────────────────────────
  people: (
    ("A Garota do Cloche Vermelho", [Os primos dizem que Rosie Grady, dezesseis anos, passava qualquer guarda da Canal Street na conversa. Agora escreve as mesmas três palavras sem parar e as risca até o lápis rasgar o papel. Cheira a cravo-da-índia e neve. Parece querer a bolsa de volta, e pergunta por ela duas vezes ao dia. Cada vez que conta o caminho, ele muda.]),
    ("O Cavalheiro Estranho", [Todos se lembram do sorriso, e ninguém concorda sobre o rosto. Alto, sobretudo cinza com gola de pele, uma voz como uma sala aquecida. Apresenta-se como Mr. Fenwick, mente bem sobre de onde vem e mal sobre onde dorme. Tudo o que parece querer é ajudar; está sempre se oferecendo para levar alguém em casa.]),
    ("A Velha Mother Grady", [Seus contrabandistas dizem que Mother Grady fareja uma conta errada através de uma porta fechada. Setenta e tantos anos, quase dobrada ao meio, casaco de lã de homem e gola de renda de menina, chegou a Buffalo em 1896 com boas malas e sem passado. Parece querer se livrar do negócio, ou de alguém nele. Ninguém de fora da família vê seu rosto desde o Natal.]),
    ("O Cortador de Gelo", [Big Jan Novak serra gelo no rio para as cervejarias, carrega uísque por cima dele para os Grady e afia suas ferramentas em qualquer coisa que dê fio. Mãos rachadas como carvalho velho, dois dedos a menos. Vive perguntando do incêndio da eclusa, quem estava lá e quem escapou. Parece querer achar um homem de casaco cinza que viu uma vez, há muito tempo, no meio da fumaça.]),
    ("O Agente Funerário", [Silas Brann anda sem fazer som e fica perto demais. Casaco preto, mãos postas, o cheiro doce e químico do líquido de embalsamar. Aluga o térreo aos Grady há vinte anos e enterrou vários inimigos deles com desconto. Só lhe interessa o velório, feito e encerrado até a noite de sábado. Diz, sem que perguntem, que a velha senhora descansa bem.]),
  ),
  places: (
    ("Os Aposentos de Mother Grady", [Um neto fica no patamar com uma espingarda e não deixa ninguém passar sem uma senha que mudou no domingo. Em cima da funerária: três cômodos quentes demais, cortinas fechadas, um fogareiro rugindo. A porta do quarto não se abre; as ordens saem por ela num sussurro rouco. Na sala, todos os retratos de família foram virados para a parede.]),
    ("O Atalho", [A neve range sob os pés numa passagem estreita entre armazéns, por baixo de um viaduto de trem e ao longo da margem congelada do canal. Encurta o caminho em dez minutos, e ninguém nascido no bairro o usa. O vento acha cada fresta do casaco. No meio do caminho, uma lâmpada arde numa janela que foi emparedada por dentro.]),
    ("A Travessia Congelada", [O Niagara à noite: três milhas de gelo encrespado, lanternas em trenós, a margem canadense feito uma linha de luzes. Os cavalos empacam num trecho perto do meio e só passam vendados. O gelo ribomba e se acomoda no escuro. Alguém fincou ali uma fileira de varas de salgueiro, como os cortadores marcam gelo fino, e nenhum cortador admite que foi ele.]),
    ("O Salão Dreamland", [Metais quentes, uma pista de dança macia, suor e pó de arroz, quinhentos dançarinos num sábado. Parece a sala mais segura de Buffalo. A moça da chapelaria tem há uma semana um casaco que ninguém busca: cinza, gola de pele, ainda morno por dentro. Os músicos dizem que o velho salão já foi de uma modista da alta sociedade.]),
    ("A Casa do Guarda da Eclusa", [A viúva da eclusa vizinha jura que está sozinha por ali. Uma casca queimada ao lado da velha eclusa do Erie, vigas pretas peludas de geada, ainda cheirando a carvão molhado depois de trinta invernos. As comportas estão congeladas, fechadas, e mesmo assim em certas noites se abrem. No porão, alguém cavou o alicerce com as mãos nuas.]),
  ),
  objects: (
    ("O Cloche Vermelho", [Feltro macio, vermelho profundo, morno mesmo depois de uma noite na neve, como se alguém tivesse acabado de tirá-lo. Fino demais para a neta de contrabandistas: há uma etiqueta de Paris sob a fita. O forro foi trocado há pouco por seda preta, por mão de mestre. Uma modista da Main Street diz que o feltro foi cortado de um chapéu de noite muito mais velho.]),
    ("A Bolsa do Dinheiro", [Apareceu vazia num monte de neve no atalho, com a alça cortada a dentadas e o couro esmagado de um lado, como se apertado por algo mais largo que uma mão. Dentro: um lenço limpo, um vidro de xarope para tosse com rótulo de médico e cheiro de pão fresco. Uma família rival ofereceu cinquenta dólares por ela, e não explica por quê.]),
    ("O Cartão de Visita", [Um cartão de cavalheiro, papel marfim encorpado, gravado "Mr. A. Fenwick", sem endereço. No verso, a lápis macio, um mapa caprichado do atalho com um ponto marcado por uma cruzinha. Toda moça do Dreamland parece ter um. Um tipógrafo da Seneca Street diz que a chapa foi gravada em Londres, antes da guerra.]),
    ("O Gancho de Gelo", [Um gancho de ferro para colher gelo, do comprimento do braço de um homem, com o cabo polido pelas mãos. A marca é de uma ferraria que fechou em 1850. A ponta foi amolada há pouco, e o cabo, reenrolado em corda alcatroada nova. Os cortadores de gelo dizem que havia dois, e que o outro afundou no gelo com o dono.]),
    ("A Placa da Eclusa", [Uma placa de bronze do tamanho de uma Bíblia de família, arrancada da casa queimada da eclusa com um pé de cabra. A marca dos pedreiros é um quadrado dentro de um arco, com uma data que faz a placa cinquenta anos mais velha que a casa. O azinhavre foi limpo de um canto só. Na Canal Street, ninguém nem pergunta quem a tirou de lá.]),
  ),
)
