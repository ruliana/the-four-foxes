// Folheto de caso: O Torneio do Recife Negro
// The Four Foxes, 1926 · português do Brasil
// Tradução de cases/the-tournament-at-black-reef.typ: mudou lá, mude aqui.

#import "../../_case-template.typ": case-leaflet
#import "_powers.typ": *

#show: case-leaflet.with(
  lang: "pt",

  accent:      rgb("7a5a42"),
  dark-accent: rgb("553b2a"),
  dim:         rgb("6a625b"),
  footer-dim:  rgb("746c65"),
  text-col:    rgb("241c18"),

  // ── Capa ─────────────────────────────────────────────────────────────────
  title:       ("O Torneio", "do Recife Negro"),
  tagline:     ["Convites, lutas à beira do penhasco, livros-caixa escondidos e uma casa numa ilha onde cada hóspede está sendo julgado."],
  summary:     [Um célebre patrono do esporte convida quarenta hóspedes para um torneio de luta em sua ilha, além das rotas dos navios. As lutas são de verdade. A lista de convidados faz menos sentido quanto mais se olha para ela. Um hóspede já está morto na casa de barcos, ninguém admite tê-lo conhecido, e a lancha de volta só sai no domingo.],
  use-when:    [Use para perigo com estilo, bravura física e um círculo fechado em que todos têm um segundo motivo para estar ali.],

  // ── Aba: outras sementes ─────────────────────────────────────────────────
  seeds-intro: [Três fichas começam um caso. Escolha outras três, e a mesma ilha esconde outra presa.],
  seeds: (
    ("Semente do Torneio", [O Boxeador Veterano + A Arena do Penhasco + O Convite Esmaltado. Uma competição, uma missão oculta e hóspedes que nem sempre vieram pelas lutas. Um Fox talvez precise lutar.]),
    ("Semente da Espionagem", [A Cantora da Casa + A Sala do Telégrafo + O Livro das Contas de Seda. Sinais, senhas e passos silenciosos por uma casa que finge ser apenas luxuosa. Ninguém é quem o convite diz.]),
    ("Semente do Submundo", [O Piloto do Porto + O Cadáver na Casa de Barcos + A Bengala do Dragão. Um caso mais sujo, de rotas de contrabando, lanchas de suprimento e dívidas cobradas sob o luar tropical.]),
  ),
  crossovers: (
    ("O Consórcio do Recife Negro", [Nasce aqui; também em _Trovão sobre a Pell Street_ e _A Arca sob a Areia_.]),
    ("A Corte da Tempestade", [De _Trovão sobre a Pell Street_; também em _A Máquina sob a Maré Negra_.]),
    ("O Bureau Estrangeiro do Oculto", [De _A Arca sob a Areia_; também em _Os Homens de Vidro da Galeria Bleak_.]),
  ),

  // ── Premissa ─────────────────────────────────────────────────────────────
  premise: [O Recife Negro é uma propriedade fortificada numa ilha, a duas horas da boca do porto. Toda primavera, o dono promove um torneio de luta e convida boxeadores, jogadores, oficiais, herdeiras e jornalistas. As lutas são de verdade. Entre uma luta e outra, hóspedes escapam para salas laterais, galpões de lanchas e galerias trancadas, e voltam mais ricos, mais pobres ou muito calados. Ninguém jamais recusa um segundo convite, e ninguém diz por quê.],
  tone: (
    [Maresia em pedra polida, paletós de seda sobre costelas roxas, gramofone em corredores úmidos e aplausos que soam como vigilância.],
    [Hospitalidade elegante na frente; atrás de cada cortina, uma segunda conversa.],
  ),
  events: (
    ("A Exibição de Abertura", [Lanternas em volta do ringue, bookmakers de terno branco, champanhe. Na primeira luta, um dos homens do próprio anfitrião recebe, em voz alta, a ordem de perder. Recusa. É carregado para fora, e dizem ao público que ele escorregou.]),
    ("O Cadáver na Casa de Barcos", [O corpo de um hóspede escondido entre tambores de combustível e botes, achado uma hora antes de a maré levá-lo. Os nós dos dedos não têm marca, os sapatos de gala estão nos pés trocados, e o convite sumiu.]),
    ("A Revista da Meia-Noite", [Venezianas fechadas, luzes baixas, guardas virando a ala dos hóspedes do avesso, quarto a quarto, enquanto os hóspedes esperam no corredor em roupa de dormir. O anfitrião pede desculpas com charme. Ninguém diz o que sumiu.]),
    ("O Telégrafo se Cala", [Às duas e dez, a ilha para de transmitir. Encontram o operador trancado por fora, ileso, com o livro de códigos queimado no fogareiro e as mãos pretas de tinta.]),
    ("A Noite do Tufão", [Uma tempestade fecha a ilha; nenhuma lancha consegue atravessar. Um raio cai no mastro da arena três vezes em uma hora. De manhã, um dos lutadores anda diferente, fala diferente e vence todas as lutas.]),
  ),
  powers: (black-reef-syndicate, storm-court, foreign-occult-bureau),

  // ── Pessoas · Lugares · Objetos ──────────────────────────────────────────
  people: (
    ("O Anfitrião da Ilha", [Lucien Vane: smoking impecável, cabelo laqueado, mãos corteses e a imobilidade sorridente de quem já mandou espancar gente por menos que tédio. Lembra o nome de cada hóspede e as dívidas de cada um. Quer o torneio no horário. Os hóspedes trocam quatro histórias de como ele fez fortuna, e foi ele quem começou as quatro. Ninguém jamais o fotografou.]),
    ("O Boxeador Veterano", [Joe "Saint" Malloy, o "Santo": nariz quebrado, modos formais, abotoaduras baratas bem polidas, ombros meio erguidos até em repouso. Trinta e oito anos, e mais um ano bom pela frente. O prêmio dá para comprar uma oficina em Newark, e ele já escolheu a cor da pintura. Outra pessoa pagou sua passagem até a ilha, e ele empalidece quando lhe desejam sorte.]),
    ("A Cantora da Casa", [Celeste Arden: vestido de cetim, piteira, uma voz macia o bastante para esconder o quanto ela percebe. Canta toda noite no pátio das orquídeas e vê cada entrada. Anda perguntando, como quem não quer nada, quanto custa sair da ilha. Sempre pergunta o preço para dois.]),
    ("O Piloto do Porto", [Manny Ortega: queimado de sol, boné baixo, palmas marcadas de corda, a cara desconfiada de quem sabe exatamente quantas lanchas armadas servem a ilha. Traz os hóspedes e leva carga de volta. Quer sair vivo do contrato. Quando perguntam da carga, dá o peso, até o último quilo, e acende um cigarro.]),
    ("A Mulher de Luvas Brancas", [Ingrid Sorensen: linho bem cortado, batom cuidadoso, um andar mais de quartel que de elegância. Parece a secretária do anfitrião até as portas precisarem se fechar, e dá ordens aos guardas numa língua que os hóspedes não falam. Um documento sumiu, e achá-lo sem alarde parece ser todo o seu trabalho esta semana. Escreve dois relatórios por noite, e o anfitrião recebe um.]),
  ),
  places: (
    ("A Arena do Penhasco", [Um ringue sob lona branca na beira do penhasco: brilho do mar, cordas duras de sal, plateia perto o bastante para sentir o cheiro de sangue. Bookmakers de terno branco percorrem as arquibancadas. Do outro lado do ringue, um camarote de venezianas fechadas deixa alguém ver todas as lutas sem ser visto.]),
    ("O Pátio das Orquídeas", [Luz de lanterna em pedra molhada, orquídeas podadas, alto-falantes escondidos para a música e criados se movendo em silêncio no escuro perfumado. É onde os hóspedes bebem e os negócios são fechados. A fonte é funda, e as carpas dela não comem só pão.]),
    ("A Ala dos Hóspedes", [Ventiladores de teto, baús de viagem, escrivaninhas trancadas e janelas feitas para a vista, não para a fuga. Luxuosa, provisória e vigiada. As paredes são mais finas do que parecem. Cada quarto tem uma campainha para chamar um criado, e todos os fios vão dar na mesma salinha.]),
    ("A Sala do Telégrafo", [Bobinas, válvulas, lampadinhas verdes e livros de código: o telégrafo sem fio da ilha, numa torre de pedra acima da casa. O operador nunca sai; come à mesa de trabalho e dorme num catre. Toda mensagem que deixa a ilha passa por ele. Faltam páginas em seu registro, arrancadas com capricho.]),
    ("A Casa de Barcos", [Latas de combustível, tábuas úmidas, redes de pesca e lanchas batendo de leve na água preta. A única entrada e saída da ilha, trancada à noite. O cheiro de óleo não esconde de todo um outro. Nos fundos, uma porta dá para uma escada talhada no penhasco, que desce.]),
  ),
  objects: (
    ("O Convite Esmaltado", [Um cartão creme e pesado, com borda de esmalte preto e um recife em relevo, cheirando a tabaco e maresia. Cada um é numerado à mão. O 17 deste foi mudado para 11 com uma pena cuidadosa. Só com um cartão desses se passa pelo guarda da casa de barcos.]),
    ("A Bengala do Dragão", [Uma bengala de ratã de Malaca com ponta de prata e punho entalhado em cabeça de dragão, gasto onde o polegar descansa. Pesa mais na ponta do que deveria. A marca de um joalheiro por dentro do anel leva a uma loja de Xangai que pegou fogo em 1921.]),
    ("O Livro das Contas de Seda", [Um livro-caixa estreito, encadernado em seda vermelha: nomes em cifra, somas em números claros e colunas inteiras numa segunda letra, mais secreta. Vários nomes estão riscados de preto. Três hóspedes na ilha neste fim de semana estão nele, e um deles sabe.]),
    ("As Luvas com Peso", [Bandagens de couro macio costuradas sobre bolsinhos de chumbo miúdo, flexíveis o bastante para passar na inspeção até acertarem alguém. A costura é nova; o couro é velho e manchado de escuro. Por dentro de um dos punhos há uma etiqueta da lavanderia da própria ilha.]),
    ("A Sineta de Prata", [Uma sineta de prata que cabe na palma da mão, com cabo de madeira preta e um som tão fino e nítido que parece particular até numa sala cheia. Todo criado para quando a ouve. O badalo foi trocado por um de ouro, e o contraste da prata, lixado.]),
  ),
)
