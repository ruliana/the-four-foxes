// Português do Brasil. Tradução de game-master/case-in-play.typ: mudou lá, mude aqui.
//
// Print formats, fold instructions and panel geometry live in ../../_print.typ.
//
// Page 1 — outside:  FLAP: the case, the crew, how to read | BACK: agency mark + verses | COVER: title
// Page 2 — inside:   DIG (beats 1–5) | SETTLE (beats 6–9) | SOLVE + CLOSE (beats 10–12, the final board)

#import "../../_style.typ": *

// ── Palette ──────────────────────────────────────────────────────────────────
// Same palette as the Case Board: this leaflet is its companion.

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
  hrule, deco-rule, section-head, note-item, rule-item, numbered-item, callout,
  typed, panelled, cover-kicker, cover-title, back-cover-verses, cover-frame,
) = kit(palette, lang: "pt")

// ── Helpers ──────────────────────────────────────────────────────────────────

// Board line: what goes on the board, in typewriter.
#let board(body) = par(justify: false, text(font: typed-font, size: 6.9pt, fill: dark-accent, tracking: 0.3pt)[#body])

// Why line: the rule behind the move.
#let why(body) = text(size: 7.6pt, fill: dim, style: "italic")[#body]

// One beat of play: the story, the board, the rule.
#let beat(n, story, board-line, why-line) = numbered-item(n, stack(
  spacing: 0.62em,
  story,
  board(board-line),
  why(why-line),
), gap: 0.5em)

// Board snapshot: every string so far, then the loose ends.
#let snapshot(label, strings, loose) = callout(label: label, fill: white, {
  set par(leading: 0.55em)
  for st in strings { board(st) }
  v(0.15em)
  why[Pontas soltas: #loose]
})

// ── Panel definitions ─────────────────────────────────────────────────────────

// Page 1 · right column ─── COVER
#let panel-cover = cover-frame(panelled(
  {
    align(center)[
      #cover-kicker()
      #v(0.4em)
      #cover-title(("Um Caso", "em Jogo"), max-size: 24pt, gap: 0.15em, tracking: 1pt)
      #v(0.5em)
      #deco-rule(length: 60%)
      #v(0.5em)
      #text(font: display-font, size: 11pt, fill: dim, style: "italic")["Cada alfinete, cada fio e o porquê."]
    ]
    v(1.4em)
    [
      #set text(size: 8.4pt)
      #set par(leading: 0.5em, justify: true)
      Um caso de _Trovão sobre a Pell Street_, jogado da semente à solução no
      Quadro do Caso. Doze lances, cada um com uma pista que as raposas
      seguem, o que ela põe no quadro e a regra por trás.

      #v(0.45em)

      Leia junto com o folheto _O Quadro do Caso_. Este mostra as regras
      funcionando juntas: quando pôr um alfinete, quando passar um fio, quando
      o caso revida, quando o mestre define a verdade e quanto custa uma
      acusação errada.

      #v(0.45em)

      O quadro aqui é o do mestre. Os jogadores nunca o veem; só ouvem a
      história.
    ]
  },
  [Agência de Detetives The Four Foxes · 1926],
))

// Page 1 · centre column ─── BACK
#let panel-back-cover = panelled(
  back-cover-verses("The Four Foxes", (
    [_Ninguém planejou este caso._],
    [_Uma noiva fugiu. Um selo sumiu._\
        _Uma chave apareceu na escada._\
        _Os fios fizeram o resto._],
    [_Doze pistas, uma verdade_\
        _e uma tempestade chegando cedo._],
  )),
  [RPG sem dados · 1926],
)

// Page 1 · left column ─── FLAP: THE CASE, THE CREW, HOW TO READ
#let panel-flap = panelled(
  {
    set text(size: 8.6pt)
    section-head("O caso")
    [Um cortejo de casamento na Pell Street topa com tiros de pistola na noite mais chuvosa da primavera. Quando as lanternas são reacesas, a noiva sumiu. A família contrata a agência The Four Foxes para encontrá-la.]

    section-head("A equipe")
    note-item[*Moe:* sente o perigo e o sobrenatural: onde e quão ruim, nunca o quê.]
    note-item[*Sam:* sóbrio e com tempo, acha qualquer coisa estranha em um lugar.]
    note-item[*Lester:* com tempo, convence qualquer um de qualquer coisa.]
    note-item[*Larry:* conhece história antiga e coisas velhas.]

    section-head("Como ler um lance")
    numbered-item("#", stack(spacing: 0.62em, [O que as raposas fazem, na história.], board[O que vai para o quadro.], why[A regra por trás.]), gap: 0.5em)
    [Os fios se leem _alfinete — rótulo → alfinete_. *Ponta solta* é um alfinete sem fios. Os limites: dois fios por alfinete (três só quando fizer sentido) e nunca mais de duas pontas soltas.]

    section-head("A semente")
    [A Semente do Casamento, do folheto de caso: a Noiva em Fuga, o Salão de Casamentos da Mott Street e o Selo Nupcial de Jade. O mestre conta os três aos jogadores.]
    v(0.3em)
    board[A Noiva — fugiu do → Salão de Casamentos.\ O Selo de Jade: solto. Sumiu no meio do pânico.]
  },
  [O caso · A equipe · A semente],
)

// Page 2 · left column ─── DIG
#let panel-dig = panelled(
  {
    set text(size: 8.4pt)
    section-head("Investigar", icon-name: "pin")
    beat(1, [As raposas chegam ao Salão de Casamentos. Um tio torce as mãos: o Tesoureiro do Tong, Lew Kwan, pagou o banquete inteiro.],
      [Alfinete: Lew Kwan, sem fios.],
      [É a primeira vez que ouvem falar dele. Pontas soltas: o Selo e Lew Kwan, duas. O limite.])
    beat(2, [Sam revista o salão. No altar da família, um círculo de laca limpa onde ficava algo pequeno e redondo.],
      [O Selo de Jade — foi levado do → Salão de Casamentos.],
      [Investigar um alfinete rende um fio; uma Particularidade acha o que está lá. O salão agora tem dois fios: cheio.])
    beat(3, [Lester passa uma hora com o tio e pergunta sobre Lew Kwan. O tio deixa escapar: Kwan pagou a família da noiva, não só o bufê.],
      [Lew Kwan — pagou um dote pela → Noiva.],
      [Perguntar a alguém sobre um alfinete é investigá-lo. O tio não importa para ninguém, então nunca entra no quadro.])
    beat(4, [As raposas discutem o que um tong quer com uma noiva. Sinos de bombeiros tocam a duas ruas dali, e a chuva cheira a raízes queimadas.],
      [Revide: alfinete na Loja de Ervas Incendiada. Solto.],
      [A cena empacou. Um alfinete, nenhum fio, e os sinos dão o sinal.])
    beat(5, [Moe volta ao Salão de Casamentos para olhar de novo.],
      [Alfinete: a Chave de Latão do Trovão, sem fios.],
      [O salão está cheio, então investigá-lo põe algo novo no quadro: uma chave na escada dos fundos, chamuscada com marcas de dedos pequenos.])
    snapshot("O quadro depois do lance 5", ([A Noiva — fugiu do → Salão de Casamentos.], [O Selo de Jade — foi levado do → Salão de Casamentos.], [Lew Kwan — pagou um dote pela → Noiva.],), [a Loja de Ervas Incendiada, a Chave de Latão do Trovão.])
  },
  [Investigar · Lances 1–5],
)

// Page 2 · centre column ─── SETTLE
#let panel-settle = panelled(
  {
    set text(size: 8.4pt)
    section-head("Definir", icon-name: "lens")
    beat(6, [Larry examina a chave. Obra de um chaveiro de Cantão, feita para as portas lacradas que os herbalistas mantêm debaixo das lojas.],
      [A Chave — abre a porta preta do → Porão da Herbalista.],
      [O porão é novo. As pontas soltas estavam no limite, então ele já entra com fio.])
    beat(7, [Nas cinzas da loja de ervas, Moe sente um frio. Algo enorme e furioso, no alto e a leste, para os lados da central telefônica. Larry também revira as cinzas e não acha nada antigo.],
      [Alfinete: Algo sobre a Central. Solto.],
      [Sentir o oculto põe no quadro algo sem nome; o que é vem depois. O saber de Larry não tem em que trabalhar, então não acha nada.])
    callout(label: "O mestre define", [
      #set text(size: 8.2pt)
      O mestre já pode dizer um quem, um quê e um porquê que combinam com todos os fios contados. *Quem:* o Magistrado no Exílio, cortesão da Corte da Tempestade. *O quê:* comprou a noiva por meio de Lew Kwan, para concluir um casamento sob trovões e vestir o corpo dela. Ela roubou o selo e se escondeu no porão da herbalista; ele queimou a loja para fazê-la sair. *Por quê:* a Corte quer corpos vivos de novo.

      #v(0.2em)
      #why[Nada do que foi contado contradiz isso. Os fios não contados ainda são livres; de agora em diante, trazem até aqui.]
    ])
    beat(8, [Lester leva Lew Kwan para almoçar e o deixa falar.],
      [Lew Kwan — arranjou o casamento para → o Magistrado no Exílio.],
      [O Magistrado é novo, e o quadro está no limite: ele entra com fio. Lew Kwan está cheio.])
    beat(9, [A chave gira na porta preta. Jarros rachados, pequenas marcas de mãos queimadas e, num jarro de raízes secas, o selo. Sam quer revistar o porão de novo.],
      [O Selo de Jade — está escondido no → Porão da Herbalista.],
      [O porão já deu tudo, e o mestre diz: não há mais nada para achar aqui. A noiva esteve ali e se foi; as raposas têm o selo.])
    snapshot("O quadro depois do lance 9", ([A Noiva — fugiu do → Salão de Casamentos.], [O Selo de Jade — foi levado do → Salão de Casamentos.], [Lew Kwan — pagou um dote pela → Noiva.], [A Chave — abre a porta preta do → Porão da Herbalista.], [Lew Kwan — arranjou o casamento para → o Magistrado.], [O Selo de Jade — está escondido no → Porão da Herbalista.],), [a Loja de Ervas Incendiada, Algo sobre a Central.])
  },
  [Definir · Lances 6–9],
)

// Page 2 · right column ─── SOLVE + CLOSE
#let panel-solve = panelled(
  {
    set text(size: 8.4pt)
    section-head("Solucionar", icon-name: "string")
    beat(10, [Sair do porão custa uma hora às raposas. Do outro lado da galeria, homens de túnicas dois séculos fora de moda observam, e cheiram a fumaça.],
      [Revide: o Magistrado — incendiou → a Loja de Ervas.],
      [Um custo foi pago. Um fio, nenhum alfinete, e os observadores dão o sinal.])
    beat(11, [Os jogadores acusam Lew Kwan: ele vendeu a noiva e queimou a loja pelo seguro. Errado. Um trovão ribomba no céu limpo.],
      [Jogada do culpado: alfinete no Rito da Tempestade no Telhado.],
      [Acusação errada é um custo: o verdadeiro culpado faz uma jogada.])
    beat(12, [Larry lê os caracteres a giz na mureta da central. Uma corte exilada de vento e trovão.],
      [Algo sobre a Central é a Corte da Tempestade. A Corte da Tempestade — espera no → Rito.],
      [Investigar o alfinete sem nome lhe dá um nome. Não restam pontas soltas.])
    callout(label: "Solucionado", [
      #set text(size: 8.2pt)
      Os jogadores apontam o Magistrado, a serviço da Corte da Tempestade: comprou a noiva para concluir um casamento sob trovões e tomar o corpo dela, e queimou a loja para fazê-la sair. Bate com a verdade. A reviravolta era _a verdade por trás da verdade._
    ])
    section-head("Encerrar")
    [Antes do amanhecer, as raposas sobem ao telhado da central com o selo no bolso de Larry. Essa cena é jogo, não exemplo.]
    snapshot("O quadro final", ([A Noiva — fugiu do → Salão de Casamentos.], [O Selo de Jade — foi levado do → Salão de Casamentos.], [Lew Kwan — pagou um dote pela → Noiva.], [A Chave — abre a porta preta do → Porão da Herbalista.], [Lew Kwan — arranjou o casamento para → o Magistrado.], [O Selo de Jade — está escondido no → Porão da Herbalista.], [O Magistrado — incendiou → a Loja de Ervas.], [A Corte da Tempestade — espera no → Rito da Tempestade no Telhado.],), [nenhuma.])
  },
  [Solucionar · Encerrar · Lances 10–12],
)

// ── Render ────────────────────────────────────────────────────────────────────

#trifold(
  flap: panel-flap,
  back: panel-back-cover,
  cover: panel-cover,
  inside: (panel-dig, panel-settle, panel-solve),
)
