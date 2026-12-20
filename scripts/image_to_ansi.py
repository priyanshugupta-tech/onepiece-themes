#!/usr/bin/env python3
"""Convert an image into high-detail TrueColor terminal art (quadrant 2x2, braille 2x4, or binary 0/1)."""

import argparse
import math
from collections import deque
from pathlib import Path
from PIL import Image, ImageEnhance

# 4-bit mask: bit0=TL(1), bit1=TR(2), bit2=BL(4), bit3=BR(8) -> foreground glyph
QUADRANT_CHARS = [
    " ", "▘", "▝", "▀",
    "▖", "▌", "▞", "▛",
    "▗", "▚", "▐", "▜",
    "▄", "▙", "▟", "█",
]

BRAILLE_BITS = (
    (0, 0, 0x01), (0, 1, 0x02), (0, 2, 0x04), (1, 0, 0x08),
    (1, 1, 0x10), (1, 2, 0x20), (0, 3, 0x40), (1, 3, 0x80),
)


def color_dist(c1: tuple[int, int, int], c2: tuple[int, int, int]) -> float:
    return math.sqrt(sum((a - b) ** 2 for a, b in zip(c1, c2)))


def mean_rgb(colors: list[tuple[int, int, int]]) -> tuple[int, int, int]:
    n = len(colors)
    return (
        sum(c[0] for c in colors) // n,
        sum(c[1] for c in colors) // n,
        sum(c[2] for c in colors) // n,
    )


def sse(colors: list[tuple[int, int, int]]) -> float:
    if len(colors) <= 1:
        return 0.0
    m = mean_rgb(colors)
    return sum((c[0] - m[0]) ** 2 + (c[1] - m[1]) ** 2 + (c[2] - m[2]) ** 2 for c in colors)


def find_outer_bg_mask(
    pixels, width: int, height: int, bg_ref: tuple[int, int, int], threshold: float
) -> set[tuple[int, int]]:
    """Flood-fill from borders to remove outer background without touching interior details."""
    visited: set[tuple[int, int]] = set()
    queue: deque[tuple[int, int]] = deque()
    seeds = (
        [(x, 0) for x in range(width)]
        + [(0, y) for y in range(height)]
        + [(width - 1, y) for y in range(height)]
    )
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


def prepare_image(
    image_path: Path, sub_w: int, sub_h: int, crop_top: float, bg_threshold: float
):
    im = Image.open(image_path).convert("RGB")
    bg_ref = im.getpixel((5, 5))
    w, h = im.size
    if crop_top > 0.0:
        im = im.crop((0, int(h * crop_top), w, h))

    im = ImageEnhance.Sharpness(im).enhance(1.30)
    im = ImageEnhance.Color(im).enhance(1.22)
    im = ImageEnhance.Contrast(im).enhance(1.10)
    im = im.resize((sub_w, sub_h), Image.Resampling.LANCZOS)
    pixels = im.load()
    bg_mask = find_outer_bg_mask(pixels, sub_w, sub_h, bg_ref, bg_threshold)
    return pixels, bg_mask


def render_quadrant(
    image_path: Path, width: int = 60, crop_top: float = 0.49, bg_threshold: float = 36.0
) -> list[str]:
    """Render 2x2 subpixels per cell (4x effective resolution) with optimal 2-color splits."""
    im_probe = Image.open(image_path)
    w, h = im_probe.size
    eff_h = h * (1.0 - crop_top)
    rows = max(4, int((eff_h / w) * width * 0.48))

    sub_w, sub_h = width * 2, rows * 2
    pixels, bg_mask = prepare_image(image_path, sub_w, sub_h, crop_top, bg_threshold)

    lines: list[str] = []
    for y in range(0, sub_h, 2):
        row: list[str] = []
        for x in range(0, sub_w, 2):
            coords = ((x, y), (x + 1, y), (x, y + 1), (x + 1, y + 1))
            fg_mask = 0
            fg_colors: list[tuple[int, int, int]] = []
            all_colors: list[tuple[int, int, int]] = []

            for bit, (px, py) in enumerate(coords):
                c = pixels[px, py]
                all_colors.append(c)
                if (px, py) not in bg_mask:
                    fg_mask |= 1 << bit
                    fg_colors.append(c)

            if fg_mask == 0:
                row.append("\x1b[0m ")
            elif fg_mask != 0x0F:
                fr, fg, fb = mean_rgb(fg_colors)
                row.append(f"\x1b[49;38;2;{fr};{fg};{fb}m{QUADRANT_CHARS[fg_mask]}")
            else:
                # Find best 2-color partition among masks 1..7 (with 15-mask as complement)
                best_err = float("inf")
                best_mask = 0x0F
                best_fg = all_colors[0]
                best_bg = all_colors[0]

                if sse(all_colors) < 60.0:
                    fr, fg, fb = mean_rgb(all_colors)
                    row.append(f"\x1b[38;2;{fr};{fg};{fb}m█")
                    continue

                for m in range(1, 8):
                    c_a = [all_colors[i] for i in range(4) if m & (1 << i)]
                    c_b = [all_colors[i] for i in range(4) if not (m & (1 << i))]
                    err = sse(c_a) + sse(c_b)
                    if err < best_err:
                        best_err = err
                        best_mask = m
                        best_fg = mean_rgb(c_a)
                        best_bg = mean_rgb(c_b)

                row.append(
                    f"\x1b[38;2;{best_fg[0]};{best_fg[1]};{best_fg[2]}m"
                    f"\x1b[48;2;{best_bg[0]};{best_bg[1]};{best_bg[2]}m"
                    f"{QUADRANT_CHARS[best_mask]}"
                )
        row.append("\x1b[0m")
        lines.append("".join(row))
    return lines


def render_binary(
    image_path: Path, width: int = 60, crop_top: float = 0.49, bg_threshold: float = 36.0
) -> list[str]:
    """Render 1x1 0/1 binary TrueColor art."""
    im_probe = Image.open(image_path)
    w, h = im_probe.size
    rows = max(4, int((h * (1.0 - crop_top) / w) * width * 0.48))
    pixels, bg_mask = prepare_image(image_path, width, rows, crop_top, bg_threshold)

    lines: list[str] = []
    for y in range(rows):
        row: list[str] = []
        for x in range(width):
            if (x, y) in bg_mask:
                row.append(" ")
                continue
            r, g, b = pixels[x, y]
            lum = 0.299 * r + 0.587 * g + 0.114 * b
            ch = "1" if lum < 140 else "0"
            if lum < 40:
                r, g, b = min(255, r + 42), min(255, g + 42), min(255, b + 52)
            row.append(f"\x1b[38;2;{r};{g};{b}m{ch}")
        row.append("\x1b[0m")
        lines.append("".join(row))
    return lines


def main() -> None:
    parser = argparse.ArgumentParser(description="Convert an image to high-detail TrueColor terminal art.")
    parser.add_argument("image", type=Path, help="Input image path")
    parser.add_argument("-o", "--output", type=Path, required=True, help="Output .ans file path")
    parser.add_argument("-w", "--width", type=int, default=60, help="Character width (default: 60)")
    parser.add_argument("--crop-top", type=float, default=0.49, help="Fraction of top to crop")
    parser.add_argument("--mode", choices=("quadrant", "binary"), default="quadrant", help="Rendering mode")
    args = parser.parse_args()

    if args.mode == "quadrant":
        art_lines = render_quadrant(args.image, width=args.width, crop_top=args.crop_top)
        eff = f"{args.width * 2}x{len(art_lines) * 2} subpixels"
    else:
        art_lines = render_binary(args.image, width=args.width, crop_top=args.crop_top)
        eff = f"{args.width}x{len(art_lines)} chars"

    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text("\n".join(art_lines) + "\n", encoding="utf-8")
    print(f"Generated {args.output} ({args.width}x{len(art_lines)} cells, {eff})")


if __name__ == "__main__":
    main()
