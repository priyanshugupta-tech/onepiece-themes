#!/usr/bin/env python3
"""Convert an image into detailed 24-bit TrueColor binary (0/1) terminal art."""

import argparse
import math
from collections import deque
from pathlib import Path
from PIL import Image, ImageEnhance


def color_dist(c1: tuple[int, int, int], c2: tuple[int, int, int]) -> float:
    return math.sqrt(sum((a - b) ** 2 for a, b in zip(c1, c2)))


def boost_color(r: int, g: int, b: int) -> tuple[int, int, int]:
    """Keep dark outlines/hair readable on dark terminal backgrounds."""
    lum = 0.299 * r + 0.587 * g + 0.114 * b
    if lum < 40:
        return (min(255, r + 42), min(255, g + 42), min(255, b + 52))
    return (r, g, b)


def find_outer_bg_mask(
    pixels, width: int, height: int, bg_ref: tuple[int, int, int], threshold: float
) -> set[tuple[int, int]]:
    """Flood-fill from top/side border pixels to remove outer background without touching interior details."""
    visited: set[tuple[int, int]] = set()
    queue: deque[tuple[int, int]] = deque()

    seeds = [(x, 0) for x in range(width)] + [(0, y) for y in range(height)] + [(width - 1, y) for y in range(height)]
    for sx, sy in seeds:
        if (sx, sy) not in visited and color_dist(pixels[sx, sy], bg_ref) <= threshold:
            visited.add((sx, sy))
            queue.append((sx, sy))

    while queue:
        cx, cy = queue.popleft()
        for nx, ny in ((cx - 1, cy), (cx + 1, cy), (cx, cy - 1), (cx, cy + 1)):
            if 0 <= nx < width and 0 <= ny < height and (nx, ny) not in visited:
                if color_dist(pixels[nx, ny], bg_ref) <= threshold:
                    visited.add((nx, ny))
                    queue.append((nx, ny))
    return visited


def image_to_binary_lines(
    image_path: Path,
    width: int = 84,
    crop_top: float = 0.49,
    transparent_bg: bool = True,
    bg_threshold: float = 36.0,
) -> list[str]:
    im = Image.open(image_path).convert("RGB")
    bg_ref = im.getpixel((5, 5))

    w, h = im.size
    if crop_top > 0.0:
        im = im.crop((0, int(h * crop_top), w, h))
        w, h = im.size

    im = ImageEnhance.Sharpness(im).enhance(1.35)
    im = ImageEnhance.Color(im).enhance(1.25)
    im = ImageEnhance.Contrast(im).enhance(1.14)

    new_h = max(4, int((h / w) * width * 0.48))
    im = im.resize((width, new_h), Image.Resampling.LANCZOS)
    pixels = im.load()

    bg_mask = (
        find_outer_bg_mask(pixels, width, new_h, bg_ref, bg_threshold)
        if transparent_bg
        else set()
    )

    lines: list[str] = []
    for y in range(new_h):
        row: list[str] = []
        for x in range(width):
            if (x, y) in bg_mask:
                row.append(" ")
                continue
            r, g, b = pixels[x, y]
            lum = 0.299 * r + 0.587 * g + 0.114 * b
            # Use '1' for darker/outline/detail pixels and '0' for lighter fill pixels
            ch = "1" if lum < 140 else "0"
            br, bg, bb = boost_color(r, g, b)
            row.append(f"\x1b[38;2;{br};{bg};{bb}m{ch}")
        row.append("\x1b[0m")
        lines.append("".join(row))
    return lines


def main() -> None:
    parser = argparse.ArgumentParser(description="Convert an image to detailed TrueColor 0/1 binary art.")
    parser.add_argument("image", type=Path, help="Input image path")
    parser.add_argument("-o", "--output", type=Path, required=True, help="Output .ans file path")
    parser.add_argument("-w", "--width", type=int, default=84, help="Character width (default: 84)")
    parser.add_argument("--crop-top", type=float, default=0.49, help="Fraction of top to crop")
    args = parser.parse_args()

    art_lines = image_to_binary_lines(args.image, width=args.width, crop_top=args.crop_top)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text("\n".join(art_lines) + "\n", encoding="utf-8")
    print(f"Generated {args.output} ({args.width}x{len(art_lines)})")


if __name__ == "__main__":
    main()
