#!/usr/bin/env python3
"""Generate crisp 1920x1080 minimalist SVG starter wallpapers for all 6 themes."""

from pathlib import Path

WALLPAPERS_DIR = Path(__file__).resolve().parent.parent / "wallpapers"

WALLPAPERS = {
    "gear5": """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1920 1080">
  <defs>
    <radialGradient id="g5bg" cx="50%" cy="45%" r="65%">
      <stop offset="0%" stop-color="#2D234A"/>
      <stop offset="55%" stop-color="#1A152E"/>
      <stop offset="100%" stop-color="#0D0A18"/>
    </radialGradient>
    <radialGradient id="g5sun" cx="50%" cy="50%" r="50%">
      <stop offset="0%" stop-color="#FFFFFF" stop-opacity="0.95"/>
      <stop offset="35%" stop-color="#FDE047" stop-opacity="0.45"/>
      <stop offset="70%" stop-color="#C084FC" stop-opacity="0.18"/>
      <stop offset="100%" stop-color="#C084FC" stop-opacity="0"/>
    </radialGradient>
  </defs>
  <rect width="1920" height="1080" fill="url(#g5bg)"/>
  <circle cx="960" cy="480" r="420" fill="url(#g5sun)"/>
  <g fill="none" stroke="#F5F3FF" stroke-opacity="0.28" stroke-width="5">
    <path d="M520 620 Q640 500 780 560 Q920 440 1080 540 Q1240 460 1390 610"/>
    <path d="M460 660 Q620 550 780 610 Q950 510 1120 600 Q1280 530 1460 660" stroke="#FBBF24" stroke-opacity="0.35"/>
  </g>
  <text x="960" y="920" text-anchor="middle" font-family="sans-serif" font-weight="700" font-size="42" letter-spacing="12" fill="#F5F3FF" fill-opacity="0.85">GEAR 5 — DRUMS OF LIBERATION</text>
</svg>
""",
    "gear4": """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1920 1080">
  <defs>
    <radialGradient id="g4bg" cx="50%" cy="50%" r="65%">
      <stop offset="0%" stop-color="#3B0D16"/>
      <stop offset="60%" stop-color="#1A090E"/>
      <stop offset="100%" stop-color="#0A0507"/>
    </radialGradient>
  </defs>
  <rect width="1920" height="1080" fill="url(#g4bg)"/>
  <g fill="none" stroke="#EF4444" stroke-opacity="0.35" stroke-width="8">
    <circle cx="960" cy="490" r="180"/>
    <circle cx="960" cy="490" r="270" stroke-dasharray="28 18" stroke-opacity="0.45"/>
    <circle cx="960" cy="490" r="360" stroke="#F97316" stroke-opacity="0.22"/>
  </g>
  <text x="960" y="920" text-anchor="middle" font-family="sans-serif" font-weight="700" font-size="42" letter-spacing="12" fill="#FECACA" fill-opacity="0.85">GEAR 4 — ARMAMENT HAKI</text>
</svg>
""",
    "king-of-hell": """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1920 1080">
  <defs>
    <radialGradient id="kbg" cx="50%" cy="48%" r="65%">
      <stop offset="0%" stop-color="#0F2E22"/>
      <stop offset="55%" stop-color="#081610"/>
      <stop offset="100%" stop-color="#030806"/>
    </radialGradient>
  </defs>
  <rect width="1920" height="1080" fill="url(#kbg)"/>
  <g stroke-linecap="round">
    <line x1="560" y1="740" x2="1360" y2="240" stroke="#22C55E" stroke-width="10" stroke-opacity="0.75"/>
    <line x1="620" y1="780" x2="1420" y2="280" stroke="#A855F7" stroke-width="6" stroke-opacity="0.65"/>
    <line x1="500" y1="700" x2="1300" y2="200" stroke="#4ADE80" stroke-width="5" stroke-opacity="0.5"/>
  </g>
  <text x="960" y="920" text-anchor="middle" font-family="sans-serif" font-weight="700" font-size="42" letter-spacing="12" fill="#DCFCE7" fill-opacity="0.85">ZORO — KING OF HELL</text>
</svg>
""",
    "galaxy-impact": """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1920 1080">
  <defs>
    <radialGradient id="gibg" cx="50%" cy="48%" r="65%">
      <stop offset="0%" stop-color="#31104F"/>
      <stop offset="50%" stop-color="#120C29"/>
      <stop offset="100%" stop-color="#060512"/>
    </radialGradient>
  </defs>
  <rect width="1920" height="1080" fill="url(#gibg)"/>
  <g fill="none">
    <circle cx="960" cy="490" r="120" stroke="#FACC15" stroke-width="6" stroke-opacity="0.8"/>
    <circle cx="960" cy="490" r="230" stroke="#E879F9" stroke-width="4" stroke-opacity="0.55"/>
    <circle cx="960" cy="490" r="350" stroke="#818CF8" stroke-width="3" stroke-opacity="0.35"/>
    <circle cx="960" cy="490" r="470" stroke="#E879F9" stroke-width="2" stroke-dasharray="14 20" stroke-opacity="0.28"/>
  </g>
  <text x="960" y="920" text-anchor="middle" font-family="sans-serif" font-weight="700" font-size="42" letter-spacing="12" fill="#EDE9FE" fill-opacity="0.85">GARP — GALAXY IMPACT</text>
</svg>
""",
    "divine-departure": """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1920 1080">
  <defs>
    <linearGradient id="ddbg" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="#29080E"/>
      <stop offset="50%" stop-color="#140608"/>
      <stop offset="100%" stop-color="#080304"/>
    </linearGradient>
  </defs>
  <rect width="1920" height="1080" fill="url(#ddbg)"/>
  <path d="M360 660 Q960 320 1560 440" fill="none" stroke="#DC2626" stroke-width="14" stroke-opacity="0.8"/>
  <path d="M400 680 Q960 350 1520 460" fill="none" stroke="#F59E0B" stroke-width="4" stroke-opacity="0.75"/>
  <text x="960" y="920" text-anchor="middle" font-family="sans-serif" font-weight="700" font-size="42" letter-spacing="10" fill="#FEE2E2" fill-opacity="0.85">SHANKS &amp; ROGER — DIVINE DEPARTURE</text>
</svg>
""",
    "thunder-tempo": """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1920 1080">
  <defs>
    <radialGradient id="ttbg" cx="50%" cy="42%" r="65%">
      <stop offset="0%" stop-color="#163254"/>
      <stop offset="55%" stop-color="#0B1526"/>
      <stop offset="100%" stop-color="#050A14"/>
    </radialGradient>
  </defs>
  <rect width="1920" height="1080" fill="url(#ttbg)"/>
  <polyline points="990,220 910,450 1010,450 900,720" fill="none" stroke="#FDE047" stroke-width="12" stroke-linejoin="round" stroke-linecap="round" stroke-opacity="0.88"/>
  <polyline points="1005,220 925,450 1025,450 915,720" fill="none" stroke="#38BDF8" stroke-width="4" stroke-linejoin="round" stroke-linecap="round" stroke-opacity="0.75"/>
  <text x="960" y="920" text-anchor="middle" font-family="sans-serif" font-weight="700" font-size="42" letter-spacing="12" fill="#E0F2FE" fill-opacity="0.85">NAMI &amp; ZEUS — THUNDER TEMPO</text>
</svg>
""",
}


def main() -> None:
    WALLPAPERS_DIR.mkdir(parents=True, exist_ok=True)
    for stem, svg in WALLPAPERS.items():
        out = WALLPAPERS_DIR / f"{stem}.svg"
        out.write_text(svg, encoding="utf-8")
        print(f"Generated {out}")


if __name__ == "__main__":
    main()
