"""Option lists for oracle.py.

Every option is a blank to fill, never content. "___" marks where the case's
own nouns go. Options never stage how or when the foxes meet a node;
the GM decides that in play. A (text, weight) tuple makes an option come up more often.
"""

ODDITY = [
    "missing: a part, a page, or a person who should be there",
    "doubled: two of what should be one",
    "the wrong weight or temperature",
    "too new: fresh paint, a recent repair, clean among dirt",
    "too old: older than it can be",
    "moving or acting by itself",
    "marked by a hand: writing, a label, a fingerprint, a name",
    "damaged in a telling way: scorched, cracked, cut out",
    "locked, sealed or hidden from the wrong side",
    "avoided: people, animals or weather react to it",
    "fits nothing here: a key with no lock, a part with no machine",
    "left by someone recently: a blanket, a warm cup, a smell",
]

RUMOUR_WHO = [
    "sailors",
    "pawnbrokers",
    "children",
    "the police",
    "the old men in the tea house (or this case's equivalent)",
    "a newspaper",
    "a rival",
    "the dead person's family",
]

RUMOUR_SHAPE = [
    "it once belonged to ___",
    "it came from ___",
    "whoever ___ it, ___",
    "someone is still looking for it",
    "there were two of them",
    "it is worth ___ to ___",
    "it was seen at ___ the night before",
    "they used to work for ___",
]

NODES = {
    "person": {
        "always": [
            "name and trade",
            "one look",
            "how they talk or move",
            "what they seem to want",
        ],
        "components": {
            "mystery": [
                "will not say ___",
                "says too readily, unasked: ___",
                "lies about, badly: ___",
                "keeps asking about ___",
                "carries and hides ___",
                "is afraid of ___, and shows it",
                "owes ___ to someone",
                "contradicts themselves about ___",
            ],
            "look": [
                "hands",
                "clothes wrong for the room",
                "something they carry",
                "face or eyes",
                "posture",
                "a smell or sound they bring",
            ],
            "seems to want": [
                "get ___",
                "keep ___",
                "be rid of ___",
                "find ___",
                "stop ___",
                "be forgotten by ___",
                "be paid for ___",
                "be believed about ___",
                "get out of ___",
                "get back at ___",
                "protect ___",
                "be left alone",
                "be forgiven for ___",
                "see ___ one more time",
                "finish ___ before ___",
                "be taken seriously by ___",
            ],
            "open with": [
                "the look",
                "a habit: what they are always doing",
                "what others say about them",
                "the mystery",
            ],
        },
        "rumour_chance": 0.35,
    },
    "place": {
        "always": [
            "what usually goes on here",
            "who is around",
            "one strong sense",
            "an oddity",
        ],
        "components": {
            "sense": ["sound", "smell", "heat or cold", "light", "underfoot", "taste in the air"],
            "temperature": [
                "watched",
                "false-safe",
                "grieving",
                "celebrating",
                "hostile",
                "left in a hurry",
            ],
            "oddity": "ODDITY",
            "the oddity is": [
                "in plain sight, nobody mentions it",
                "found only by searching",
                "someone's absence",
                "a trace of a recent visit",
                "what the locals won't touch",
                "different by day and by night",
            ],
            "open with": ["the activity", "the sense", "a person", "the oddity"],
        },
        "rumour_chance": 0.35,
    },
    "object": {
        "always": [
            "what it is, size and material",
            "how it feels in the hand",
            "an oddity",
        ],
        "components": {
            "oddity": "ODDITY",
            "trace": [
                "maker's mark",
                "inscription or script",
                "owner's name or label",
                "damage",
                "repair or alteration",
                "none, deliberately removed",
            ],
            "talk": [
                ("a rumour", 4),
                "a price",
                "an expert's verdict",
                "a warning",
                "a dare or bet",
                "nobody will talk about it",
            ],
            "open with": ["what it is", "the feel", "the trace", "the oddity"],
        },
        "rumour_chance": 0.0,  # comes through "talk" instead
    },
    "event": {
        "always": [
            "one full-sentence snapshot: who, where, what went wrong",
            "open ends (never named; the board names them later)",
            "no causes, no chronology",
        ],
        "components": {
            "time": [
                "already happened",
                "still going on",
                "about to happen",
                "keeps happening",
                "happened before, long ago",
                "interrupted halfway",
            ],
            "witnesses": [
                "a crowd that misreads it",
                "one witness who ran",
                "nobody",
                "everyone saw it differently",
                "it was photographed or recorded",
                "the police came first",
            ],
        },
        "open_ends": {
            "count": [(1, 1), (2, 3), (3, 1)],
            "kind": ["an unidentified person", "an unidentified object", "another place"],
            "shows as": [
                "seen only from behind",
                "a description that fits many",
                "something carried, shape only",
                "a sound or smell from somewhere else",
                "something taken, gone",
                "a mark left on the scene",
            ],
        },
        "rumour_chance": 0.35,
    },
    "power": {
        "always": [
            "one-sentence goal, the same in every case",
            "motivation, the same in every case: the kinds of people, things and places that draw it, broad enough that any node could connect",
            "Signs here: what people can see of it in this case; never what it wants here (a want solves the case)",
        ],
        "components": {
            "face here": [
                "a servant with a title",
                "money and debts",
                "a symptom people share",
                "a rule people obey without knowing why",
                "a building or a ruin",
                "a rumour only",
            ],
            "pressure": [
                "sets a deadline",
                "escalates in public",
                "recruits someone the foxes know",
                "offers the foxes a deal",
                "removes a person from the board",
                "turns on a rival Power",
            ],
            "limit": [
                "act in daylight",
                "cross water, or a threshold",
                "touch a named thing (iron, salt, ___)",
                "lie",
                "act without a willing human",
                "be seen directly",
            ],
        },
        "rumour_chance": 0.0,
    },
}

# Phrases the check command counts across a leaflet's cards.
WATCH_PHRASES = [
    "will not say",
    "wants",
    "nobody",
    "someone",
    "has been",
    "looks like",
]
