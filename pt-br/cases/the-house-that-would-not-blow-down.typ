// Folheto de caso: A Casa que o Vento Não Derrubou
// The Four Foxes, 1926 · português do Brasil
// Tradução de cases/the-house-that-would-not-blow-down.typ: mudou lá, mude aqui.

#import "../../_case-template.typ": case-leaflet
#import "_powers.typ": *

#show: case-leaflet.with(
  lang: "pt",

  accent:      rgb("66683a"),
  dark-accent: rgb("464828"),
  dim:         rgb("66665c"),
  footer-dim:  rgb("727266"),
  text-col:    rgb("1f1e17"),

  // ── Capa ─────────────────────────────────────────────────────────────────
  title:       ("A Casa que o Vento", "Não Derrubou"),
  tagline:     ["Gesso, madeira, tijolo, um vendaval rancoroso e três irmãos que não abrem a porta."],
  summary:     [Um vendaval de inverno arrasa duas casas-modelo num loteamento pela metade e deixa de pé todas as outras da rua. Os três irmãos que as construíram se trancaram na terceira, a de tijolo. Toda noite, algo bate à porta e pede, com muita sensatez, para entrar.],
  use-when:    [Use para um cerco, um golpe imobiliário, uma família que não conta seus segredos a gente de fora e um clima que toma partido. Os Fox também são uma família de irmãos; deixe as duas famílias se olharem. Bom primeiro caso: abre com uma pergunta clara, e quase tudo acontece numa rua só.],

  // ── Aba: outras sementes ─────────────────────────────────────────────────
  seeds-intro: [Quaisquer três fichas começam um caso. Outras três, outro mistério.],
  seeds: (
    ("Semente do Cerco", [O Irmão Mais Velho + A Casa de Tijolo + As Batidas na Casa de Tijolo. Um cerco noturno no subúrbio: quem está batendo, e por que os irmãos têm tanta certeza de que a porta não pode se abrir?]),
    ("Semente do Golpe", [O Irmão do Meio + O Pavilhão de Vendas + A Planta do Loteamento. Uma fraude imobiliária: lotes vendidos duas vezes, um bairro que existe quase só no papel e um vendaval que veio em hora muito conveniente.]),
    ("Semente do Enjeitado", [A Diretora + O Lar St. Hubert para Enjeitados + A Prenda do Enjeitado. Um caso lento sobre um incêndio antigo, um quarto menino e uma caridade que mantém os livros em perfeita ordem.]),
  ),
  crossovers: (
    ("A Loja da Pedra Angular", [Nasce aqui; também em _O Atalho pelo Bairro do Canal_ e _A Casa de Açúcar no Pinhal_.]),
    ("A Sociedade dos Enjeitados", [De _A Casa de Açúcar no Pinhal_; também em _A Adormecida na Caminha_.]),
    ("A Corte da Tempestade", [De _Trovão sobre a Pell Street_; também em _O Atalho pelo Bairro do Canal_ e _O Sapatinho Deixado à Meia-Noite_.]),
  ),

  // ── Premissa ─────────────────────────────────────────────────────────────
  premise: [Seabright Gardens é um bairro vendido no mapa: quarenta lotes na costa sul de Long Island, seis casas prontas, uma tenda listrada de vendas e banda de música aos domingos. Três irmãos, criados num lar para enjeitados, bebês abandonados, puseram tudo o que tinham em três casas-modelo na Juniper Lane. Em janeiro, um vendaval veio do Atlântico e derrubou a de gesso e a de madeira em menos de um minuto. A de tijolo ficou de pé. Os irmãos entraram nela e passaram o ferrolho.],
  tone: (
    [Areia molhada e pó de cal, madeira crua, bandeirolas estalando no vento salgado, fumaça de carvão e uma chaminé que nunca para de puxar.],
    [Uma comédia ágil de vendedores e irmãos na frente; por trás, uma velha dívida uivando à porta.],
  ),
  events: (
    ("O Vendaval na Juniper Lane", [As chapas de vidro de um fotógrafo de vendas mostram tudo: duas casas se desfazendo como papel num vento que mal mexe as bandeirolas ao lado. Uma chapa mostra um vulto parado na rua, de frente para as casas, borrado demais para se reconhecer. Algo pesado foi arrastado dos escombros de madeira antes de a polícia chegar; as marcas vão até a rua e param.]),
    ("As Batidas na Casa de Tijolo", [Toda noite, às dez, há três batidas na casa de tijolo e uma voz agradável pedindo para sair do frio. Os irmãos respondem através da porta e nunca abrem. Cada vizinho jura ter ouvido uma voz diferente. De manhã, a neve no degrau está lisa, e a aldrava, morna.]),
    ("O Incêndio do Orfanato em 1909", [O Lar St. Hubert para Enjeitados queimou numa noite de vento em 1909. Os jornais chamaram três meninos de heróis por carregarem os pequenos para fora. O porteiro da noite, antes de deixar a cidade, jurou ter visto quatro meninos voltarem para dentro. O livro de admissões daquele ano nunca foi achado nas cinzas.]),
    ("O Leilão Interrompido", [O leilão forçado dos dois lotes arrasados, conduzido pelo xerife, mal começou quando um comprador cai no chão do pavilhão, tossindo pó de tijolo. A polícia esvazia a tenda. Depois, falta dinheiro no caixa, e falta uma escritura. O último comprador de quem alguém se lembra era um homem de casaco cor de camelo, o que descreve metade dos presentes.]),
    ("Alerta de Tempestade para Sábado", [O serviço de meteorologia hasteou bandeiras de alerta para a noite de sábado. O ajudante de um topógrafo voltou correndo das dunas jurando que as nuvens já giravam num anel lento, bem em cima da Juniper Lane, e que o vento cheirava a fósforo riscado. O escritório de vendas chamou todos os compradores para assinar antes do fim de semana.]),
  ),
  powers: (cornerstone-lodge, foundling-society, storm-court),

  // ── Pessoas · Lugares · Objetos ──────────────────────────────────────────
  people: (
    ("O Irmão Mais Velho", [Walter Pruett, pedreiro, antebraços marcados de branco por queimaduras de cal, mãos firmes como um nível. Fala pela fresta do correio, devagar, escolhendo cada palavra, e não cruza a própria soleira há nove dias. Proteger os irmãos e a casa, nessa ordem, parece ser tudo o que quer. O que quer que guarde no porão, ele desce para conferir de hora em hora.]),
    ("O Irmão do Meio", [Os vendedores do pavilhão chamam Harold Pruett de "Professor": terno de tweed e pincenê num canteiro de obras, plantas debaixo do braço, nunca um pingo de lama. Só parece querer que o banco o leve a sério; cita taxas de juros a quem não perguntou. Deve dinheiro no condado inteiro, e numa das promissórias a assinatura do irmão não é do irmão.]),
    ("O Irmão Mais Novo", [Eddie Pruett, gesseiro, assobia baixinho cada minuto em que está acordado e só para quando o vento aumenta. Senta curvado para a frente, pronto para correr. Diz a todos, sem que perguntem, que o vendaval não foi culpa de ninguém. Parece querer terminar uma quarta casa, no lote da esquina, antes da primavera. Quando perguntam para quem é, assobia mais alto.]),
    ("O Empreiteiro de Demolição", [Conrad Vauss vive perguntando qual dos três irmãos é o mais velho. Um homem grande, de fala mansa e gola de pele, sempre com um pequeno fole de lareira em latão, que sopra no charuto para mantê-lo aceso. Limpa lotes arruinados para as seguradoras. Parece querer mais uma olhada na casa de tijolo, de pé, antes que ela caia.]),
    ("A Diretora", [Mrs. Agatha Lindqvist tem medo de vento, e dá para ver: estremece com uma porta que bate, uma cortina que sobe. Cheira a sabão fenicado e pastilha de violeta. Diretora do St. Hubert há trinta anos, criou os Pruett e os chama de "meus três". Parece querer o perdão de um deles. As senhoras da paróquia dizem que a diretora era outra antes do incêndio.]),
  ),
  places: (
    ("A Casa de Tijolo", [Atrás das venezianas aferrolhadas, um fogo de carvão arde dia e noite, e da rua se sente o calor da chaminé. Bandeirolas da festa de inauguração ainda pendem na varanda. Os cômodos são novos, quadrados e quentes demais. Só quem revista o porão acha o segundo ferrolho da porta, instalado do lado do porão.]),
    ("As Ruínas da Juniper Lane", [Uma coluna de gesso está de pé, sozinha, nos destroços da primeira casa, sem sustentar nada. O ar tem gosto de cal e pinho molhado. De dia, homens do seguro, de galochas, andam e medem; de noite, luzinhas se movem entre as vigas, e todos os cães da rua latem para o mesmo canto ao mesmo tempo.]),
    ("O Pavilhão de Vendas", [Lucille Draper, a melhor vendedora, está sentada sob a lona listrada, sem sapatos, com café frio em três xícaras. A tenda foi abandonada às pressas depois do leilão: partituras da banda, uma cadeira quebrada, um gramofone ainda no pedestal. Há duas plantas do loteamento presas no painel, e elas não batem. Os operários não pisam lá dentro.]),
    ("O Lar St. Hubert para Enjeitados", [Reconstruído em tijolo cinza no Flatbush, cheira a desinfetante e repolho cozido, e o piso brilha. Quarenta crianças comem num silêncio de igreja. No saguão, um cavalo de balanço se mexe um pouco, embora nenhuma criança possa chegar perto. Na placa do incêndio de 1909, um nome foi raspado a cinzel, e todas passam por ela todo dia.]),
    ("O Salão da Loja", [A placa com o quadrado e o arco, em cima da loja de ferragens, range no vento como algo enferrujado sendo arrancado aos poucos. No andar de cima, atrás de uma porta forrada de feltro verde que não deixa passar som, mesas compridas, piso de ladrilho e um avental de maçom dobrado numa cadeira, ainda morno. Alguém esteve aqui há menos de uma hora. A família de um maçom morto diz que as cadeiras desta sala valem mais que o prédio.]),
  ),
  objects: (
    ("A Lata da Pedra Angular", [A tampa está soldada e gravada com quatro pares de iniciais. O quarto foi riscado com um prego. É uma lata de pedra angular, do tamanho de uma caixa de charutos, feita para ser selada num alicerce e nunca mais vista. Algo lá dentro desliza quando ela se inclina. Na Juniper Lane, os operários apostam uma semana de salário que ninguém a abre.]),
    ("O Fole de Latão", [Um fole de lareira em latão e couro preto, polido pelo longo uso. Cães latem para ele; cavalos se afastam de lado. O nome de um navio está gravado no bico, e o couro já foi trocado mais de uma vez. Donos de penhor dizem que um fole idêntico apareceu depois que outra casa foi derrubada pelo vento, em outra cidade, anos atrás.]),
    ("A Planta do Loteamento", [Lucille Draper diz que esta planta vale quinhentos dólares para o comprador certo e nada para qualquer outro. O traçado de Seabright Gardens feito por um topógrafo, com um metro de comprimento, a nanquim sobre linho, com o carimbo de uma firma do Brooklyn. O lote 3 da Juniper Lane foi queimado com um cigarro até virar buraco, e a cinza, limpa com cuidado.]),
    ("O Caldeirão da Chaminé", [Tão pesado que são precisos dois homens para tirá-lo do gancho. Um caldeirão de ferro do tamanho de uma tina pende na lareira da casa de tijolo, sempre quase fervendo, embora o fogo embaixo seja pequeno. A Diretora, quando lhe falam dele, diz que a tampa não pode ser erguida de jeito nenhum. Um remendo rebitado na barriga é mais novo que o ferro, e os rebites foram batidos de dentro para fora.]),
    ("A Prenda do Enjeitado", [Meia carta de baralho, o quatro de copas, cortada em zigue-zague, como faziam as mães ao deixar um bebê no lar, para que as metades se encaixassem se alguém voltasse. No verso, a lápis apagado, uma palavra: "Quarto." Está vincada de anos numa carteira. Um construtor rival diz que o homem que a levava trabalhou para a Loja.]),
  ),
)
