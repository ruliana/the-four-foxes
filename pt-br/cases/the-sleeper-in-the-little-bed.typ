// Folheto de caso: A Adormecida na Caminha
// The Four Foxes, 1926 · português do Brasil
// Tradução de cases/the-sleeper-in-the-little-bed.typ: mudou lá, mude aqui.

#import "../../_case-template.typ": case-leaflet
#import "_powers.typ": *

#show: case-leaflet.with(
  lang: "pt",

  accent:      rgb("88702a"),
  dark-accent: rgb("5e4c1a"),
  dim:         rgb("6a6555"),
  footer-dim:  rgb("767060"),
  text-col:    rgb("221d14"),

  // ── Capa ─────────────────────────────────────────────────────────────────
  title:       ("A Adormecida", "na Caminha"),
  tagline:     ["Três tigelas, uma cadeira quebrada, uma estranha de cabelo dourado dormindo lá em cima, e nenhuma lembrança na cabeça dela."],
  summary:     [Uma família volta de um passeio de inverno e encontra o mingau comido, uma cadeira quebrada e uma moça de cabelo dourado dormindo na cama do filho. Ela não se lembra de nada, nem do próprio nome. Ao anoitecer, três famílias a querem de volta, e não há duas que descrevam a mesma moça.],
  use-when:    [Use para uma datcha isolada pela neve, do outro lado do rio em Harbin, um nome perdido e gente educada contando mentiras enormes durante o chá. Jogue devagar e de perto, e então escancare.],

  // ── Aba: outras sementes ─────────────────────────────────────────────────
  seeds-intro: [Quaisquer três fichas começam um caso. Outras três, outro mistério.],
  seeds: (
    ("Semente da Casa", [A Adormecida + O Quarto do Menino na Casa Ursell + As Três Tigelas de Mingau. Quem é ela? Um mistério numa casa cercada de neve, em que toda resposta que alguém oferece é uma mentira que o ajuda.]),
    ("Semente da Reivindicação", [A Mãe da Alta Sociedade + O Hotel da Ferrovia + A Audiência com o Juiz. Três famílias reivindicam uma moça: um caso de testamentos, impostores e uma mãe que talvez queira a filha errada.]),
    ("Semente da Memória", [O Mercado Mnemônico + O Salão da Memória + O Frasco Azul de Remédio. Para onde vai uma lembrança que se perde, e quanto ela vale para outra pessoa.]),
  ),
  crossovers: (
    ("O Mercado Mnemônico", [De _Os Homens de Vidro da Galeria Bleak_; também em _O Sapatinho Deixado à Meia-Noite_ e _A Casa de Açúcar no Pinhal_.]),
    ("A Casa da Meia-Noite", [De _O Sapatinho Deixado à Meia-Noite_; também em _O Atalho pelo Bairro do Canal_.]),
    ("A Sociedade dos Enjeitados", [De _A Casa de Açúcar no Pinhal_; também em _A Casa que o Vento Não Derrubou_.]),
  ),

  // ── Premissa ─────────────────────────────────────────────────────────────
  premise: [Harbin, Manchúria: uma cidade ferroviária chinesa de exilados russos, onde o rio Sungari congela a ponto de se cruzar de caminhão. A Casa Ursell fica entre as datchas de verão da outra margem, construída com a fortuna de um linimento, uma pomada que promete curar tudo. Numa manhã de janeiro, os Ursell saíram por meia hora enquanto o mingau esfriava. Voltaram para uma porta aberta, uma tigela vazia, uma cadeira quebrada e uma estranha dormindo na cama do filho. Ela acordou educada, assustada e vazia. Desde então, três famílias telefonaram para reivindicá-la. Um juiz do distrito decide na segunda-feira.],
  tone: (
    [Flores de geada nas janelas, mingau de trigo-sarraceno e um samovar chiando, fogo de carvão, linho engomado e neve tão funda que a casa range.],
    [Uma comédia de costumes na frente; por trás, uma moça que não se lembra de nada e gente demais que se lembra dela.],
  ),
  events: (
    ("O Café da Manhã que Esfriou", [Três tigelas na mesa, uma raspada; uma cadeirinha em pedaços junto ao fogo; uma estranha dormindo lá em cima. Na hora do almoço, a margem das datchas já decidiu que ela é cúmplice de um ladrão, e que o ladrão ainda anda por ali. No capacho, ninguém olhou direito ainda a marca de um sapato feminino de salto, em algo vermelho-escuro.]),
    ("Os Três Telefonemas", [A telefonista do distrito passa três chamadas para a Casa Ursell numa só noite, cada uma reivindicando a moça. A terceira cai no meio da frase: ela ouve um apito de trem e um homem dizer "Ela levou aquilo com ela." Então a telefonista larga a mesa, sai para a neve e não volta.]),
    ("A Fuga do Khingan", [Há três invernos, uma paciente saiu do sanatório de tuberculosos do Khingan, pela linha do trem, de camisola, para dentro de uma nevasca, e nunca foi encontrada. Naquela mesma noite, o quarto dela foi esvaziado até o estrado, e levaram o estrado. Ninguém viu. As enfermeiras da noite dizem que ainda ouvem uma melodia naquele corredor, bem fraca, quando o vento cai.]),
    ("A Audiência com o Juiz", [Na segunda-feira, o juiz do distrito decide a quem a moça pertence. Três famílias entraram com pedido. Um quarto maço de papéis chegou pelo correio hoje cedo, sem assinatura, com uma mecha de cabelo dourado num papel de seda. O escrivão só viu de costas o homem que o postou, e jura que ele levava uma caixa de chapéu.]),
    ("A Sonâmbula", [Toda noite, a moça anda pela casa dormindo e experimenta cada cama. Mr. Ursell armou uma câmera com flash no patamar. As chapas a mostram com nitidez, e em duas delas há um segundo vulto no fim do corredor, de costas. Toda manhã há pegadas molhadas na escada dos fundos, maiores que as dela, só subindo.]),
  ),
  powers: (mnemonic-market, house-of-midnight, foundling-society),

  // ── Pessoas · Lugares · Objetos ──────────────────────────────────────────
  people: (
    ("A Adormecida", [Olhos cinzentos que acham cada porta de uma sala, cabelo dourado curto e mal cortado, como se no escuro. Diz que se chama "Miss Smith" e fica vermelha. Educada, faminta, com medo de espelhos. Parece querer apenas que lhe digam quem é, e acredita em quem tentou por último. Mente, mal, sobre a cicatriz branca e fina em volta do pulso.]),
    ("Mr. Ursell", [Há vinte anos, Otto Ursell paga uma conta no dia primeiro de cada mês e nunca disse a quem. Um homem enorme e lento, que se curva para passar pelas portas e se senta como quem pede desculpas à cadeira; lutava com um urso duas vezes por noite num circo de Moscou antes de a guerra e o linimento o enriquecerem. Parece querer que o deixem em paz, e que a moça vá embora, com delicadeza.]),
    ("Mrs. Ursell", [A cozinheira diz que Margit Ursell não dorme desde que a moça chegou. Leva as chaves da casa numa corrente à cintura e, no bolso do avental, uma carta dobrada, que toca como quem cutuca um dente dolorido. Parece querer sair da margem das datchas e voltar à cidade. Donos de penhor de Harbin dizem que ela trabalhou para uma modista em Xangai.]),
    ("A Mãe da Alta Sociedade", [A princesa Natalia Volskaya, refugiada de Petrogrado, enxuga os olhos com um lenço que está sempre seco. Chegou às onze da manhã com um manto de noite de arminho e os últimos diamantes, e diz a todos, sem que perguntem, que a filha sempre foi "uma menina difícil". Parece querer a filha de volta, e quer muito acertar as contas com quem a levou.]),
    ("O Menino Ursell", [Misha Ursell, nove anos, cheira a hortelã e luvas molhadas e tem um medo da moça que não consegue esconder; sai de qualquer cômodo em que ela entra. A cama era dele. Parece querer ser perdoado por alguma coisa: vive dizendo que a porta dos fundos não foi culpa sua. Tem um dólar de prata chinês, novo, que enfia na boca quando alguém olha.]),
  ),
  places: (
    ("O Quarto do Menino na Casa Ursell", [Correntes de papel do Natal ainda enfeitam o teto, e já há um bolo de aniversário encomendado para domingo. Uma cama pequena sob o beiral, com as cobertas viradas; um forte de brinquedo; um fogo de carvão. Uma tábua perto da janela range, e só aquela. Um fabricante rival de linimento diz que a casa foi construída com as plantas dele. A janela está trancada por fora, no segundo andar.]),
    ("O Hotel da Ferrovia", [Há duas chaves no gancho doze, e o livro mostra o quarto alugado uma vez só. O hotel junto à estação de Harbin cheira a fumaça de carvão e café fervido, e depois da meia-noite se enche de mercadores de peles, vendedores e gente mais quieta. O quarto doze foi deixado às pressas: uma meia, um horário de trens, a cama intacta. As crianças do pátio dizem que quem dorme ali tem pesadelos.]),
    ("O Sanatório do Khingan", [O frio vem primeiro: todas as janelas abertas para o ar das montanhas do Khingan, pacientes sob mantas de pele em longas varandas, tossindo baixinho. Os médicos são gentis e muito ocupados. Os pássaros não fazem ninho na ala leste, e um jornal diz que um carro fúnebre subiu o morro duas vezes na semana passada. No corredor do terceiro andar, uma porta foi coberta com papel de parede.]),
    ("O Salão da Memória", [Madame Rosalind, de jaleco lilás, o mantém como salão de beleza na rua Kitaiskaya, a grande avenida de Harbin: ondas a ferro quente, manicure e "tratamentos repousantes" numa sala de cortina nos fundos. Luz elétrica forte, vapor perfumado, tinta fresca sobre uma placa antiga. As mulheres da cidade vão; os homens não põem o pé lá dentro. Os barqueiros dizem que antes eram dois salões, um em cada margem.]),
    ("A Feira de Gelo do Sungari", [Banda de música, castanhas assadas, patins raspando no gelo duro e um halterofilista que ergue um pônei por uma moedinha. Metade de Harbin, russos e chineses, está no rio, barulhenta e áspera de frio. No meio, alguém serrou no gelo um buraco quadrado, perfeito, e o cercou com corda, e ninguém fala dele nem patina por perto.]),
  ),
  objects: (
    ("As Três Tigelas de Mingau", [Três tigelas azuis, grande, média e pequena, de um esmalte que um homem de museu data de 1750. Isso é impossível: os Ursell as compraram novas no Natal. Dentro de cada borda há um nome pintado, e o nome na tigela pequena não é Misha. A cozinheira se recusa a lavá-las e avisou as criadas que nunca comam nelas.]),
    ("A Caixa de Música", [Nogueira fria, lisa de tanto manuseio, com uma tampa que não para fechada. Dentro, um pente e um cilindro de latão com a marca de um fabricante de Genebra, tocando meia valsa. Toca sozinha à noite, nunca a segunda metade. O moço de recados apostou um dólar com o lacaio que ela toca mais alto quando a moça está na sala.]),
    ("A Cadeirinha", [A cadeira do menino já foi consertada antes: pinos novos, cola nova, uma rachadura antiga presa com arame. Agora está em cinco pedaços. Um marceneiro da cidade examina as pernas lascadas e diz, sem rodeios, que uma moça magra jamais a quebraria desse jeito. Algo muito mais pesado se sentou nela.]),
    ("O Frasco Azul de Remédio", [Um frasquinho de vidro azul-cobalto com tampa de vidro, achado sob o travesseiro em que a moça acordou, ainda morno e cheirando a cravo-da-índia. O rótulo foi tirado com água, e o código do farmacêutico, raspado da base. Está vazio. A família de um paciente morto no Khingan diz que um frasco assim vale mais do que a casa onde foi achado.]),
    ("A Cautela de Penhor", [Alguém escreveu "Não resgatar" atravessado numa cautela de penhor, em tinta marrom, com letra caprichada de colégio de freiras. É do lote 1189, empenhado numa loja de Fujiadian, o bairro chinês, por onze dólares de prata, e estava costurada na barra da roupa da moça. Um jornal já noticiou que o dono da loja trabalhou para uma casa da alta sociedade em Xangai.]),
  ),
)
