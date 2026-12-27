# Image Direction

Use this reference when creating portrait prompts, location prompts, or other sheet-ready art direction for The Four Foxes.

## House style for character portraits

The eight foxes are one set, drawn with the same model, the same style reference and the same finish. `scripts/portrait.py` fixes all three. This is the agreed formula: use it for every new portrait. Prompts alone drift from one image to the next (line weight, grey wash, white or sepia paper), so don't mix in images made another way.

The style reference is `assets/portrait-style.png`, cut from the portrait of Moe that set this style. Moe's own portrait has changed since; the reference stays as it is:
- **stark black-and-white pulp illustration**, like a lost 1920s newspaper adventure plate
- **bold brush-and-ink linework** and strong graphic shapes, with only sparse, purposeful crosshatching
- **exactly three tones**: ink `#1a1714`, one flat wash `#cdc5b4`, paper `#f6efdf` (the leaflets' manila). No other greys, no texture, no gradients
- **light from the upper right**, the left side of the face in shadow
- **tight head-and-shoulders framing**, facing the viewer: eyes on the vertical centre line and 35% of the way down the frame, chin at about 70%. The head may turn three-quarters, as Mary's does, if the eyes stay on the viewer
- **1920s period clothing**, secondary to the face
- **the same background layout**: wash wall on the left, black doorway behind the head, one motif on the right

The motif on the right belongs to the role, so a brother and his sister counterpart share it:

| Role | Motif |
| --- | --- |
| Moe, Molly | office window blind |
| Larry, Mary | ancient carved stone pillar |
| Sam, Samantha | venetian blind with hard slat shadows |
| Lester, Lisa | art-deco sunburst |

The siblings share a father but not a mother, so they can be of different races. What they have in common is his narrow, sharp, watchful gaze.

## Lessons learned from portrait prompting

1. Start with the **physical read first**: age, build, face shape, hair, facial hair, eyes, and expression.
2. Use **one strong visual anchor** when possible instead of several equal references.
3. Prefer **specific visible instructions** over broad mood language.
4. Optimize for **small-print readability**: big face, clean silhouette, minimal background, no fussy props.
5. If the first result looks good standalone but weak in the sheet, tighten the prompt toward **higher contrast, simpler shapes, fewer details, and less torso or hands**.
6. Keep the tone serious: **never parody, never celebrity likeness, never comedy**, even when using old-screen-persona inspiration.
7. **Set the age on purpose.** This ink style adds about ten years: every heavy stroke on a face reads as a wrinkle, and light hair reads as grey. Write the age as a number ("a woman of fifty, not older"), rule out hollow cheeks and a sagging jaw, and ask for folds that are "short and faint". Don't remove every line, or the same face drops to about thirty. Ask for the wrinkles you keep as "thin black ink lines", because the finish drops faint grey ones. Check the result against the age printed on the leaflet.
8. **Keep the eyes open.** "Half-lowered lids" or "looking down at the viewer" comes out as closed eyes. Write "stares straight into the viewer's eyes".
9. **Wide is not fat.** "Big, heavy, built like a prizefighter" comes out fat, with no neck and a double chin. For a strong man write "lean, without any fat", "wide, square, level shoulders" and "flat chest", leave some neck showing under the jaw, and keep one clean edge along the jaw.
10. **Sketch a new posture before you edit.** Paint it roughly on the drawing first: tilt the head, move the shoulders, add a grey sleeve and a simple hand, draw every cord from end to end. Then edit with "Redraw only her arm and her body, cleanly". Turn the shoulders far and the head turns too, so the face comes out new. To keep an approved face, put it back from the first drawing afterwards.

## Character portrait description checklist

`portrait.py` adds the ink style, framing, light and tones. Describe only what is particular to this person, in this order:
- who: race, sex, age as a number (see lesson 7), build, face shape, hair, facial hair, eyes
- clothes: period-accurate 1920s wardrobe, one or two props at most
- expression, in visible terms (raised eyebrow, crooked half-smile)
- background: the motif on the right
- what to leave out, when the style reference leaks through: "No moustache, no cigar, no tie"

Avoid colour words (brown skin, leather brown, khaki): they bring colour in. For darker skin write "skin shaded with the flat grey tone, solid black shadows and white highlights". Leave out names, backstory and mood that can't be seen.

## Location and establishing-shot guidance

Use the same house style as the approved Moe portrait for locations unless the user asks otherwise:
- stark black-and-white pulp illustration
- bold brush-and-ink linework
- thick dramatic strokes
- heavy use of negative space
- strong graphic shapes with deep blacks and clear light areas
- readable architecture and foreground-background separation
- a few strong iconic props only
- moody 1920s detective / occult-adventure atmosphere
- should feel like a lost pulp interior illustration, not a modern cinematic matte painting

Good Four Foxes location subjects include:
- detective offices
- rain-slick alleys
- occult libraries
- museum storage rooms
- dockside warehouses
- railway platforms
- manor hallways
- underground ruins
- ritual chambers
- speakeasies or back rooms

For location prompts, specify:
1. the **type of place** and why it matters in play
2. the **time of day or lighting condition**
3. the **key readable objects or structures**
4. the **mood signal**: menace, secrecy, decay, occult danger, pursuit, or false safety
5. an avoid-list that bans clutter and tiny unreadable detail

## Workflow for generating and integrating a portrait image

1. Write the description from the character's physical read, using the checklist above.
2. Draw a few seeds and pick one:
   `portrait.py draw raw.png "A Turkish harbour pilot in his 60s, ..." --seed 11`
3. Fix flaws by editing the drawing you picked, not by starting over:
   `portrait.py draw raw2.png "Replace the turtleneck with a buttoned white collar." --edit raw.png`
   The same command changes an existing fox: pass their portrait from `assets/`.
4. Flatten to the three tones and crop to 4:3. Use `--crop X,Y,WIDTH` (in pixels of the drawing) to put the eyes on the centre line, 35% of the way down:
   `portrait.py finish raw2.png assets/your-file.png --crop 60,0,900`
5. Look at it next to the eight existing portraits before going further. If it doesn't look like one of the set, redraw it.
6. Pass `portrait: "assets/your-file.png"` in the relevant `leaflet.with(...)` call and compile the sheet.
7. Export a preview PNG and inspect the actual cover panel. If it does not read well at small size, simplify the description and redraw.

## Workflow for generating a location image prompt

1. Name the place and its role in the scenario.
2. Decide whether the image is for atmosphere, clue emphasis, or scene framing.
3. Pick 3 to 5 large visual elements only.
4. Use the black-and-white pulp / negative-space house style unless asked otherwise.
5. Keep the composition readable at leaflet scale or handout scale.
6. Add an explicit avoid-list against clutter, tiny props, soft modern rendering, and text.

## Photo cards for a case

What gets a card and what a picture may show is in `case-design.md`, "Photo cards". The drawings go through `portrait.py` like the portraits:

1. Describe only what can be seen, in two or three sentences. Leave out names, backstory and anything the card text keeps open.
2. Draw with the subject that fits: `portrait.py draw raw.png "A square stone cellar, ..." --subject place`. The subjects are `person`, `place`, `object`, and `hand` for a small thing held in a hand, which shows its size.
3. Check the drawing against the case text, item by item, at full size. Most first tries that fail do so in the details below.
4. Finish it to 1600x1200, save it at 1200x900 in `assets/photo-cards/<case>/`, and compile the sheet for A4 and Letter. Each must stay one page.

What goes wrong, and what helps:
- **Counts.** "Exactly five cots in one row: one, two, three, four, five" works better than "five cots". Count fingers, stripes and windows in every drawing.
- **Writing** comes out garbled. Ask for blank signs and labels, or for one short word or number in quotes. Wipe the rest by hand and set needed words in a real font.
- **Badges** appear on every cap. Paint them out.
- **White margins** appear around some places. Ask for a drawing that "runs to all four edges of the picture, without any white margin", or crop.
- **Modern things** creep in: zipped suitcases, telephones, desk lamps. Name the 1920s version ("a leather suitcase with two straps and buckles").
- **Crowds and animals far away** get extra legs or grow into each other. Zoom in on them, or leave them out.
- **Colour** shows up for brass, gold and red eyes. The finish turns it grey, so judge the finished picture.

## Final checks for art direction

Before finishing, confirm:
- the prompt is optimized for the final printed use, not only for standalone beauty
- the composition will survive the horizontal cover slot if used on a sheet
- the prompt bans clutter and modern glossy rendering
- the final image still reads clearly once compiled into the leaflet
