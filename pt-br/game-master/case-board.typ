// Português do Brasil. Tradução de game-master/case-board.typ: mudou lá, mude aqui.
//
// Print formats, fold instructions and panel geometry live in ../../_print.typ.
//
// Page 1 — outside:  FLAP: running a case | BACK: agency mark + verses | COVER: title + the board
// Page 2 — inside:   PINS + seed shapes | YOUR BOARD + when to pin / string + limits | EXAMPLE + twists

#import "../../_style.typ": *

// ── Palette ──────────────────────────────────────────────────────────────────

#let palette = make-palette(
  accent:      rgb("375c58"),
  dark-accent: rgb("253e3b"),
  dim:         rgb("6a6157"),
  footer-dim:  rgb("70675d"),
  text-col:    rgb("241d19"),
)
#let (accent, dark-accent, dim, footer-dim, text-col, ..) = palette

#show: page-setup.with(palette, lang: "pt")
#let (
  hrule, deco-rule, section-head, note-item, rule-item, step-item, numbered-item, callout,
  icon-row, typed, panelled, cover-kicker, cover-title, back-cover-verses, cover-frame,
) = kit(palette, lang: "pt")
// This leaflet uses the tighter case-style bullet gap.
#let note-item = note-item.with(gap: 0.22em)

// ── Panel definitions ─────────────────────────────────────────────────────────

// Page 1 · right column ─── COVER
#let panel-cover = cover-frame(panelled(
  {
    align(center)[
      #cover-kicker()
      #v(0.4em)
      #cover-title(("O Quadro", "do Caso"), max-size: 24pt, gap: 0.15em, tracking: 1pt)
      #v(0.5em)
      #deco-rule(length: 60%)
      #v(0.5em)
      #text(font: display-font, size: 11pt, fill: dim, style: "italic")["Alfinetes, fios e os segredos do mestre."]
      #v(0.9em)
      // A tiny board: three pins, two strings.
      #box(width: 46mm, height: 24mm, {
        let pin-at(x, y) = place(top + left, dx: x - 2.2mm, dy: y - 4.2mm, icon("pin", accent, size: 4.4mm))
        let string(x1, y1, x2, y2) = place(top + left, line(start: (x1, y1), end: (x2, y2), stroke: 0.9pt + accent))
        place(top + left, rect(width: 100%, height: 100%, fill: manila, stroke: 0.6pt + accent, radius: 1pt))
        string(9mm, 7mm, 35mm, 9mm)
        string(9mm, 7mm, 21mm, 19mm)
        pin-at(9mm, 7mm)
        pin-at(35mm, 9mm)
        pin-at(21mm, 19mm)
        place(top + left, line(start: (21mm, 19mm), end: (40mm, 20mm), stroke: (paint: accent, thickness: 0.7pt, dash: "dashed")))
      })
    ]
    v(0.9em)
    [
      #set text(size: 8.4pt)
      #set par(leading: 0.5em, justify: true)
      Todo caso cresce num quadro que só o mestre vê: pessoas, lugares,
      objetos, eventos e potências, presos com alfinetes e ligados por fios.
      Começa com três alfinetes. Cresce cada vez que os Fox investigam.

      #v(0.45em)

      Ninguém sabe a resposta quando o jogo começa: nem os jogadores, nem o
      mestre. Conforme os fios se acumulam, o quadro começa a apontar para
      algum lugar. Então o mestre define a verdade em segredo, e os Fox
      precisam encontrá-la.

      #v(0.45em)

      Os jogadores fazem suas próprias anotações, como quiserem. O quadro é
      onde o mestre guarda o que é verdade.
    ]
  },
  [Agência de Detetives The Four Foxes · 1926],
))

// Page 1 · centre column ─── BACK
#let panel-back-cover = panelled(
  back-cover-verses("The Four Foxes", (
    [_Ninguém escreveu o final._],
    [_Todo fio é um fato._\
        _Todo fato descarta alguma coisa._\
        _A verdade se encontra nos fios_\
        _antes que alguém saiba que está lá._],
    [_O que foi dito está dito._\
        _O caso não espera por você._],
  )),
  [RPG sem dados · 1926],
)

// Page 1 · left column ─── FLAP: RUNNING A CASE
#let panel-process = panelled(
  {
    set text(size: 8.75pt)
    section-head("Como conduzir um caso")

    numbered-item(1, [*Semear.* Ponha três alfinetes: uma semente de um folheto de caso, ou sua. Ligue dois deles com um fio; o terceiro é a primeira ponta solta: um alfinete sem fios. Conte tudo aos jogadores.], gap: 0.1em)

    v(0.1em)
    numbered-item(2, [*Investigar.* Os Fox seguem pistas na história. Aquilo de que ouvem falar vira alfinete. Aquilo que investigam rende um fio. Veja dentro.], gap: 0.1em)

    v(0.1em)
    numbered-item(3, [*Revidar.* Quando os Fox pagam um custo ou a cena empaca, o caso anda sem eles: acrescente um alfinete ou um fio, nunca os dois. Eventos funcionam melhor: um roubo, uma morte, um aviso. Sempre dê sinais: ameaça que ninguém nota não é ameaça.], gap: 0.1em)

    v(0.1em)
    numbered-item(4, [*Definir.* Quando você puder dizer um quem, um quê e um porquê que combinem com todos os fios já contados, defina a verdade em segredo, ou a reviravolta por trás dela. Daí em diante, os novos fios levam até ela.], gap: 0.1em)

    v(0.1em)
    numbered-item(5, [*Solucionar.* Quando os jogadores dizem quem, o quê e por quê, e isso bate com a verdade, o caso está solucionado. Acusação errada é um custo: o verdadeiro culpado faz uma jogada.], gap: 0.1em)

    v(0.1em)
    numbered-item(6, [*Encerrar.* Os Fox agem sobre a verdade: confrontam, expõem, impedem.], gap: 0.1em)

    section-head("Fios são fatos")
    [Dê a cada fio um rótulo que diga como dois alfinetes se ligam: _contratou_, _teme_, _é dono de_, _testemunhou_, _se esconde de_. Use rótulos verdadeiros, mas parciais: _testemunhou_ deixa espaço para uma reviravolta; _apunhalou_, não.]
    callout(label: "A única regra rígida", [Depois que você conta um fio aos jogadores, ele é verdade e continua sendo. Os fios que você ainda não contou podem mudar. Tudo o que você inventar precisa combinar com cada fio que eles já ouviram.])
    callout(label: "Quando alguém mente", [As pessoas mentem; os fios, nunca. Os Fox pegam uma mentira conversando, ou quando ela contradiz um fio. Não a faça convincente demais: as melhores mentiras são verdades e meias verdades.])
  },
  [Conduzir um caso · Fios são fatos],
)

// Page 2 · left column ─── PINS + SEED SHAPES
#let panel-nodes = panelled(
  {
    section-head("Alfinetes", icon-name: "pin")
    icon-row("person", "Pessoas", [Quem age, sabe ou quer alguma coisa. Humano ou não.], size: 1.7em)
    icon-row("place", "Lugares", [Onde algo importa: uma cena, um ponto de encontro, um esconderijo.], size: 1.7em)
    icon-row("object", "Objetos", [Qualquer coisa física que ligue dois ou mais fios.], size: 1.7em)
    icon-row("event", "Eventos", [Algo que aconteceu ou está para acontecer. A espinha dorsal da reconstituição.], size: 1.7em)
    icon-row("power", "Potências", [Grandes forças com metas de longo prazo: um culto, um interesse estrangeiro, algo antigo. Continuam de um caso para outro; talvez os jogadores só vejam as pegadas delas.], size: 1.7em)

    section-head("Formas de semente")
    [Quaisquer três alfinetes, de qualquer tipo, podem semear um caso, inclusive Potências. Formas prontas para usar rápido:]
    v(0.2em)
    let shape(name, recipe, gloss) = callout(label: name, {
      set text(size: 8.3pt)
      text(font: typed-font, size: 7.2pt, fill: dark-accent, tracking: 0.6pt, upper(recipe))
      linebreak()
      text(style: "italic", fill: dim, gloss)
    })
    shape("Mistério clássico", "Pessoa + Lugar + Evento", ["Alguém estava em algum lugar quando algo aconteceu."])
    shape("Caçada", "Pessoa + Lugar + Objeto", ["Alguém, em algum lugar, e a coisa que está procurando."])
    shape("Tensão", "Pessoa + Pessoa + Objeto", ["Duas pessoas querem a mesma coisa, ou querem que ela suma. O objeto pode ser um puro McGuffin, um pretexto: o que ele é importa menos do que quem o quer."])
  },
  [Alfinetes · Formas de semente],
)

// Page 2 · centre column ─── WHEN TO PIN, WHEN TO STRING
#let panel-grow = panelled(
  {
    section-head("Seu quadro", icon-name: "lens")
    [Só você vê o quadro. Prenda o que o caso precisa: as fichas do folheto de caso e qualquer pessoa que os jogadores decidam que importa. Deixe o resto de fora. As teorias dos jogadores podem se mostrar verdadeiras no quadro, ou não.]

    section-head("Quando pôr um alfinete", icon-name: "pin")
    note-item[*Na primeira vez que os jogadores ouvem falar de algo,* ponha um alfinete, sem fios: um nome numa carta, um boato num bar, o estranho que uma ficha de evento deixa sem nome.]
    note-item[*Ouviram durante uma investigação?* Entra solto do mesmo jeito, a não ser que um fio combine com a história.]

    section-head("Quando passar um fio", icon-name: "string")
    note-item[*Quando os Fox investigam um alfinete* (vão até lá, examinam ou perguntam a alguém), conte a eles um fio: como aquele alfinete se liga a outro, ou como dois outros se ligam.]
    note-item[*Alfinete com dois fios está cheio,* a não ser que um terceiro faça sentido. Investigar um alfinete cheio põe algo novo no quadro, solto.]
    note-item[*Cada jeito de olhar rende uma pista, ou nada.* Uma busca, uma pergunta, uma Particularidade: no máximo um alfinete ou um fio. Um método sem nada em que trabalhar não acha nada, como saber de coisas antigas onde nada é antigo.]
    note-item[*Quando um alfinete já deu tudo,* diga com todas as letras: não há mais nada para achar aqui, por mais que procurem. A decisão é sua, não uma conta de fios. Isso mantém o caso andando.]
    note-item[*Particularidades* acham o que está lá: um alfinete ou um fio. Ler um lugar rende eventos; ler uma pessoa rende pessoas e motivos; conhecer coisas antigas rende objetos e lugares. Sentir o oculto põe no quadro algo sem nome: o que é vem depois.]

    section-head("Limites do quadro")
    rule-item[*Fios por alfinete: 2.* Três só quando fizer sentido. O limite vale nas duas pontas do fio.]
    rule-item[*Pontas soltas: 0–2.* Ponta solta é um alfinete sem fios. Nunca três: no limite, um alfinete novo já entra com fio.]
  },
  [Seu quadro · Alfinetes · Fios · Limites],
)

// Page 2 · right column ─── EXAMPLE + TWISTS
#let beat(n, story, board, why) = numbered-item(n, stack(
  spacing: 0.62em,
  story,
  par(justify: false, text(font: typed-font, size: 6.9pt, fill: dark-accent, tracking: 0.3pt)[#board]),
  text(size: 7.6pt, fill: dim, style: "italic")[#why],
), gap: 0.45em)

#let panel-using = panelled(
  {
    section-head("Exemplo", icon-name: "pin")
    set text(size: 8.4pt)
    beat(1, [*Semente:* Viktor Slade, o Píer 17 e o Arrombamento.], [Viktor — foi visto em → Píer 17. O Arrombamento está solto.], [Três alfinetes, dois ligados, tudo contado aos jogadores.])
    beat(2, [Os Fox perguntam a um estivador sobre o arrombamento. Ele viu Viktor assistindo a tudo do píer, e uma mulher, Rose Kwan, fez as mesmas perguntas ontem.], [Viktor — testemunhou → o Arrombamento. Alfinete: Rose Kwan, sem fios.], [Perguntar sobre um alfinete é investigá-lo: um fio. Ouvem falar de Rose pela primeira vez: um alfinete.])
    beat(3, [Sam revista o Píer 17. Atrás da porta de um galpão, um contrato de aluguel em nome de Rose Kwan.], [Rose Kwan — aluga um galpão em → Píer 17.], [Uma Particularidade rende um fio. Rose não está mais solta.])
    beat(4, [Os Fox discutem na chuva. Fumaça sobe do porto.], [Revide: alfinete no Incêndio do Armazém. Solto.], [Um alfinete, nenhum fio, e a fumaça dá o sinal.])
    beat(5, [Eles revistam o quarto de Viktor. Ele está cheio, então acham algo novo: uma cautela de penhor.], [Alfinete: a Cautela de Penhor, sem fios.], [Viktor já tem dois fios. Agora há duas pontas soltas: o próximo alfinete já entra com fio.])

    section-head("Reviravoltas")
    [Os fios dizem o que é verdade, nunca toda a verdade. É nessa brecha que moram as reviravoltas. Uma reviravolta precisa combinar com cada fio que os jogadores ouviram.]
    v(0.28em)
    note-item[*A verdade por trás da verdade:* o culpado era ferramenta de alguém. Ligue-o a uma Potência.]
    note-item[*Foram todos:* cada pessoa no quadro teve um dedo nisso.]
    note-item[*Ninguém quis isso:* cada passo foi justo. Juntos, causaram o desastre.]
    note-item[*O amigo:* o alfinete mais prestativo está ligado ao culpado.]
    note-item[*A vítima encenada:* o evento foi armado por quem o sofreu.]
    note-item[*O jogo longo:* este caso é uma jogada num plano que atravessa muitos.]
  },
  [Exemplo · Reviravoltas · The Four Foxes],
)

// ── Render ────────────────────────────────────────────────────────────────────

#trifold(
  flap: panel-process,
  back: panel-back-cover,
  cover: panel-cover,
  inside: (panel-nodes, panel-grow, panel-using),
)
