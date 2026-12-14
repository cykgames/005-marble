"""W1: give every biome its own atmosphere and scenery recipe.

Each biome used to share one fog density, one bloom setting, one exposure and
flat grading, and to differ only by tint. This appends the new export block to
each .tres. Run from the repo root.
"""
from pathlib import Path

# biome -> (fog_density, fog_height, fog_height_density, fog_near, fog_far,
#           ambient_energy, glow_intensity, glow_bloom, glow_threshold,
#           exposure, contrast, saturation, style, structure_rgb, amount)
STYLE = {
    "GARDEN": 0, "JUNGLE": 1, "MESA": 2, "CANYON": 3, "SPIRES": 4,
    "MONOLITH": 5, "BEACON": 6, "ORCHARD": 7, "FORGE": 8, "INDUSTRY": 9,
    "PRISM": 10, "CURTAIN": 11, "CORAL": 12, "HARBOUR": 13, "DEBRIS": 14,
}

RECIPES = {
    # Open grass: clear air, warm sun, a long view across the hedges.
    "meadow":     (0.28, 12, 0.35,  60, 300, 1.05, 0.42, 0.08, 1.10, 0.88, 1.06, 1.10, "GARDEN",   (0.62, 0.58, 0.50), 26),
    # Close, wet and green: the haze sits low and the canopy shuts the view in.
    "jungle":     (0.62, 16, 0.55,  30, 170, 0.95, 0.55, 0.10, 0.95, 0.82, 1.02, 1.16, "JUNGLE",   (0.30, 0.42, 0.28), 34),
    # Heat haze over hard-packed sand: almost no mist, but a blazing bloom.
    "desert":     (0.18,  8, 0.22,  90, 520, 1.25, 0.62, 0.14, 1.25, 0.92, 1.10, 0.98, "MESA",     (0.76, 0.60, 0.40), 20),
    # Deep rock: the walls carry the light, the sky barely reaches the floor.
    "canyon":     (0.30, 20, 0.30,  70, 420, 1.05, 0.48, 0.10, 1.15, 0.86, 1.12, 1.04, "CANYON",   (0.60, 0.38, 0.30), 24),
    # Snow scatters everything: bright ambient, low sun, colours kept cool.
    "tundra":     (0.55, 10, 0.60,  35, 210, 1.15, 0.50, 0.12, 1.20, 0.90, 1.00, 0.92, "SPIRES",   (0.72, 0.82, 0.92), 22),
    # No air at all. Everything is lit by the sun or by nothing, and the far
    # rocks stay sharp to the horizon.
    "moon":       (0.02,  4, 0.05, 140, 700, 0.55, 0.35, 0.06, 0.90, 0.78, 1.14, 0.86, "MONOLITH", (0.44, 0.44, 0.52), 26),
    # The dark levels: bloom does the shaping because the sun barely does.
    "night":      (0.42, 14, 0.45,  30, 190, 0.45, 0.62, 0.12, 0.75, 0.80, 1.10, 0.95, "BEACON",   (0.24, 0.26, 0.36), 24),
    # Low sun, long shadows, everything pushed warm.
    "dusk":       (0.34, 14, 0.35,  55, 300, 0.85, 0.58, 0.16, 1.00, 0.84, 1.08, 1.12, "ORCHARD",  (0.52, 0.40, 0.36), 26),
    # Molten rock: the brightest bloom in the game, and the most saturated.
    "ember":      (0.50, 18, 0.40,  40, 240, 0.75, 0.78, 0.20, 0.70, 0.80, 1.16, 1.20, "FORGE",    (0.30, 0.22, 0.20), 28),
    # Cold industry: smoke, steel, colours deliberately held back.
    "foundry":    (0.36, 16, 0.30,  50, 280, 0.90, 0.55, 0.12, 1.05, 0.86, 1.14, 0.96, "INDUSTRY", (0.42, 0.44, 0.48), 30),
    # Glass and light: the brightest ambient, everything reads translucent.
    "glasshouse": (0.22, 10, 0.25,  70, 380, 1.30, 0.66, 0.16, 1.15, 0.94, 1.04, 1.08, "PRISM",    (0.70, 0.80, 0.88), 24),
    # Night sky doing the work: deep blacks so the curtains read.
    "aurora":     (0.30, 22, 0.30,  60, 420, 0.70, 0.72, 0.18, 0.80, 0.82, 1.10, 1.18, "CURTAIN",  (0.30, 0.28, 0.42), 26),
    # Shallow water light: everything lifted from below, colours pushed hard.
    "reef":       (0.48, 12, 0.50,  40, 220, 1.10, 0.58, 0.14, 1.00, 0.88, 1.02, 1.22, "CORAL",    (0.36, 0.58, 0.62), 32),
    # Grey sea air, salt haze, harbour timber.
    "tidal":      (0.40, 12, 0.42,  50, 260, 1.00, 0.46, 0.10, 1.10, 0.86, 1.06, 1.06, "HARBOUR",  (0.44, 0.50, 0.54), 28),
    # The worst weather in the game: thick, high, and it closes over you.
    "storm":      (0.66, 26, 0.48,  28, 180, 0.80, 0.52, 0.12, 0.90, 0.78, 1.18, 0.90, "DEBRIS",   (0.34, 0.36, 0.44), 30),
}


def main() -> int:
    root = Path(__file__).resolve().parent.parent
    for name, values in RECIPES.items():
        path = root / "resources" / "biomes" / f"{name}.tres"
        if not path.exists():
            print("MISSING", path)
            return 1
        text = path.read_text(encoding="utf-8").rstrip("\n")
        if "fog_density" in text:
            print("SKIP", name)
            continue
        (fog_density, fog_height, fog_height_density, fog_near, fog_far,
         ambient, glow, bloom, threshold, exposure, contrast, saturation,
         style, structure, amount) = values
        block = [
            "fog_density = %.2f" % fog_density,
            "fog_height = %d.0" % fog_height,
            "fog_height_density = %.2f" % fog_height_density,
            "fog_near = %d.0" % fog_near,
            "fog_far = %d.0" % fog_far,
            "ambient_energy = %.2f" % ambient,
            "glow_intensity = %.2f" % glow,
            "glow_bloom = %.2f" % bloom,
            "glow_threshold = %.2f" % threshold,
            "exposure = %.2f" % exposure,
            "contrast = %.2f" % contrast,
            "saturation = %.2f" % saturation,
            "scenery_style = %d" % STYLE[style],
            "structure_color = Color(%f, %f, %f, 1)" % structure,
            "structure_amount = %d" % amount,
        ]
        path.write_text(text + "\n" + "\n".join(block) + "\n", encoding="utf-8")
        print("PATCHED", name, style)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
