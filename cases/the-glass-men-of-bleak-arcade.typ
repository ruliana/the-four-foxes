// Case Leaflet — The Four Foxes, 1926
// The Glass Men of Bleak Arcade
//
// Layout and print instructions live in ../_case-template.typ.

#import "../_case-template.typ": case-leaflet

#show: case-leaflet.with(
  // ── Colour palette ───────────────────────────────────────────────────────
  accent:      rgb("655b73"),
  dark-accent: rgb("453d52"),
  dim:         rgb("69636f"),
  footer-dim:  rgb("77717e"),
  text-col:    rgb("201d22"),

  // ── Cover ────────────────────────────────────────────────────────────────
  title:       ("The Glass Men", "of Bleak Arcade"),
  tagline:     ["Wet tram rails, bottled memories, porcelain hands, and manufactured souls trying not to die on schedule."],
  summary:     [Several artificial persons have fled the laboratory that made them after learning how little life was allotted to them. The city is told they are dangerous defects; the truth is that they are asking the wrong men for more time.],
  use-when:    [Use it when you want rain-slick noir, moral pursuit, and the eerie dignity of something built to imitate a human deciding not to.],

  // ── Flap: other seeds ───────────────────────────────────────────────────────────
  seeds-intro: [This one can be a manhunt, a doomed romance, or a labor conspiracy. Start elsewhere and the case stops resembling its source almost at once.],
  seeds: (
    ("Manhunt Seed", [The Copy Hunter + Bleak Arcade + The Celluloid Identity Card. Closest to the film: fugitives in the rain, a hunter on their heels, and the question of who counts as a person.]),
    ("Romance Seed", [The Runaway Chorus Girl + The Photographic Studio + The Wax Memory Cylinder. A sadder case of stolen pasts, invented intimacy, and lives built from second-hand recollection.]),
    ("Labor Seed", [The Patent Bureau + The Dynamo Basement + The Radium Heart Battery. The case turns toward industrial secrecy, disposable workers, and whether manufactured labor can refuse.]),
  ),

  // ── Premise ──────────────────────────────────────────────────────────────
  premise: [A private bureau has been building human copies from celluloid, wax, porcelain, galvanic tissue, and carefully purchased memories. Now several of the copies are loose in the city, desperate to find their maker before their brief allotted span burns out. The official response is a polite lie backed by revolvers: defective property must be retired before the public learns what has been sold in secret.],
  tone: (
    [Rain on electric signs, hot projector dust, perfume in lift cages, tram sparks over puddles, and rooms lit too brightly for comfort.],
    [Noir pursuit in the foreground; industrial blasphemy and fragile personhood underneath it.],
  ),
  events: (
    ("The Rooftop Flight", [a chase over wet glass roofing while the market below mistakes panic for entertainment.]),
    ("The Hotel Anatomist Opened Up", [silk sheets, surgical tools, and one dead expert who has been searched as carefully as a filing cabinet.]),
    ("The Laboratory Blackout", [dynamos failing, emergency lamps glowing violet, and locked drawers hanging open by the time power returns.]),
  ),
  powers: (
    ("The Patent Bureau", [keep artificial labor secret until it can be monetized without scandal.]),
    ("The Runaway Copies", [find their maker, prolong themselves, and choose who they will be before the spark runs out.]),
    ("The Mnemonic Market", [steal, bottle, and resell memory as class, alibi, and identity.]),
  ),

  // ── People · Places · Objects ────────────────────────────────────────────
  people: (
    ("The Copy Hunter", [Raincoat, soft hat, sleepless eyes, and the habit of studying hands before faces. He moves like a policeman and thinks like a man trying not to become a machine himself.]),
    ("The Runaway Chorus Girl", [Pinned curls, fox-fur collar, perfect smile one moment, raw panic the next. Her beauty is precise enough to seem rehearsed, which only makes the fear more convincing.]),
    ("The Memory Surgeon", [Clean cuffs, silver spectacles, and a surgeon's gentleness applied to questions no one should ask aloud.]),
    ("The Tycoon Engineer", [Patent-leather shoes, immaculate gloves, and the cultivated warmth of a host who believes ownership is the natural form of affection.]),
    ("The Hotel Pianist", [Thin wrists, nicotine fingers, cheap dinner jacket, and a face that has spent too long watching reflections instead of people.]),
  ),
  places: (
    ("Bleak Arcade", [Glass roofing, electric signs, wet paving, shuttered stalls, and a constant half-echo from footsteps and rainwater alike. Bright, public, and lonely.]),
    ("The Photographic Studio", [Painted backdrops, hot lamps, powder, chemical trays, and faces pinned in silver nitrate along one whole wall.]),
    ("The Dynamo Basement", [Brick sweat, humming generators, insulated cables, and a metallic tang that settles on the tongue before the lights flicker.]),
    ("The Municipal Archive", [Steel drawers, dust cloths, reference lamps, and enough paper to bury a life twice over. Official, dry, and built for forgetting by classification.]),
    ("The Rain Hotel Roof", [Water tanks, neonless sign frames, slate tiles, and the city's tram wires humming just beyond the parapet. High, slick, and terminal.]),
  ),
  objects: (
    ("The Celluloid Identity Card", [A translucent card with black lettering sealed within it, warm at the edges, and flexible enough to feel wrong in the fingers.]),
    ("The Wax Memory Cylinder", [A brown recording cylinder wrapped in tissue, faintly perfumed, and marked by a fingerprint pressed deep before the wax cooled.]),
    ("The Radium Heart Battery", [A palm-sized metal capsule ribbed for grip, ticking softly inside, with a viewing slit that shows a poisonous blue-green pulse.]),
    ("The Iris-Shutter Glass Eye", [A blown-glass eye with a brass shutter mechanism nested inside the pupil, beautiful and unmistakably made.]),
    ("The Unfinished Porcelain Hand", [Pale ceramic fingers joined to a wire wrist armature, smooth everywhere except one thumb left rough with tool marks.]),
  ),
)
