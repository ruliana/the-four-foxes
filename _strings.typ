// Every word the shared templates print, once per language.
//
// A leaflet picks its language with `lang:` ("en" by default). Text that
// belongs to one leaflet lives in that leaflet's own file: the English ones
// in characters/, game-master/ and cases/, the Brazilian Portuguese ones
// under the same names in pt-br/. When a rule changes here, change it in both
// languages. The Portuguese vocabulary is in
// .agents/skills/the-four-foxes/references/translation.md.

#let strings = (
  en: (
    // ── Every leaflet ───────────────────────────────────────────────────────
    agency:         [The Four Foxes Detective Agency],
    agency-1926:    [The Four Foxes Detective Agency · 1926],
    established:    [Est. 1923],
    agency-years:   [Detective Agency · 1923–1951],
    diceless:       [Diceless Roleplaying · 1926],

    // ── Character leaflets ──────────────────────────────────────────────────
    character: (
      press-plate:  [Press plate],
      file-photo:   [File photo],
      verses: (
        [_...is a private detective agency_\
          _that ran from 1923 through 1951._],
        [_Four siblings, children of a renowned_\
          _explorer, ran the agency during_\
          _its whole existence._],
        [_Every case was an extraordinary one._],
      ),

      player-head:  "Player and Character",
      player: (
        [When the rules say *you*, they mean *the player* deciding for the
        character. The player chooses and asks questions; the character may know,
        notice, or understand things the player doesn't.],
        [When that matters, ask the GM: "what would my character know here?",
        "what do they notice?", "does my character think this is a bad idea?"
        The GM answers honestly from the character's skills, instincts, and
        experience.],
      ),
      diceless-head: "Playing Diceless",
      diceless: (
        [There are no dice or hidden target numbers. Say what your character does
        and ask what they think, notice, or expect. A trained brawler asks "do I
        think we can handle him?" An investigator asks "what stands out to me?"
        Then choose what to risk.],
        [The tension is not whether the attempt counts — it is what it costs, how
        long it takes, and what damage it invites if you keep pushing.],
      ),
      costs-head:   "The Four Costs",
      costs: (
        time:     ("Time",     [The clock runs. Others act first; a lead goes cold.]),
        exposure: ("Exposure", [You are seen, remembered, or talked about.]),
        position: ("Position", [You lose ground: cornered, separated, disarmed.]),
        damage:   ("Damage",   [A quirk or perk that changes how you play.]),
      ),
      clock-head:   "The Story Is the Clock",
      clock: [No rounds, durations, or healing rates: time is read from the story.
        A broken arm lasts through scenes close together and is gone if the next
        scene is a year later. The GM says how long a thing takes as part of its
        cost.],
      flap-footer:  [Player Rules · Diceless Play · Costs],

      play-head:    name => "How to Play This Fox",
      play-intro:   [Useful angles to lean on — *not* marching orders. Follow them when they help; ignore them when the moment asks for something stranger.],
      quick-head:   "Quick Reference",
      quick: (
        [Ask what your character would know, notice, or expect before you commit.],
        [If a listed Personal Particular applies, it holds. A *cannot* is never forced: find another route, another outcome, or another fox who can.],
        [The real risk is usually *time, exposure, position,* or *damage*. Ask which one you're about to pay.],
        [Danger is signaled before it turns disastrous. Pay attention, then decide whether to keep pushing.],
        [Damage becomes quirks or perks. It fades with story time and care; if ignored, it deepens and starts shaping your choices.],
      ),
      notes-head:   "Case notes",
      notes-hint:   [Names, leads, and what you owe whom.],
      play-footer:  [Play Advice · Quick Reference],

      particulars-head: "Personal Particulars",
      damage-area:      "Quirks & Perks · in pencil",
      damage-hint:      [Write each damage you take. Rub it out when it fades.],
      particulars-footer: [Your Particulars · Your Damage],

      particulars: [You have no attributes or dice. Everything beyond an average human is on
        your list: exceptional capabilities, hard limits, and the conditions that
        change what your fox can do.],
      absolute-head: "Absolute",
      absolute: [If a Particular applies, it holds. If one says you *cannot*, nobody can
        force it — not you, not the GM, not at any price.],
      no-sudden-death: [No danger kills suddenly — the GM always signals how things are going.
        *Pay close attention.*],
      damage-head:  "Damage",
      damage: (
        [Damage can be physical or psychological. *Fear is mind damage.* Each
        time you take damage, add a *quirk* — a limp, a weak grip, dizziness, a
        fixation, a compulsion — or a *perk*: damage that also opens something
        strange, like a whisper that is sometimes true.],
        [Damage is not a number, and there is no limit to how much you can
        carry. Some passes within the scene — a daze, a fright. The rest fades
        with story time and care. Ignore it and keep pushing, and it snowballs:
        the limp gets worse, the whisper louder.],
        [Nothing takes your fox out of the case without warning. That only
        happens if you keep pushing after the GM has said it is the price.],
      ),
      damage-rules: (
        [Let damage reshape how you act and what you dare.],
        [Choose damage that fits the fiction; repeated pressure can deepen the same wound instead of adding a neat new one.],
      ),
      example-head: "One Action",
      example: (
        ("You", [Can I reach the next balcony?]),
        ("GM",  [Yes, anyone could. But the men below will see you. Or wait until they pass, and lose whoever you are chasing.]),
        ("You", [I go now.]),
        ("GM",  [You are across. A shout from the street: they know your face now.]),
      ),
      fails: [*An attempt fails* only when a Particular says you cannot, or when no
        ordinary person could do it and none of your Particulars covers it. The GM
        tells you before you commit.],
      rules-footer: [Player Rules · Particulars · Damage],
    ),

    // ── Case leaflets ───────────────────────────────────────────────────────
    case: (
      stamp:          [Case File],
      tone:           "Tone",
      cover-footer:   [Case Leaflet · The Four Foxes],
      board-hint:     [Tick a card when its pin goes on the board],
      seeds:          "Other Seeds",
      powers:         "Powers",
      flap-footer:    [Other Seeds · Powers],
      premise:        "Case Premise",
      events:         "Events",
      premise-footer: [Premise · Events],
      people:         "People",
      people-footer:  [People · Faces in the Case],
      places:         "Places",
      places-footer:  [Places · Tones and Atmosphere],
      objects:        "Objects",
      objects-footer: [Objects · Relics and Evidence],
    ),

    // ── Gazetteers ──────────────────────────────────────────────────────────
    gazetteer: (
      stamp:       [Gazetteer],
      in-case:     title => [In _#title;_.],
      world:       season => "The World, " + season,
      how-head:    "How to use it",
      how: [Each case in the arc happens in one of the places inside. Read its entry before play: what the place is like this year, who runs it, its money, its law, how the foxes get there, and a few local words. Where a case leaves its place unnamed, the entry suggests a real one; use it or ignore it.],
      flap-footer: [The World · How to Use It],
      between:     "Between the places",
      travel:      "Travel",
    ),
  ),

  pt: (
    // ── Todos os folhetos ───────────────────────────────────────────────────
    agency:         [Agência de Detetives The Four Foxes],
    agency-1926:    [Agência de Detetives The Four Foxes · 1926],
    established:    [Desde 1923],
    agency-years:   [Agência de Detetives · 1923–1951],
    diceless:       [RPG sem dados · 1926],

    // ── Folhetos de personagem ──────────────────────────────────────────────
    character: (
      press-plate:  [Clichê de imprensa],
      file-photo:   [Foto de arquivo],
      verses: (
        [_...é uma agência de detetives_\
          _que funcionou de 1923 a 1951._],
        [_Quatro irmãos de sobrenome Fox,_\
          _filhos de um explorador famoso,_\
          _cuidaram dela do primeiro_\
          _ao último dia._],
        [_Todo caso foi extraordinário._],
      ),

      player-head:  "Jogador e personagem",
      player: (
        [Quando as regras dizem *você*, falam de *quem joga*, decidindo pelo
        personagem. Você escolhe e faz perguntas; o personagem pode saber,
        notar ou entender coisas que você não sabe.],
        [Quando isso importar, pergunte ao mestre: "o que meu personagem sabe
        sobre isto?", "o que ele nota?", "ele acha que é uma má ideia?" O mestre
        responde com honestidade, a partir das habilidades, dos instintos e da
        experiência do personagem.],
      ),
      diceless-head: "Jogar sem dados",
      diceless: (
        [Não há dados nem números secretos a alcançar. Diga o que seu personagem
        faz e pergunte o que ele acha, nota ou espera. Quem é bom de briga
        pergunta "acho que damos conta dele?" Quem investiga pergunta "o que me
        chama a atenção?" Depois, escolha o que arriscar.],
        [A tensão não é se a tentativa vale. É quanto custa, quanto demora e que
        dano ela atrai se você insistir.],
      ),
      costs-head:   "Os quatro custos",
      costs: (
        time:     ("Tempo",     [O relógio corre. Outros agem antes; uma pista esfria.]),
        exposure: ("Exposição", [Você é visto, lembrado ou vira assunto.]),
        position: ("Posição",   [Você perde terreno: encurralado, separado, desarmado.]),
        damage:   ("Dano",      [Uma sequela ou um dom que muda seu jeito de jogar.]),
      ),
      clock-head:   "A história é o relógio",
      clock: [Não há rodadas, durações nem taxas de cura: o tempo se lê na
        história. Um braço quebrado dura enquanto as cenas forem próximas e já
        sarou se a próxima for um ano depois. O mestre diz quanto tempo algo
        leva como parte do custo.],
      flap-footer:  [Regras · Jogo sem dados · Custos],

      play-head:    name => "Como jogar com " + name,
      play-intro:   [Bons pontos de apoio, *não* ordens. Siga quando ajudarem; ignore quando o momento pedir algo mais estranho.],
      quick-head:   "Consulta rápida",
      quick: (
        [Antes de agir, pergunte o que seu personagem sabe, nota ou espera.],
        [Se uma Particularidade se aplica, ela vale. Um *não consegue* nunca é forçado: ache outro caminho, outro resultado ou outro Fox que consiga.],
        [O risco de verdade costuma ser *tempo, exposição, posição* ou *dano*. Pergunte qual deles você está prestes a pagar.],
        [O perigo dá sinais antes de virar desastre. Preste atenção e então decida se vai insistir.],
        [O dano vira sequela ou dom. Some com o tempo da história e com cuidados; ignorado, piora e começa a pesar nas suas escolhas.],
      ),
      notes-head:   "Notas do caso",
      notes-hint:   [Nomes, pistas e o que você deve a quem.],
      play-footer:  [Dicas de jogo · Consulta rápida],

      particulars-head: "Particularidades",
      damage-area:      "Sequelas e dons · a lápis",
      damage-hint:      [Anote cada dano que sofrer. Apague quando ele passar.],
      particulars-footer: [Suas Particularidades · Seu dano],

      particulars: [Você não tem atributos nem dados. Tudo o que passa de uma pessoa comum
        está na sua lista: capacidades excepcionais, limites rígidos e as
        condições que mudam o que seu Fox consegue fazer.],
      absolute-head: "Absoluto",
      absolute: [Se uma Particularidade se aplica, ela vale. Se ela diz que você *não
        consegue*, ninguém pode forçar: nem você, nem o mestre, por preço nenhum.],
      no-sudden-death: [Nenhum perigo mata de repente: o mestre sempre dá sinais de como as
        coisas vão. *Preste muita atenção.*],
      damage-head:  "Dano",
      damage: (
        [O dano pode ser físico ou psicológico. *Medo é dano na mente.* Cada vez
        que sofrer dano, anote uma *sequela* (mancar, mão fraca, tontura, uma
        fixação, uma compulsão) ou um *dom*: um dano que também abre algo
        estranho, como um sussurro que às vezes diz a verdade.],
        [Dano não é um número, e não há limite para quanto você aguenta carregar.
        Parte dele passa na própria cena: um atordoamento, um susto. O resto some
        com o tempo da história e com cuidados. Ignore e insista, e vira bola de
        neve: você manca mais, o sussurro fala mais alto.],
        [Nada tira seu Fox do caso sem aviso. Isso só acontece se você
        insistir depois que o mestre disser que esse é o preço.],
      ),
      damage-rules: (
        [Deixe o dano mudar como você age e o que ousa fazer.],
        [Escolha um dano que combine com a cena; a pressão repetida pode piorar a mesma ferida em vez de abrir outra.],
      ),
      example-head: "Uma ação",
      example: (
        ("Você",   [Consigo chegar à próxima sacada?]),
        ("Mestre", [Sim, qualquer um conseguiria. Mas os homens lá embaixo vão ver você. Ou espere que passem, e perca quem está perseguindo.]),
        ("Você",   [Vou agora.]),
        ("Mestre", [Você chegou. Um grito na rua: agora conhecem seu rosto.]),
      ),
      fails: [*Uma tentativa só falha* quando uma Particularidade diz que você não
        consegue, ou quando nenhuma pessoa comum conseguiria e nenhuma
        Particularidade sua cobre. O mestre avisa antes de você decidir.],
      rules-footer: [Regras · Particularidades · Dano],
    ),

    // ── Folhetos de caso ────────────────────────────────────────────────────
    case: (
      stamp:          [Arquivo do Caso],
      tone:           "Tom",
      cover-footer:   [Folheto de caso · The Four Foxes],
      board-hint:     [Marque a ficha quando o alfinete for para o quadro],
      seeds:          "Outras sementes",
      powers:         "Potências",
      flap-footer:    [Outras sementes · Potências],
      premise:        "Premissa do caso",
      events:         "Eventos",
      premise-footer: [Premissa · Eventos],
      people:         "Pessoas",
      people-footer:  [Pessoas · Rostos do caso],
      places:         "Lugares",
      places-footer:  [Lugares · Tons e atmosfera],
      objects:        "Objetos",
      objects-footer: [Objetos · Relíquias e provas],
    ),

    // ── Guias de lugares ────────────────────────────────────────────────────
    gazetteer: (
      stamp:       [Guia de lugares],
      in-case:     title => [Em _#title;_.],
      world:       season => "O mundo, " + season,
      how-head:    "Como usar",
      how: [Cada caso do arco acontece em um dos lugares aqui dentro. Leia o verbete antes de jogar: como é o lugar neste ano, quem manda, o dinheiro, a lei, como os Fox chegam lá e algumas palavras locais. Quando o caso não diz o nome do lugar, o verbete sugere um real; use ou ignore.],
      flap-footer: [O mundo · Como usar],
      between:     "Entre os lugares",
      travel:      "Viagens",
    ),
  ),
)
