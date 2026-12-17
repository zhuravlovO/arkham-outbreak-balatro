"""
Arkham Outbreak — Sprite Atlas Builder
Drop your generated card art images into tools/raw_art/ using the filenames below,
then run:
    python tools/build_sprites.py

Expected filenames in tools/raw_art/:
  Jokers (71x95 aspect ratio):
    0_silver_age.png
    1_mobster.png
    2_tourist.png
    3_pale_man.png
    4_serious_house.png
    5_digital_parasite.png
    6_batman_laughs.png
    7_emperor.png

  Consumables (optional):
    smilex.png
    antidote.png

  Deck Back (optional):
    arkham_deck.png

Requires Pillow: pip install pillow
"""

import os
from PIL import Image, ImageOps, ImageDraw

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RAW_DIR = os.path.join(ROOT, "tools", "raw_art")
DIR_1X = os.path.join(ROOT, "assets", "1x")
DIR_2X = os.path.join(ROOT, "assets", "2x")

JOKER_FILES = [
    "0_silver_age.png",
    "1_mobster.png",
    "2_tourist.png",
    "3_pale_man.png",
    "4_serious_house.png",
    "5_digital_parasite.png",
    "6_batman_laughs.png",
    "7_emperor.png",
]

CONSUMABLE_FILES = ["smilex.png", "antidote.png"]

def process_card(path, w=71, h=95, border_color=(46, 204, 113)):
    img = Image.open(path).convert("RGBA")
    # Center-crop to exact 71:95 aspect ratio, then pixelate to 1x Balatro resolution
    fitted = ImageOps.fit(img, (w, h), method=Image.Resampling.LANCZOS)
    draw = ImageDraw.Draw(fitted)
    draw.rectangle([0, 0, w - 1, h - 1], outline=border_color, width=2)
    return fitted

def build_atlas(filenames, out_name, border_color=(46, 204, 113)):
    existing_1x_path = os.path.join(DIR_1X, out_name)
    atlas = Image.open(existing_1x_path).convert("RGBA") if os.path.exists(existing_1x_path) else Image.new("RGBA", (71 * len(filenames), 95))
    updated = 0
    for idx, fname in enumerate(filenames):
        fpath = os.path.join(RAW_DIR, fname)
        if os.path.exists(fpath):
            tile = process_card(fpath, 71, 95, border_color)
            atlas.paste(tile, (idx * 71, 0))
            updated += 1
            print(f"[OK] Packed {fname} -> {out_name} slot {idx}")
    if updated > 0:
        atlas.save(os.path.join(DIR_1X, out_name))
        atlas_2x = atlas.resize((atlas.width * 2, atlas.height * 2), Image.Resampling.NEAREST)
        atlas_2x.save(os.path.join(DIR_2X, out_name))
        print(f"Saved updated 1x & 2x {out_name} ({updated} tiles updated).")
    else:
        print(f"[SKIP] No custom images found in tools/raw_art/ for {out_name}.")

if __name__ == "__main__":
    build_atlas(JOKER_FILES, "jokers.png", border_color=(46, 204, 113))
    build_atlas(CONSUMABLE_FILES, "consumables.png", border_color=(52, 152, 219))
    build_atlas(["arkham_deck.png"], "decks.png", border_color=(155, 89, 182))
