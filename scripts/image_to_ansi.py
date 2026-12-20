#!/usr/bin/env python3
"""Convert an image into 24-bit TrueColor ANSI half-block art for the terminal."""

import argparse
import math
from pathlib import Path
from PIL import Image


def color_dist(c1: tuple[int, int, int], c2: tuple[int, int, int]) -> float:
    return math.sqrt(sum((a - b) ** 2 for a, b in zip(c1, c2)))


def image_to_ansi(
    image_path: Path,
    width: int = 48,
    crop_top: float = 0.0,
    transparent_bg: bool = False,
    bg_threshold: float = 34.0,
) -> str:
    im = Image.open(image_path).convert("RGB")
    bg_ref = im.getpixel((5, 5))

    w, h = im.size
    if crop_top > 0.0:
        im = im.crop((0, int(h * crop_top), w, h))
        w, h = im.size

    new_h = max(2, int((h / w) * width))
    if new_h % 2 != 0:
        new_h += 1

    im = im.resize((width, new_h), Image.Resampling.LANCZOS)
    pixels = im.load()

    lines: list[str] = []
    for y in range(0, new_h, 2):
        row: list[str] = []
        for x in range(width):
            top = pixels[x, y]
            bot = pixels[x, y + 1]
            top_bg = transparent_bg and color_dist(top, bg_ref) < bg_threshold
            bot_bg = transparent_bg and color_dist(bot, bg_ref) < bg_threshold

            if top_bg and bot_bg:
                row.append("\x1b[0m ")
            elif top_bg:
                row.append(f"\x1b[49;38;2;{bot[0]};{bot[1]};{bot[2]}m▄")
            elif bot_bg:
                row.append(f"\x1b[49;38;2;{top[0]};{top[1]};{top[2]}m▀")
            else:
                row.append(
                    f"\x1b[38;2;{top[0]};{top[1]};{top[2]}m"
                    f"\x1b[48;2;{bot[0]};{bot[1]};{bot[2]}m▀"
                )
        row.append("\x1b[0m")
        lines.append("".join(row))
    return "\n".join(lines) + "\n"


def main() -> None:
    parser = argparse.ArgumentParser(description="Convert an image to TrueColor ANSI terminal art.")
    parser.add_argument("image", type=Path, help="Input image path")
    parser.add_argument("-o", "--output", type=Path, required=True, help="Output .ans file path")
    parser.add_argument("-w", "--width", type=int, default=48, help="Terminal character width (default: 48)")
    parser.add_argument("--crop-top", type=float, default=0.0, help="Fraction of top to crop (0.0-0.9)")
    parser.add_argument("--transparent-bg", action="store_true", help="Make corner background color transparent")
    args = parser.parse_args()

    ansi = image_to_ansi(
        args.image,
        width=args.width,
        crop_top=args.crop_top,
        transparent_bg=args.transparent_bg,
    )
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(ansi, encoding="utf-8")
    print(f"Generated {args.output} ({args.width} cols)")


if __name__ == "__main__":
    main()
