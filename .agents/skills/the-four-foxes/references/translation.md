# Translation (Brazilian Portuguese)

Every leaflet and the site exist in English and in Brazilian Portuguese. English is the original. Change both in the same pull request.

## Where the text lives

| English | Portuguese |
|---|---|
| `characters/`, `game-master/`, `cases/` | `pt-br/` + the same path and file name |
| `cases/_powers.typ` | `pt-br/cases/_powers.typ` (same variable names) |
| `_strings.typ`, `en` | `_strings.typ`, `pt` (all fixed template text, player rules included) |
| `site/index.html` | `site/pt-br/index.html` |

- Character, case and gazetteer files in `pt-br/` use the shared templates with `lang: "pt"`. The three game master leaflets have their own layouts, so those files repeat the layout code: a layout change there is made twice.
- Colours repeat in each `pt-br/` file. Keep them equal to the English file's.
- Built files get `-pt-br` in the name: `moe-fox-pt-br-a4-double-sided.pdf`.
- Portuguese runs longer. `fit-panel` in `_style.typ` shrinks a translated panel until it fits and stops the build below 88%. If that happens, cut words.
- In a case, a Power's name in `crossovers` must match `_powers.typ` exactly, or the build stops. Seeds and other cases refer to cards and titles by name: keep them identical everywhere.

## What stays in English

- Names of people: the eight foxes and everyone in the cases, with `Mr.`, `Mrs.` and nicknames that are part of the name (Mother Grady, Big Tom).
- The game and agency name, The Four Foxes.
- Real streets and places with no Portuguese name (Pell Street, Long Island), and firms.

Everything else is translated: the foxes' epithets (Moe Rabugento), card names that are roles (A Noiva em Fuga), titles, invented places whose name means something (Recife Negro).

## Vocabulary

| English | Portuguese |
|---|---|
| the foxes, your fox | os Fox, seu Fox (never "raposa": Fox is the family name) |
| siblings | irmãos |
| GM / player | mestre / jogador |
| diceless | sem dados |
| Personal Particular / cannot | Particularidade / não consegue |
| quirk / perk | sequela / dom |
| time, exposure, position, damage | tempo, exposição, posição, dano |
| telegraph | dar sinais |
| leaflet / case file | folheto / arquivo do caso |
| Case Board | O Quadro do Caso |
| pin / string / loose end | alfinete / fio / ponta solta |
| seed / card | semente / ficha |
| Seed, Dig, Push back, Settle, Solve, Close | Semear, Investigar, Revidar, Definir, Solucionar, Encerrar |
| beat (A Case in Play) | lance |
| twist | reviravolta |
| Power | Potência |
| gazetteer | guia de lugares |

Address the reader as "você". Avoid em dashes in running text; the board notation "alfinete — rótulo → alfinete" keeps them.
