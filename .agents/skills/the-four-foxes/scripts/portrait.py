#!/usr/bin/env python3
"""Draw a character portrait or a photo card picture in the Four Foxes house style.

The set stays consistent because every portrait shares the same model, the same
style reference (assets/portrait-style.png), the same brief (STYLE and RULES
below) and the same finish. Change one of those and all of them need redrawing.

  portrait.py draw raw.png "A Turkish harbour pilot in his 60s, ..." [--seed 11]
  portrait.py draw raw.png "Give her a cloche hat." --edit assets/lisa-fox.png
  portrait.py draw raw.png "a flooded crypt, ..." --subject place
  portrait.py finish raw.png assets/pilot.png [--crop X,Y,WIDTH]

draw    writes a 1024 x 768 raw drawing. Describe the person, the clothes, the
        expression and the background; the ink style is added for you. Try a few
        seeds and keep the best. With --edit, describe only what should change.
        --subject is for the photo cards: person (anyone but a fox), place,
        object, or hand (a small object in a hand, which shows its size).
finish  cuts the raw drawing to exactly three tones (ink, wash, paper) and to
        4:3 at 1600 x 1200. --crop picks a 4:3 area of the raw, in raw pixels.

draw needs no GPU: about 10 GB of free RAM, a 16 GB download on first use, and
4 to 5 minutes a portrait on 4 CPU cores.
  pip install torch diffusers transformers accelerate opencv-python-headless
"""
import argparse
import gc
from pathlib import Path

import cv2
import numpy as np

ROOT = Path(__file__).resolve().parents[4]
STYLE_REFERENCE = ROOT / "assets" / "portrait-style.png"

# FLUX.2 [klein] 4B: open weights, Apache 2.0. Pinned, so seeds keep their meaning.
MODEL = "black-forest-labs/FLUX.2-klein-4B"
REVISION = "e7b7dc27f91deacad38e78976d1f2b499d76a294"

STYLE = (
    "Black-and-white ink drawing. Draw a different person in exactly the same ink style as the "
    "reference image: the same bold brush-and-ink linework and line weight, the same solid black "
    "shadows, the same flat light-grey shadow shapes on white, the same tight head-and-shoulders "
    "framing with the face filling the picture, the same strong light from the upper right leaving "
    "the left side of the face in shadow. The new person: "
)
# The photo cards show other people, places and objects in the same ink.
INK_STYLE = (
    "exactly the same ink style as the reference image: the same bold brush-and-ink linework and line weight, "
    "the same solid black shadows, the same flat light-grey shadow shapes on white"
)
NOT_THE_MAN = "Use the reference image only for its ink technique and do not draw the man in it. Draw in " + INK_STYLE
SUBJECTS = {
    "fox": STYLE,
    "person": (
        "Black-and-white ink drawing. Draw a different person in " + INK_STYLE + ", the same tight "
        "head-and-shoulders framing with the face filling the picture, the same strong light from the upper right "
        "leaving the left side of the face in shadow. Natural, realistic, dignified features. The new person: "
    ),
    "place": (
        "Black-and-white ink drawing of a place, with no person in the foreground. " + NOT_THE_MAN + ". A wide view "
        "with deep perspective, a few large simple shapes, big areas of solid black and clean white, readable when "
        "printed very small. The place: "
    ),
    "object": (
        "Black-and-white ink drawing of a single object, with no person. " + NOT_THE_MAN + ". A close-up that fills "
        "the picture, centred, strong light from the upper right, on a plain pure white background with one flat "
        "light-grey cast shadow, readable when printed very small. The object: "
    ),
    "hand": (
        "Black-and-white ink drawing of a hand holding a small object, seen very close, with no face and no body. "
        + NOT_THE_MAN + ". Strong light from the upper right, on a plain pure white background, readable when "
        "printed very small. The hand and the object: "
    ),
}
EDIT = (
    "Edit this black-and-white ink drawing. Keep the same person, the same face, expression and pose, "
    "the same framing, the same background, the same bold brush-and-ink linework and solid black shadows, "
    "and every flat light-grey area exactly where it is, including the grey shading on the skin. "
    "Change only this: "
)
FAMILY_LOOK = " Narrow, sharp, watchful eyes. 1926 clothing."  # the siblings' shared gaze
RULES = (
    " Strictly monochrome like a newspaper printing plate: "
    "only solid black, white and one flat light grey, no colour anywhere. No text, no signature, no border."
)

# The three tones, as RGB. Paper is the leaflets' manila (see _style.typ).
INK, WASH, PAPER = (0x1A, 0x17, 0x14), (0xCD, 0xC5, 0xB4), (0xF6, 0xEF, 0xDF)
SIZE = (1600, 1200)


def draw(out, description, seed, edit, subject):
    import torch
    from diffusers import Flux2KleinPipeline
    from huggingface_hub import snapshot_download
    from PIL import Image, ImageOps

    path = snapshot_download(MODEL, revision=REVISION, ignore_patterns=["flux-2-*.safetensors", "*.jpg"])
    look = FAMILY_LOOK if subject == "fox" else ""
    prompt = (EDIT if edit else SUBJECTS[subject]) + description.strip() + look + RULES
    # Autocontrast turns a finished portrait's ink and paper back into pure black and white.
    reference = ImageOps.autocontrast(Image.open(edit or STYLE_REFERENCE).convert("L")).convert("RGB")
    reference = reference.resize((1024, 768) if edit else (768, 576), Image.LANCZOS)

    # The text encoder and the image model don't fit in 16 GB together: load one, then the other.
    with torch.inference_mode():
        pipe = Flux2KleinPipeline.from_pretrained(path, transformer=None, vae=None, dtype=torch.bfloat16)
        embeds = pipe.encode_prompt(prompt)[0]
        del pipe
        gc.collect()
        pipe = Flux2KleinPipeline.from_pretrained(path, text_encoder=None, tokenizer=None, dtype=torch.bfloat16)
        image = pipe(image=reference, prompt_embeds=embeds, width=1024, height=768, num_inference_steps=4,
                     guidance_scale=1.0, generator=torch.Generator().manual_seed(seed)).images[0]
    image.save(out)


def drop_specks(mask, area, reach):
    """Remove blobs smaller than `area` px, unless a larger blob is within `reach` px (a broken line)."""
    count, labels, stats, _ = cv2.connectedComponentsWithStats(mask.astype(np.uint8), connectivity=8)
    keep = stats[:, 4] >= area
    keep[0] = False
    near = cv2.dilate(keep[labels].astype(np.uint8), np.ones((reach, reach), np.uint8)) > 0
    keep[np.unique(labels[near & (labels > 0)])] = True
    return keep[labels]


def flatten(grey, ink_cut=92, wash_cut=232, scale=4):
    """Split a greyscale drawing into ink and wash masks (0..1) at twice its size.

    Both cuts are hard, at 4x, then averaged down: smooth edges, no tones in between.
    """
    h, w = grey.shape
    large = (w * scale, h * scale)

    def enlarge(image, how=cv2.INTER_CUBIC):
        return cv2.resize(image, large, interpolation=how)

    grey = cv2.bilateralFilter(grey, 5, 30, 2)
    tone = cv2.medianBlur(grey, 11).astype(np.float32)  # the general tone around each pixel

    # Lines are cut at ink_cut. A textured mid-grey area would break up into speckle there,
    # so it goes wholly to ink or wholly to wash, whichever is nearer.
    cut = np.where(tone < 80, np.maximum(ink_cut, tone + 30), np.minimum(ink_cut, tone * 0.62))
    big = cv2.GaussianBlur(enlarge(grey), (0, 0), scale * 0.32)
    ink = drop_specks(big < enlarge(cut.astype(np.float32), cv2.INTER_LINEAR), scale * scale * 7, scale * 5)

    # Judge the wash with the lines painted out, so grain and halos beside lines don't turn grey.
    lines = cv2.dilate((grey < ink_cut + 45).astype(np.uint8), np.ones((3, 3), np.uint8))
    flat = cv2.medianBlur(cv2.inpaint(grey, lines, 3, cv2.INPAINT_TELEA), 7)
    flat = cv2.GaussianBlur(enlarge(flat), (0, 0), scale * 0.9)
    middle = enlarge(((tone >= 80) & (tone < 190)).astype(np.float32), cv2.INTER_LINEAR) > 0.5
    # Clean white in the drawing stays paper (a window slat between black ones), unless it is a thin halo.
    white = cv2.morphologyEx((enlarge(grey) > 240).astype(np.uint8), cv2.MORPH_OPEN,
                             cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (scale * 2 + 1, scale * 2 + 1)))
    wash = drop_specks(((flat < wash_cut) | middle) & (white == 0), scale * scale * 60, 1)
    wash = ~drop_specks(~wash, scale * scale * 40, 1)

    half = (w * 2, h * 2)
    return [cv2.resize(m.astype(np.float32), half, interpolation=cv2.INTER_AREA) for m in (ink, wash)]


def finish(raw, out, crop):
    grey = cv2.cvtColor(cv2.imread(str(raw)), cv2.COLOR_BGR2GRAY)
    h, w = grey.shape
    x, y, width = crop or ((w - h * 4 / 3) / 2, 0, h * 4 / 3)
    if h != 768:  # flatten() is tuned for the size draw writes
        grey = cv2.resize(grey, (round(w * 768 / h), 768), interpolation=cv2.INTER_AREA if h > 768 else cv2.INTER_CUBIC)
    ink, wash = flatten(grey)
    k = 2 * 768 / h
    box = np.s_[round(y * k):round((y + width * 0.75) * k), round(x * k):round((x + width) * k)]
    ink, wash = [cv2.resize(m[box], SIZE, interpolation=cv2.INTER_AREA)[..., None] for m in (ink, wash)]
    ground = wash * np.float32(WASH) + (1 - wash) * np.float32(PAPER)
    image = (ink * np.float32(INK) + (1 - ink) * ground).round().astype(np.uint8)
    cv2.imwrite(str(out), image[..., ::-1], [cv2.IMWRITE_PNG_COMPRESSION, 9])


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    commands = parser.add_subparsers(dest="command", required=True)
    p = commands.add_parser("draw")
    p.add_argument("out")
    p.add_argument("description")
    p.add_argument("--seed", type=int, default=11)
    p.add_argument("--edit", metavar="PORTRAIT", help="change this portrait instead of drawing a new person")
    p.add_argument("--subject", choices=SUBJECTS, default="fox")
    p = commands.add_parser("finish")
    p.add_argument("raw")
    p.add_argument("out")
    p.add_argument("--crop", type=lambda s: [float(v) for v in s.split(",")], metavar="X,Y,WIDTH")
    args = parser.parse_args()
    if args.command == "draw":
        draw(args.out, args.description, args.seed, args.edit, args.subject)
    else:
        finish(args.raw, args.out, args.crop)


if __name__ == "__main__":
    main()
