#!/usr/bin/env python3
"""Convert an image into vivid 24-bit TrueColor dense ASCII character art."""

import argparse
import math
from pathlib import Path
from PIL import Image, ImageEnhance

# All characters are visually dense so bright areas (hat, face, arm) stay vivid
DENSE_RAMP = "@#WMB8&%$0QOKXHZUVYJLCTI*=+"


def color_dist(c1: tuple[int, int, int], c2: tuple[int, int, int]) -> float:
    return math.sqrt(sum((a - b) ** 2 for a, b in zip(c1, c2)))


def boost_color(r: int, g: int, b: int) -> tuple[int, int, int]:
    """Ensure dark outlines/hair remain clearly visible on dark terminal backgrounds."""
    lum = 0.299 * r + 0.587 * g + 0.114 * b
    if lum < 45:
        return (min(255, r + 55), min(255, g + 55), min(255, b + 65))
    return (r, g, b)


def image_to_ascii_lines(
    image_path: Path,
    width: int = 56,
    crop_top: float = 0.50,
    transparent_bg: bool = True,
    bg_threshold: float = 56.0,
) -> list[str]:
    im = Image.open(image_path).convert("RGB")
    bg_ref = im.getpixel((5, 5))

    w, h = im.size
    if crop_top > 0.0:
        im = im.crop((0, int(h * crop_top), w, h))
        w, h = im.size

    # Boost saturation & contrast slightly so colors pop in terminal characters
    im = ImageEnhance.Color(im).enhance(1.35)
    im = ImageEnhance.Contrast(im).enhance(1.18)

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
            idx = int((1.0 - lum / 255.0) * (len(DENSE_RAMP) - 1))
            ch = DENSE_RAMP[max(0, min(len(DENSE_RAMP) - 1, idx))]
            br, bg, bb = boost_color(r, g, b)
            row.append(f"\x1b[38;2;{br};{bg};{bb}m{ch}")
        row.append("\x1b[0m")
        lines.append("".join(row))
    return lines


def main() -> None:
    parser = argparse.ArgumentParser(description="Convert an image to vivid TrueColor ASCII art.")
    parser.add_argument("image", type=Path, help="Input image path")
    parser.add_argument("-o", "--output", type=Path, required=True, help="Output .ans file path")
    parser.add_argument("-w", "--width", type=int, default=56, help="Character width (default: 56)")
    parser.add_argument("--crop-top", type=float, default=0.50, help="Fraction of top to crop")
    args = parser.parse_args()

    art_lines = image_to_ascii_lines(args.image, width=args.width, crop_top=args.crop_top)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text("\n".join(art_lines) + "\n", encoding="utf-8")
    print(f"Generated {args.output} ({args.width}x{len(art_lines)})")


if __name__ == "__main__":
    main()
