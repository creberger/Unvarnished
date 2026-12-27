"""Make the Mac app icon sizes from the iPhone icon: a rounded tile with the usual Mac margin and shadow.

Usage: python tools/make_mac_icon.py
Needs Pillow. Rerun it after changing AppIcon.png.
"""
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter

ICONS = Path(__file__).parent.parent / "OneTrueThing/Assets.xcassets/AppIcon.appiconset"
CANVAS, TILE, RADIUS = 1024, 824, 185
SS = 4  # supersample for smooth corners

mask = Image.new("L", (TILE * SS, TILE * SS), 0)
ImageDraw.Draw(mask).rounded_rectangle([0, 0, TILE * SS - 1, TILE * SS - 1], radius=RADIUS * SS, fill=255)
mask = mask.resize((TILE, TILE), Image.LANCZOS)
tile = Image.open(ICONS / "AppIcon.png").convert("RGB").resize((TILE, TILE), Image.LANCZOS)

margin = (CANVAS - TILE) // 2
shadow = Image.new("L", (CANVAS, CANVAS), 0)
shadow.paste(mask.point(lambda v: v * 0.3), (margin, margin + 12))
icon = Image.new("RGBA", (CANVAS, CANVAS), (0, 0, 0, 0))
icon.putalpha(shadow.filter(ImageFilter.GaussianBlur(12)))
rounded = Image.new("RGBA", (CANVAS, CANVAS), (0, 0, 0, 0))
rounded.paste(tile, (margin, margin), mask)
icon = Image.alpha_composite(icon, rounded)

for size in (16, 32, 64, 128, 256, 512, 1024):
    icon.resize((size, size), Image.LANCZOS).save(ICONS / f"mac-{size}.png")
