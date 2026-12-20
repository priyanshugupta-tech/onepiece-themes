#!/usr/bin/env python3
"""Create a crisp, transparent-background 720p+ PNG for Kitty terminal display."""

import argparse
import math
from collections import deque
from pathlib import Path
from PIL import Image, ImageEnhance, ImageFilter


def color_dist(c1: tuple[int, int, int], c2: tuple[int, int, int]) -> float:
    return math.sqrt(sum((a - b) ** 2 for a, b in zip(c1, c2)))


def make_transparent_png(
    image_path: Path,
    output_path: Path,
    crop_top: float = 0.49,
    min_height: int = 720,
    bg_threshold: float = 36.0,
) -> tuple[int, int]:
    im = Image.open(image_path).convert("RGB")
    bg_ref = im.getpixel((5, 5))

    w, h = im.size
    if crop_top > 0.0:
        im = im.crop((0, int(h * crop_top), w, h))
        w, h = im.size

    if h < min_height:
        scale = min_height / h
        im = im.resize((int(w * scale), min_height), Image.Resampling.LANCZOS)
        w, h = im.size

    im = im.filter(ImageFilter.UnsharpMask(radius=1.2, percent=110, threshold=3))
    im = ImageEnhance.Color(im).enhance(1.12)

    pixels = im.load()
    visited: set[tuple[int, int]] = set()
    queue: deque[tuple[int, int]] = deque()
    seeds = (
        [(x, 0) for x in range(w)]
        + [(0, y) for y in range(h)]
        + [(w - 1, y) for y in range(h)]
    )
    for sx, sy in seeds:
        if (sx, sy) not in visited and color_dist(pixels[sx, sy], bg_ref) <= bg_threshold:
            visited.add((sx, sy))
            queue.append((sx, sy))

    while queue:
        cx, cy = queue.popleft()
        for nx, ny in ((cx - 1, cy), (cx + 1, cy), (cx, cy - 1), (cx, cy + 1)):
            if 0 <= nx < w and 0 <= ny < h and (nx, ny) not in visited:
                if color_dist(pixels[nx, ny], bg_ref) <= bg_threshold:
                    visited.add((nx, ny))
                    queue.append((nx, ny))

    rgba = im.convert("RGBA")
    alpha = Image.new("L", (w, h), 255)
    apx = alpha.load()
    for x, y in visited:
        apx[x, y] = 0

    # Slight 0.8px feather on alpha mask for smooth edges on dark terminal backgrounds
    alpha = alpha.filter(ImageFilter.GaussianBlur(radius=0.8))
    rgba.putalpha(alpha)

    # Trim transparent margins cleanly
    bbox = rgba.getbbox()
    if bbox:
        rgba = rgba.crop(bbox)

    output_path.parent.mkdir(parents=True, exist_ok=True)
    rgba.save(output_path, format="PNG", optimize=True)
    return rgba.size


def main() -> None:
    parser = argparse.ArgumentParser(description="Generate a 720p+ transparent PNG banner.")
    parser.add_argument("image", type=Path, help="Input image path")
    parser.add_argument("-o", "--output", type=Path, required=True, help="Output PNG path")
    parser.add_argument("--crop-top", type=float, default=0.49, help="Fraction of top to crop")
    parser.add_argument("--min-height", type=int, default=720, help="Minimum output height in px")
    args = parser.parse_args()

    out_w, out_h = make_transparent_png(
        args.image, args.output, crop_top=args.crop_top, min_height=args.min_height
    )
    print(f"Generated {args.output} ({out_w}x{out_h} RGBA)")


if __name__ == "__main__":
    main()
