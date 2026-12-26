// Português do Brasil. Tradução de game-master/gm-leaflet.typ: mudou lá, mude aqui.
//
// Print formats, fold instructions and panel geometry live in ../../_print.typ.
//
// Page 1 — outside:  FLAP: the principles | BACK: agency mark + verses | COVER: title + philosophy
// Page 2 — inside:   TELEGRAPHING & PERCEPTION | THE GM'S MOVES | GM TOOLS

#import "../../_style.typ": *

// ── Palette ──────────────────────────────────────────────────────────────────

#let palette = make-palette(
  accent:      rgb("4d3a5c"),
  dark-accent: rgb("352840"),
  dim:         rgb("6a6157"),
  footer-dim:  rgb("70675d"),
  text-col:    rgb("241d19"),
)
#let (accent, dark-accent, dim, footer-dim, text-col, ..) = palette

#show: page-setup.with(palette, lang: "pt")
#let (
  hrule, deco-rule, section-head, note-item, rule-item, numbered-item, callout, icon-row,
  typed, write-area, panelled, cover-kicker, cover-title, back-cover-verses, cover-frame,
) = kit(palette, lang: "pt")

// ── Panel definitions ─────────────────────────────────────────────────────────

// Page 1 · right column ─── COVER
#let panel-cover = cover-frame(panelled(
  {
    align(center)[
      #cover-kicker()
      #v(0.6em)
      #cover-title(("Mestre", "do Jogo"), max-size: 24pt, tracking: 1pt)
      #v(0.5em)
      #deco-rule(length: 60%)
      #v(0.5em)
      #text(font: display-font, size: 11pt, fill: dim, style: "italic")["Ajuste a história aos jogadores."]
      #v(1.4em)
      #box(width: 22mm, height: 22mm, {
        place(center + horizon, circle(radius: 11mm, stroke: 1.2pt + accent))
        place(center + horizon, circle(radius: 9.6mm, stroke: 0.4pt + accent))
        place(center + horizon, icon("lens", accent, size: 10mm))
      })
      #v(1.2em)
    ]
    [
      #set text(size: 8.6pt)
      #set par(leading: 0.52em, justify: true)
      Você não planeja a verdade nem o caminho. Você define a verdade quando o caso a revela, e a partir daí conduz. Sem dados, sem sorte: só decisões e seus custos.

      #v(0.3em)

      Os jogadores fazem escolhas. Seu trabalho é fazer cada escolha parecer real: mostre o que está em jogo, siga para onde eles forem e deixe as consequências caírem.
    ]
    v(1fr)
    align(center, typed([TODA FERRAMENTA DESTE FOLHETO SERVE A ISSO], size: 6.2pt, tracking: 1pt))
    v(0.4em)
  },
  [Agência de Detetives The Four Foxes · 1926],
))

// Page 1 · centre column ─── BACK
#let panel-back-cover = panelled(
  back-cover-verses("The Four Foxes", (
    [_Este é um jogo sem dados._],
    [_Não há rolagem para servir de desculpa._\
        _Toda consequência é uma escolha,_\
        _feita às claras, na mesa,_\
        _com todo mundo olhando._],
    [_Você não planeja o que acontece._\
        _Planeja o que está em jogo._\
        _Os jogadores conduzem._\
        _Seu trabalho é seguir_\
        _e fazer cada escolha importar._],
  )),
  [RPG sem dados · 1926],
)

// Page 1 · left column ─── FLAP: THE PRINCIPLES
#let panel-principles = panelled(
  {
    section-head("Os princípios")
    set text(size: 8.7pt)
    numbered-item(1, [*Sem dados, a sorte não amortece nada.* Consequência sem aviso parece injusta. Dar sinais e dizer o que está em jogo não é opcional.], gap: 0.12em)
    numbered-item(2, [*Dê sinais de tudo.* Pistas dos sentidos, avisos diretos, um vago mal-estar. Nada de emboscadas de verdade. As raposas que sentem o perigo ficam sabendo primeiro.], gap: 0.12em)
    numbered-item(3, [*Sim ao objetivo, nunca a um "não consegue".* Particularidades são absolutas. Diga o custo do outro caminho e deixe o jogador decidir.], gap: 0.12em)
    numbered-item(4, [*O bom dilema é feio.* O menor de dois males é a decisão mais interessante. Ponha em jogo algo que force uma escolha de verdade.], gap: 0.12em)
    numbered-item(5, [*Controle a percepção, não as decisões.* O que os personagens veem, ouvem e sabem é território seu. O que os jogadores decidem, não.], gap: 0.12em)
    numbered-item(6, [*Combine Particularidades como peças de quebra-cabeça.* Crie a cena; deixe os jogadores surpreenderem você com a solução.], gap: 0.12em)
    numbered-item(7, [*Todo custo abre uma nova complicação.* A pressão cresce até a tensão central se resolver. A história vira bola de neve.], gap: 0.12em)
    numbered-item(8, [*A história é o relógio.* Quanto as coisas demoram e quanto o dano dura vem da ficção, não de uma tabela.], gap: 0.12em)
    numbered-item(9, [*O oculto encontra as raposas.* Você não o apresenta: ele chega. Os NPCs se espantam. As raposas, não.], gap: 0.12em)
    numbered-item(10, [*Todo o resto é sugestão.* Particularidades e sinais de perigo valem sempre. Fora isso, a única regra é a diversão.], gap: 0.12em)
  },
  [Referência do mestre · The Four Foxes],
)

// Page 2 · left column ─── TELEGRAPHING & PERCEPTION
#let panel-telegraphing = panelled(
  {
    section-head("Sinais de perigo")
    [Avise antes que as coisas fiquem perigosas. Use os sentidos:]
    callout(label: "Diga assim", {
      set text(style: "italic", size: 8.8pt)
      note-item[Você ouviu alguma coisa.]
      note-item[Algo se mexeu no canto do seu olho.]
      note-item[O ar aqui parece errado.]
      note-item[Você sente que tem algo fora do lugar.]
    })
    [Para perigo físico, seja direto, mas não dê certeza: "isso vai doer muito, pode quebrar alguma coisa." Mostre o pior caso. Deixe que decidam.]
    v(0.32em)
    [Não existem emboscadas de verdade. Se algo aparece na história, tem um motivo. Tudo é a arma de Tchékhov: coloque de propósito, faça disparar.]
    v(0.32em)
    [Uma raposa com uma Particularidade que sente o perigo recebe o aviso primeiro: antes de qualquer sinal chegar aos outros, e com onde está e quão ruim é. Os demais recebem o sinal quando ele se torna perceptível: tarde o bastante para custar algo, nunca tarde demais para escolher.]

    section-head("Percepção e dano na mente")
    [Você controla o que os personagens veem, ouvem e sabem, não o que os jogadores decidem. Mantenha as duas coisas separadas.]
    v(0.32em)
    [No dano na mente, narre percepções que podem ser reais ou não. Você pode dizer ao jogador:]
    callout({
      align(center, text(font: display-font, size: 10pt, style: "italic", fill: dark-accent)["Parte do que estou descrevendo é alucinação."])
    })
    [A tensão está em nunca saber qual parte.]
    v(0.32em)
    [Num mundo em que o oculto é real, a linha entre a alucinação e a verdade sobrenatural é exatamente onde mora o horror. Use-a.]
  },
  [Sinais · Percepção · Dano na mente],
)

// Page 2 · centre column ─── THE GM'S MOVES
#let panel-moves = panelled(
  {
    section-head("Sim ao objetivo")
    [Diga sim ao que o jogador quer, nunca ao que uma Particularidade proíbe. Um *"não consegue"* é absoluto: uma raposa que não consegue vencer uma luta nunca vence. Mas sempre há outro jeito de chegar ao objetivo: outro caminho, outra raposa, um resultado pior. Diga quanto vai custar antes de o jogador se comprometer, e então deixe que ele decida.]
    v(0.32em)
    [Falhar sabendo do risco é jogar bem. Quando todos na mesa sabem que a tentativa vai acabar mal, essa expectativa faz parte da diversão. O jogador escolheu conhecendo o preço.]

    section-head("O que está em jogo")
    [A meta não é sucesso ou fracasso: é uma *escolha interessante.* Escolhas feias, o menor de dois males, forçam decisões de verdade e criam momentos memoráveis.]
    v(0.32em)
    [Deixe claro o que está em jogo antes da decisão. Consequências vagas parecem arbitrárias. As concretas parecem justas, mesmo quando doem.]

    section-head("Custos e bola de neve")
    [Toda ação tem um custo:]
    v(0.2em)
    grid(columns: (1fr, 1fr), column-gutter: 0.6em, row-gutter: 0.3em,
      icon-row("time", "Tempo", [O relógio corre.], size: 1.6em),
      icon-row("exposure", "Exposição", [Vistos, lembrados.], size: 1.6em),
      icon-row("position", "Posição", [Perdem terreno.], size: 1.6em),
      icon-row("damage", "Dano", [Sequela ou dom.], size: 1.6em),
    )
    [Quando um custo é pago, uma nova complicação se abre na hora. Nunca deixe a pressão cair de vez até a tensão central se resolver.]
    v(0.32em)
    [A história é o relógio. Um braço quebrado dura enquanto as cenas forem próximas e já sarou se a próxima for um ano depois. Diga quanto tempo algo vai levar como parte do custo.]
    v(0.32em)
    rule-item[Ação → custo → nova complicação. Mantenha a corrente viva.]
    rule-item[Dano ignorado piora. A pessoa manca mais. O sussurro fala mais alto. Deixe crescer.]
    rule-item[O alívio entre uma bola de neve e outra é conquistado, não dado. Faça a resolução parecer um respiro.]
  },
  [Sim ao objetivo · Em jogo · Custos],
)

// Page 2 · right column ─── GM TOOLS
#let panel-tools = panelled(
  {
    section-head("Cenas de Particularidades", icon-name: "scene")
    [Escolha duas ou mais Particularidades, do mesmo personagem ou de vários, e pergunte: *que cena torna esta combinação interessante?*]
    v(0.32em)
    [Como ao combinar mecânicas num jogo de quebra-cabeça, a interação cria possibilidades. Você desenha o espaço; os jogadores surpreendem você com o jeito de atravessá-lo.]
    v(0.32em)
    [Holofote é natural e bem-vindo. Algumas cenas são de uma raposa só. Outras são de todas. As duas coisas são boas. Toda Particularidade deve ter seu momento ao longo da sessão.]

    section-head("Como montar cenas")
    [Toda cena precisa de uma coisa em jogo. Deixe-a visível antes que alguém aja: uma decisão que não pode esperar, um relógio correndo, uma consequência já em movimento.]
    v(0.32em)
    [Monte a cena para a escolha, não para a descrição. Diga aos jogadores o que veem, o que sentem, o que corre risco. Então pare e deixe que conduzam.]
    v(0.32em)
    [Quando uma cena vai para onde você não esperava, é o jogo funcionando. Siga-a. Seu trabalho não é trazer os jogadores de volta ao que você planejou, e sim fazer o que eles escolhem parecer real.]
    v(0.32em)
    [Corte quando o momento decisivo passar. Vá direto à consequência. Não se demore.]
    write-area("Preparo de cenas", hint: [Particularidades para combinar na próxima sessão, e o que está em jogo.])
  },
  [Particularidades · Montagem de cenas],
)

// ── Render ────────────────────────────────────────────────────────────────────

#trifold(
  flap: panel-principles,
  back: panel-back-cover,
  cover: panel-cover,
  inside: (panel-telegraphing, panel-moves, panel-tools),
)
