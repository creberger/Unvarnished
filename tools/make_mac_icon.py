"""Make the Mac icon sizes from the iPhone icon: a rounded tile with clear space and a soft shadow.

Usage: python tools/make_mac_icon.py   (run it again whenever AppIcon.png changes)
Needs Pillow.
"""
import json
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter

ICONS = Path(__file__).parent.parent / "OneTrueThing/Assets.xcassets/AppIcon.appiconset"
CANVAS, TILE, RADIUS = 1024, 824, 185  # Apple's Mac icon grid


def main():
    art = Image.open(ICONS / "AppIcon.png").convert("RGB").resize((TILE, TILE), Image.LANCZOS)
    mask = Image.new("L", (TILE * 4, TILE * 4), 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, TILE * 4 - 1, TILE * 4 - 1), RADIUS * 4, fill=255)
    mask = mask.resize((TILE, TILE), Image.LANCZOS)

    edge = (CANVAS - TILE) // 2
    alpha = Image.new("L", (CANVAS, CANVAS), 0)
    alpha.paste(mask.point(lambda v: v * 3 // 10), (edge, edge + 10))
    icon = Image.new("RGBA", (CANVAS, CANVAS), (0, 0, 0, 0))
    icon.putalpha(alpha.filter(ImageFilter.GaussianBlur(10)))
    tile = Image.new("RGBA", (CANVAS, CANVAS), (0, 0, 0, 0))
    tile.paste(art, (edge, edge), mask)
    icon = Image.alpha_composite(icon, tile)

    for px in (16, 32, 64, 128, 256, 512, 1024):
        icon.resize((px, px), Image.LANCZOS).save(ICONS / f"mac-{px}.png")

    images = [{"filename": "AppIcon.png", "idiom": "universal", "platform": "ios", "size": "1024x1024"}]
    for pt in (16, 32, 128, 256, 512):
        for scale in (1, 2):
            images.append({"filename": f"mac-{pt * scale}.png", "idiom": "mac",
                           "scale": f"{scale}x", "size": f"{pt}x{pt}"})
    contents = {"images": images, "info": {"author": "xcode", "version": 1}}
    (ICONS / "Contents.json").write_text(json.dumps(contents, indent=2, separators=(",", " : ")) + "\n")


if __name__ == "__main__":
    main()
