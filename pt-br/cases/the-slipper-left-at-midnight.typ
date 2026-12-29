// Folheto de caso: O Sapatinho Deixado à Meia-Noite
// The Four Foxes, 1926 · português do Brasil
// Tradução de cases/the-slipper-left-at-midnight.typ: mudou lá, mude aqui.

#import "../../_case-template.typ": case-leaflet
#import "_powers.typ": *

#show: case-leaflet.with(
  lang: "pt",

  accent:      rgb("4b5a88"),
  dark-accent: rgb("323f66"),
  dim:         rgb("60646f"),
  footer-dim:  rgb("6c707c"),
  text-col:    rgb("1a1b22"),

  // ── Capa ─────────────────────────────────────────────────────────────────
  title:       ("O Sapatinho Deixado", "à Meia-Noite"),
  tagline:     ["Contas de vidro, uma limusine emprestada, um salão de baile num terraço e um sapato que não serve em absolutamente ninguém."],
  summary:     [Uma moça que ninguém conhece entra num baile de Ano-Novo no terraço de um hotel, dança só com o rapaz mais rico de Istambul e foge à primeira badalada da meia-noite. Deixa um sapatinho de vidro na escada. Ele jurou se casar com aquela em quem o sapato servir. Metade da cidade está na fila para experimentá-lo, e alguém já está usando o rosto dela.],
  use-when:    [Use para alta sociedade, salões de baile e cozinhas, uma busca frenética pela cidade e gente que empalidece quando um relógio bate.],

  // ── Aba: outras sementes ─────────────────────────────────────────────────
  seeds-intro: [Quaisquer três fichas começam um caso. Outras três, outro mistério.],
  seeds: (
    ("Semente do Baile", [O Herdeiro + O Terraço das Estrelas + O Sapatinho de Vidro. Uma corrida por Istambul atrás da moça do baile, contra a imprensa e uma multidão de impostoras.]),
    ("Semente da Cozinha", [A Criada da Copa + A Casa Tremont + O Cartão de Baile. Um caso doméstico de madrasta, dívidas e uma criada para quem ninguém olha, com mais a perder do que um sapato.]),
    ("Semente do Acordo", [A Modista + O Ateliê de Madame Marraine + A Chave de Relógio de Ouro. Um caso lento sobre o que foi emprestado por uma noite, e quem tem de pagar.]),
  ),
  crossovers: (
    ("A Casa da Meia-Noite", [Nasce aqui; também em _O Atalho pelo Bairro do Canal_ e _A Adormecida na Caminha_.]),
    ("A Corte da Tempestade", [De _Trovão sobre a Pell Street_; também em _O Atalho pelo Bairro do Canal_ e _A Casa que o Vento Não Derrubou_.]),
    ("O Mercado Mnemônico", [De _Os Homens de Vidro da Galeria Bleak_; também em _A Adormecida na Caminha_ e _A Casa de Açúcar no Pinhal_.]),
  ),

  // ── Premissa ─────────────────────────────────────────────────────────────
  premise: [Istambul, a primeira véspera de Ano-Novo que a República conta pelos relógios europeus. Julian Delacorte, herdeiro das lojas Delacorte de Pera, deu um baile de máscaras no Terraço das Estrelas e fez saber que ali escolheria uma esposa. Às quinze para a meia-noite chegou uma moça que ninguém conhecia, num vestido de contas de vidro. À meia-noite, fugiu. Deixou um sapatinho de vidro na escada de serviço. A limusine branca que a trouxe foi achada ao amanhecer no cais das frutas de Eminönü, queimada, cheirando a abóbora assada.],
  tone: (
    [Champanhe e ar frio num terraço, jazz de banda de hotel, cinza de carvão e sabão numa cozinha de subsolo, e os relógios da cidade, recém-acertados pela hora europeia, todos batendo um pouco fora do tempo.],
    [Glamour e um romance que toma a cidade na frente; por trás, uma noite que várias pessoas preferem não explicar.],
  ),
  events: (
    ("A Fuga da Meia-Noite", [Oitocentos convidados a veem correr à primeira badalada das doze e aplaudem, achando que é brincadeira. Um porteiro viu uma segunda mulher descer a escada de serviço atrás dela, com um embrulho do tamanho de uma caixa de sapatos. Um rastro de contas de vidro desce sete lances e para numa porta de subsolo que devia estar trancada.]),
    ("As Provas do Sapatinho", [Na loja Delacorte da Grande Rue de Péra, moças dão a volta no quarteirão para experimentar o sapatinho, enquanto câmeras rodam para os cinejornais. Não serviu em nenhuma. O cinegrafista notou o mesmo rosto atrás do ombro do herdeiro em cada rolo que filmou, e ele não é de ninguém da equipe.]),
    ("A Primeira Mrs. Delacorte", [Em 1902, o velho Mr. Delacorte se casou com uma noiva que ninguém conhecia, numa cerimônia à meia-noite, e a enterrou um ano depois. As joias dela nunca foram achadas. No jazigo da família, no cemitério latino de Feriköy, o nicho dela está vazio, e o zelador diz que ali sempre cheira a flor de laranjeira, até em janeiro.]),
    ("O Anúncio do Noivado", [No domingo, o diário Stamboul vai publicar que Julian Delacorte está noivo da moça do baile. Ninguém no jornal concorda sobre quem telefonou: um rapaz, uma velha, uma moça resfriada. A cópia datilografada que veio depois, por mensageiro, traz uma impressão de polegar em tinta prateada.]),
    ("A Batida no Carteado", [A polícia invade a tarde de bridge de Mrs. Tremont por jogo ilegal, no meio da segunda partida. Cédulas somem em mangas. Uma criada sai correndo pela porta de serviço, abaixo do nível da rua, com algo enrolado num pano de prato. Na mesa de jogo ficou uma bolsinha de noite de contas pretas, igual a mil outras, e nenhuma convidada admite que é sua.]),
  ),
  powers: (house-of-midnight, storm-court, mnemonic-market),

  // ── Pessoas · Lugares · Objetos ──────────────────────────────────────────
  people: (
    ("A Criada da Copa", [Nell Ashby tem cinza entranhada nas dobras dos dedos e cheira a carvão e sabão amarelo. Senta muito ereta, como quem foi ensinada a isso. Estremece toda vez que um relógio bate. Parece querer ser perdoada por algo que afirma não ter ficado de propósito. Já começou a mesma carta uma dúzia de vezes e nunca passou da primeira palavra.]),
    ("O Motorista", [Fyodor Ratner, refugiado russo, deve o emprego a um patrão que nunca viu e que lhe paga toda sexta, há seis anos, por envelope. Baixo, rápido, bigodes aparados em ponta; as mãos estão sempre frias e sempre ocupadas, enrolando cigarros que ele nunca fuma. Parece querer que o deixem em paz. As crianças da rua dizem que o carro velho dele vale uma fortuna para alguém em Nişantaşı, o bairro rico da colina.]),
    ("A Madrasta", [As parceiras de bridge dizem que Lavinia Tremont venderia um cavalo morto ao homem que o matou. Bela, de olhos cinzentos, com um olhar que soma o preço de tudo numa sala. Leva uma caixinha esmaltada de pílulas e esconde o que há nela. Seu único objetivo visível é um bom casamento para uma das duas filhas, qualquer bom casamento, antes que o banco tome a casa.]),
    ("O Herdeiro", [Os estivadores dizem que o pai dele ia esperar um navio toda véspera de Ano-Novo. Julian Delacorte, vinte e quatro anos, está sentado na loja da família de smoking às dez da manhã, com o sapatinho de vidro no colo feito um passarinho. A cada hora descreve de novo o rosto da moça, e a cada hora ele muda. Parece querer encontrá-la mais do que tudo.]),
    ("A Modista", [Madame Marraine está sempre medindo: uma manga, uma cintura, o pulso de um estranho, com a fita amarela que leva no pescoço. Uma mulher miúda, de preto, ereta como um alfinete de chapéu. Ao que parece, quer o fim das provas do sapatinho, já, e a cada vez dá um motivo diferente. Uma casa rival diz que seus moldes vieram de um lugar da Europa que não existe mais.]),
  ),
  places: (
    ("O Terraço das Estrelas", [O grande relógio acima do coreto não tem ponteiros, e ninguém da equipe encosta nele. Um salão de baile no topo de um hotel, bem acima do Chifre de Ouro, com um teto de vidro que desliza e se abre para as estrelas, palmeiras em vasos e uma banda de jazz que toca até as três. Quem vai é visto; as colunas sociais têm alguém em cada mesa. As moças da chapelaria dizem que ali nunca faz tanto frio quanto do lado de fora.]),
    ("A Casa Tremont", [Ainda a gás, numa alta casa de madeira em Cihangir, porque Mrs. Tremont não pagou a eletricidade. Em cima, espelhos e panos contra o pó; embaixo, a cozinha, quente e iluminada pelo fogão a carvão. A família deixou a sala às pressas depois da batida: cartas viradas para cima, cadeiras afastadas. À noite, a casa é grandiosa; de dia, os credores enxergam pelas janelas.]),
    ("O Cais das Frutas ao Amanhecer", [O velho Kemal, que vende abóbora e cebola, achou o carro. Neve suja congelada e folhas de repolho no chão, caixotes, barcos a remo e carroças, o bafo dos carregadores fumegando. A mancha onde a limusine queimou foi esfregada até brilhar no meio da imundície. O filho de Kemal, que descarrega a primeira carroça todas as manhãs, não aparece desde o dia de Ano-Novo.]),
    ("O Ateliê de Madame Marraine", [Costureiras trabalham em silêncio numa sala comprida, num andar alto perto da Grande Rue, sob uma claraboia. O ar cheira a ferro de passar, goma e algo mais doce. As mesas de corte são mais velhas que o prédio, entalhadas com datas de dois séculos atrás. Atrás dos espelhos de prova há uma sala estreita que só aparece para quem procura. Velhos alfaiates do Grande Bazar dizem que as moças de Marraine trabalhavam para os Delacorte.]),
    ("A Sala do Relógio", [A torre do relógio de Tophane, à beira da água, foi acertada pela hora europeia na véspera de Ano-Novo. Lá em cima é quente, longe do vento, e parece seguro. A porta do maquinismo está aferrolhada por dentro, e o zelador só tem chave para o lado de fora. Alguém anda dormindo no chão, junto às engrenagens: um cobertor, uma xícara. A polícia diz que uma moça perguntava como subir, na véspera de Ano-Novo.]),
  ),
  objects: (
    ("O Sapatinho de Vidro", [Existem dois, e ambos são do pé esquerdo. Vidro transparente, lapidado como uma licoreira, pesado e frio. Dentro do salto de cada um há uma etiqueta dourada: a marca de uma casa de alta-costura e um número de lote, um seguido do outro. O herdeiro tem um; o outro apareceu numa casa de penhor em Gálata. Donos de penhor dizem que quem calçar um par nunca mais vai tirá-lo.]),
    ("A Chave de Relógio de Ouro", [Lisa e pesada, morna na mão, numa fita preta curta, macia de uso. É a chave de dar corda num relógio fino, com a marca de um fabricante suíço, e não serve em nenhum relógio dos Delacorte. Foi achada na limusine queimada. A família da falecida esposa de Delacorte diz que a chave era dela e foi enterrada com ela.]),
    ("A Mascote da Limusine", [Uma figura prateada de dançarina, arrancada da tampa do radiador do carro queimado, preta de um lado e amassada no rosto. Posta numa mesa, ela gira, devagar, durante a noite, até ficar de frente para o leste. O Stamboul diz que havia duas limusines brancas na cidade naquela noite, e só uma voltou para a garagem.]),
    ("O Convite", [O nome foi recortado com tesourinha de unha, rente, deixando uma janela no cartão. Fora isso, é um quadrado rígido de cartolina branca, gravado em prata: Terraço das Estrelas, véspera de Ano-Novo, máscara obrigatória. No verso, em letra de mulher, um aviso: "Nem um minuto depois."]),
    ("O Cartão de Baile", [Um cartão de baile, para anotar quem reservou cada dança, com um lápis de prata num cordão. Todas as linhas, valsas e foxtrotes, trazem o mesmo nome, "J.D.", em onze letras diferentes. Um canto rasgado foi remendado com papel de selo. A mãe de uma debutante rival ofereceu duzentas liras por ele, sem perguntas.]),
  ),
)
