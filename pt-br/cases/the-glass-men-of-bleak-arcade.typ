// Folheto de caso: Os Homens de Vidro da Galeria Bleak
// The Four Foxes, 1926 · português do Brasil
// Tradução de cases/the-glass-men-of-bleak-arcade.typ: mudou lá, mude aqui.

#import "../../_case-template.typ": case-leaflet
#import "_powers.typ": *

#show: case-leaflet.with(
  lang: "pt",

  accent:      rgb("655b73"),
  dark-accent: rgb("453d52"),
  dim:         rgb("69636f"),
  footer-dim:  rgb("77717e"),
  text-col:    rgb("201d22"),

  // ── Capa ─────────────────────────────────────────────────────────────────
  title:       ("Os Homens de Vidro", "da Galeria Bleak"),
  tagline:     ["Trilhos de bonde molhados, memórias engarrafadas, mãos de porcelana e cinco sumidos que alguém pediu à polícia para não procurar."],
  summary:     [Cinco pessoas somem numa só noite de um laboratório trancado em Osaka. Os jornais as chamam de loucos fugidos. A firma dona do laboratório as chama de propriedade roubada, e não explica a palavra. Um homem quieto de capa de chuva já está atrás delas, e olha as mãos antes dos rostos.],
  use-when:    [Use para noir encharcado de chuva em Osaka, uma caçada humana com consciência e gente que se lembra de coisas que talvez nunca tenha vivido.],

  // ── Aba: outras sementes ─────────────────────────────────────────────────
  seeds-intro: [Quaisquer três fichas começam um caso. Outras três, outro mistério.],
  seeds: (
    ("Semente da Caçada", [O Homem da Capa de Chuva + A Galeria Bleak + O Cartão de Identidade de Celuloide. Fugitivos na chuva e um caçador no encalço. Mais cedo ou mais tarde, os Fox terão de decidir de que lado a agência está.]),
    ("Semente da Memória", [A Corista em Fuga + O Estúdio Fotográfico + O Cilindro de Memória em Cera. Um caso triste de passados roubados e amor inventado, em que a infância de alguém foi comprada em leilão e outra pessoa a quer de volta.]),
    ("Semente do Trabalho", [O Apagão no Laboratório + O Porão dos Dínamos + A Bateria Cardíaca de Rádio. Segredo industrial e trabalhadores descartáveis. O que acontecia lá embaixo à noite, e quem assinava?]),
  ),
  crossovers: (
    ("O Mercado Mnemônico", [Nasce aqui; também em _A Arca sob a Areia_, _A Máquina sob a Maré Negra_ e em _O Longo Inverno_.]),
    ("O Bureau Estrangeiro do Oculto", [De _A Arca sob a Areia_; também em _O Torneio do Recife Negro_.]),
    ("O Coro das Profundezas", [De _A Máquina sob a Maré Negra_; também em _Trovão sobre a Pell Street_.]),
  ),

  // ── Premissa ─────────────────────────────────────────────────────────────
  premise: [Osaka, em 1926, é a maior cidade do Japão e a que mais cresce, toda chaminés, bondes e letreiros elétricos. Atrás de uma respeitável placa de latão no centro comercial, a firma norueguesa Halvorsen Galvanic fornece criados, enfermeiras e motoristas. Os contratos duram quatro anos e nunca são renovados, e nenhum cliente sabe dizer onde a firma acha essa gente. Na semana passada faltou luz no laboratório dela e, quando a energia voltou, cinco deles tinham sumido. A firma oferece uma fortuna para tê-los de volta, e pediu à polícia que não procurasse.],
  tone: (
    [Chuva em letreiros elétricos, pó quente de projetor, perfume em cabines de elevador, faíscas de bonde sobre poças e salas claras demais.],
    [Perseguição noir na frente; por trás, rostos e memórias que talvez não sejam de quem os usa.],
  ),
  events: (
    ("A Fuga pelo Telhado", [Uma mulher descalça corre pelo teto de vidro da galeria, na chuva, com um homem de capa atrás. A multidão embaixo acha que é uma cena de cinema e aplaude. Ela salta um vão que ninguém deveria conseguir saltar.]),
    ("O Anatomista Aberto no Hotel", [Um anatomista célebre, morto na suíte do hotel, de pijama de seda, com os instrumentos dispostos em ordem. Os bolsos foram revistados como um arquivo. De cada fotografia no quarto, recortaram o rosto.]),
    ("O Apagão no Laboratório", [Todos os dínamos do laboratório falham ao mesmo tempo, e lâmpadas violeta de emergência ardem por onze minutos. Quando a energia volta, cinco catres estão vazios, o vigia noturno está sentado muito quieto, e as gavetas, escancaradas.]),
    ("O Leilão de Memórias", [Um salão de hotel depois da meia-noite, lances erguidos por cilindros de cera de fonógrafo. O lote 14 é "Uma infância feliz, Hokkaido, com cachorro." Sai pelo preço de uma casa. Alguém na última fila está chorando.]),
    ("O Corpo na Soleira", [Um homem com dois tiros, na soleira de uma porta da Galeria Bleak. Sob a pele do pulso, onde deviam estar as veias, há fio fino de cobre. O corpo é levado antes que o necrotério possa abrir seus livros.]),
  ),
  powers: (mnemonic-market, foreign-occult-bureau, deep-choir),

  // ── Pessoas · Lugares · Objetos ──────────────────────────────────────────
  people: (
    ("O Homem da Capa de Chuva", [Morita Jōji: capa de chuva, chapéu mole, olhos insones e um revólver que mais limpa do que dispara. Ex-policial, hoje a soldo da empresa. Olha as mãos antes dos rostos. Quer que este seja o último serviço. Leva no bolso uma descrição do que procura, e ultimamente deixou de ter certeza de que saberia reconhecer.]),
    ("A Corista em Fuga", [Kurata Hanae, de um teatro de revista feminino: cachos presos, gola de raposa, um sorriso perfeito que cai assim que acha que ninguém está olhando. Lembra em detalhes perfeitos uma infância em Hokkaido, até um cachorro chamado Shiro. Precisa, segundo ela, de um médico que não faça perguntas. A chave de hotel em seu bolso não é de nenhum hotel do bairro.]),
    ("O Cirurgião de Memórias", [Dr. Ansel Varga: punhos limpos, óculos de prata, voz macia e mãos muito gentis. Chama os pacientes de clientes e o trabalho de transcrição. Quer de volta seus registros sumidos, e oferece dinheiro demais por eles. Às vezes para no meio da frase, como quem confere de quem é a lembrança que vai usar.]),
    ("O Engenheiro Magnata", [Erik Halvorsen: sapatos de verniz, luvas brancas dentro de casa, o calor de um anfitrião que acha que possuir é uma forma de amar. Seu nome está na placa de latão e em quarenta patentes. Isto precisa estar encerrado antes da reunião dos acionistas, diz ele, e olha o relógio como outros homens olham para um médico.]),
    ("O Pianista do Hotel", [Felix Arno: pulsos finos, dedos de nicotina, um smoking barato. Toca toda noite no bar do Hotel da Chuva e vigia o salão pelo espelho acima das teclas. Parece querer apenas que o deixem em paz com sua música. Suas mãos nunca tremem, e os fregueses juram que nunca o ouviram tocar uma nota errada.]),
  ),
  places: (
    ("A Galeria Bleak", [Uma galeria comercial de teto de vidro, com quatro quarteirões, que os estrangeiros chamam de Bleak, "desolada": letreiros elétricos, bancas fechadas, ladrilhos molhados, passos que ecoam duas vezes. Depois da meia-noite, é dos solitários, dos insones e de homens que vendem coisas caídas de caminhões. Todos aqui viram os fugitivos. Ninguém vai contar à polícia.]),
    ("O Estúdio Fotográfico", [Terceiro andar, em cima de uma casa de penhor: fundos pintados, lâmpadas quentes, esponjas de pó de arroz, bandejas de químicos. Uma parede tem centenas de retratos de estranhos, cada um com data e preço. Alguns rostos aparecem duas vezes, com anos de distância, em roupas diferentes, e não envelheceram.]),
    ("O Porão dos Dínamos", [Embaixo do laboratório: tijolo suado, geradores zumbindo, cabos grossos como um pulso. Um gosto de metal pousa na língua antes de as luzes piscarem. Cinco catres em fila, com correias de couro, e cada um tem um nome riscado na parte de baixo da armação.]),
    ("O Arquivo Municipal", [Gavetas de aço, panos contra o pó, abajures verdes e papel bastante para enterrar uma vida duas vezes. O funcionário é prestativo e muito lento. Registros de família, óbitos, casamentos, patentes. As pastas que os Fox querem foram retiradas na semana passada, com um nome que não está em nenhuma lista de pessoal.]),
    ("O Telhado do Hotel da Chuva", [Caixas-d'água, telhas de ardósia, a armação de um letreiro elétrico morto e os fios do bonde zumbindo logo além da mureta. Alto, escorregadio, e sem saída a não ser para baixo. Alguém anda dormindo aqui: um cobertor, uma lata vazia de pêssegos e um desenho infantil de um cachorro.]),
  ),
  objects: (
    ("O Cartão de Identidade de Celuloide", [Um cartão translúcido com letras datilografadas seladas por dentro: um nome, um número de série, uma data de fabricação e um vencimento. Morno nas bordas e flexível demais, parece errado entre os dedos. A fotografia é de um estranho. O número de série foi raspado e escrito de novo à mão.]),
    ("O Cilindro de Memória em Cera", [Um cilindro marrom de fonógrafo embrulhado em papel de seda, de leve perfume, com uma impressão digital funda numa das pontas, de antes de a cera esfriar. Uma etiqueta em letra caprichada diz "Verão, 1911. Lago. Mamãe." Num fonógrafo comum, só toca chuva.]),
    ("A Bateria Cardíaca de Rádio", [Uma cápsula de metal do tamanho de um ovo de galinha, com nervuras para segurar, tiquetaqueando baixinho. Por uma fenda, uma luz azul-esverdeada pulsa mais ou menos uma vez por segundo. Está morna, e esquentando. Um relojoeiro diria que o tique-taque está ficando mais lento. Um médico mandaria largar isso.]),
    ("O Olho de Vidro com Íris", [Um olho de vidro soprado com um diafragma de latão aninhado na pupila, lindo e claramente fabricado. O diafragma ainda abre e fecha sozinho, devagar, como se ajustasse à luz. A marca do fabricante, atrás, é um H minúsculo dentro de um círculo.]),
    ("A Mão de Porcelana Inacabada", [Dedos de cerâmica clara num pulso de arame, em tamanho natural, lisos em toda parte, menos num polegar deixado bruto, com marcas de ferramenta. Uma etiqueta a lápis no pulso diz "Para L. Não terminar." As impressões digitais dos outros quatro dedos são perfeitas, e são de alguém real.]),
  ),
)
