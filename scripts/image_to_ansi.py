#!/usr/bin/env python3
"""Convert an image into 24-bit TrueColor ASCII character art and compose a side-by-side terminal banner."""

import argparse
import math
from pathlib import Path
from PIL import Image

ASCII_RAMP = " .:-=+*#%@"


def color_dist(c1: tuple[int, int, int], c2: tuple[int, int, int]) -> float:
    return math.sqrt(sum((a - b) ** 2 for a, b in zip(c1, c2)))


def boost_color(r: int, g: int, b: int) -> tuple[int, int, int]:
    """Slightly boost dark colors so outlines/hair remain visible on dark terminals."""
    lum = 0.299 * r + 0.587 * g + 0.114 * b
    if lum < 35:
        return (min(255, r + 40), min(255, g + 40), min(255, b + 48))
    return (r, g, b)


def image_to_ascii_lines(
    image_path: Path,
    width: int = 52,
    crop_top: float = 0.50,
    transparent_bg: bool = True,
    bg_threshold: float = 38.0,
) -> list[str]:
    im = Image.open(image_path).convert("RGB")
    bg_ref = im.getpixel((5, 5))

    w, h = im.size
    if crop_top > 0.0:
        im = im.crop((0, int(h * crop_top), w, h))
        w, h = im.size

    # Terminal characters are roughly twice as tall as they are wide (aspect ~0.48)
    new_h = max(4, int((h / w) * width * 0.48))
    im = im.resize((width, new_h), Image.Resampling.LANCZOS)
    pixels = im.load()

    lines: list[str] = []
    for y in range(new_h):
        row: list[str] = []
        for x in range(width):
            r, g, b = pixels[x, y]
            if transparent_bg and color_dist((r, g, b), bg_ref) < bg_threshold:
                row.append(" ")
                continue
            lum = 0.299 * r + 0.587 * g + 0.114 * b
            # Map luminance to dense-to-light ramp (keep outlines dense with '#')
            idx = int((1.0 - lum / 255.0) * (len(ASCII_RAMP) - 1))
            ch = ASCII_RAMP[max(1, min(len(ASCII_RAMP) - 1, idx))]
            br, bg, bb = boost_color(r, g, b)
            row.append(f"\x1b[38;2;{br};{bg};{bb}m{ch}")
        row.append("\x1b[0m")
        lines.append("".join(row))
    return lines


def main() -> None:
    parser = argparse.ArgumentParser(description="Convert an image to TrueColor ASCII art.")
    parser.add_argument("image", type=Path, help="Input image path")
    parser.add_argument("-o", "--output", type=Path, required=True, help="Output .ans file path")
    parser.add_argument("-w", "--width", type=int, default=52, help="Character width (default: 52)")
    parser.add_argument("--crop-top", type=float, default=0.50, help="Fraction of top to crop")
    args = parser.parse_args()

    art_lines = image_to_ascii_lines(args.image, width=args.width, crop_top=args.crop_top)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text("\n".join(art_lines) + "\n", encoding="utf-8")
    print(f"Generated {args.output} ({args.width}x{len(art_lines)})")


if __name__ == "__main__":
    main()
