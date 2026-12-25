// Mary Fox — "Bold Mary"
// The Four Foxes, 1926 · sister counterpart of Larry Fox (same role)

#import "../_character-template.typ": leaflet

#show: leaflet.with(
  // ── Colour palette ───────────────────────────────────────────────────────
  accent:      rgb("5b6941"),
  dark-accent: rgb("465132"),

  // ── Character ────────────────────────────────────────────────────────────
  name:        "Mary Fox",
  nickname:    "Bold Mary",
  description: [Mary is in her middle 40s. She's a natural explorer like her
    father, and despite her age is the most physically capable of the
    siblings. She has crossed deserts in riding breeches and dropped into
    tombs on a borrowed rope, and she has never once waited for the others
    to catch up. Her family calls her "Reckless Mary".],
  motto:       "Ladies first!",
  portrait:    "assets/mary-fox.png",

  particulars-items: (
    [She can answer any question about ancient history or artifacts, or know where to find the answer given enough time.],
    [She can fight two or three human opponents with her bare hands and win.],
    [She never misses a shot or a throw, as long as she has enough time to aim.],
    [She can swing on ropes, jump over huge gaps, and climb over huge walls. No obstacle can block her unless it is a dead end.],
    [She cannot convince, coerce, or intimidate anyone.],
    [She cannot lie convincingly, no matter the consequences.],
  ),
  play-notes: (
    [Treat obstacles as invitations. If there is a ledge, a wall, a ruin, or a relic, Mary is usually the one to go first.],
    [Offer confident expertise on old places and old things; she is often right, even when she is being impossible about it.],
    [Let her bluntness matter. Mary shines in action and exploration, not in careful persuasion.],
  ),
)
