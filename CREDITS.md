# Credits

## Base game

**Marble Runner** by **Kaushal Meena**
- Source: https://github.com/kaushalmeena/marble-runner (commit `22ec906`)
- License: **MIT** — Copyright (c) 2022 Kaushal Meena. Full text in [LICENSE](LICENSE),
  kept verbatim from the base repository.
- Covers: all GDScript game code (marble torque physics, 60 level definitions,
  gimmicks, UI, touch controls), procedural materials/shaders (`world/*.gdshader`),
  icons (`icon.png`, `icon.svg`), and the level/theme resources.

## Font

**Outfit** by The Outfit Project Authors
- Source: https://github.com/Outfitio/Outfit-Fonts
- License: **SIL Open Font License 1.1** — full license text shipped at
  [assets/fonts/OFL.txt](assets/fonts/OFL.txt), bundled with `Outfit.ttf`.

## Audio

All audio assets are CC0 or dual-licensed OGA-BY 3.0 + CC0. Downloaded
2026-12-19. BGM tracks are 45 s mono OGG (~32 kbps), loop baked into the
`.ogg.import` files. The previous procedural/generated audio was retired.

### Background music (assets/music/)

| Track (file) | Source | License | Downloaded |
|---|---|---|---|
| menu_theme.ogg | https://opengameart.org/content/chill-main-menu-music | CC0 | 2026-12-19 |
| meadow_theme.ogg | https://opengameart.org/content/lost-in-the-meadows | OGA-BY 3.0 + CC0 | 2026-12-19 |
| night_theme.ogg | https://opengameart.org/content/cold-silence | CC0 | 2026-12-19 |
| storm_theme.ogg | https://opengameart.org/content/running-from-something | CC0 | 2026-12-19 |
| factory_theme.ogg | https://opengameart.org/content/life-corrupted-binary | OGA-BY 3.0 + CC0 | 2026-12-19 |
| finale_theme.ogg | https://opengameart.org/content/determination | CC0 | 2026-12-19 |

### Sound effects (assets/audio/)

| Key (file) | Source | License | Downloaded |
|---|---|---|---|
| boost.ogg | Kenney Digital Audio (pepSound3) — https://kenney.nl/assets/digital-audio | CC0 | 2026-12-19 |
| bounce.ogg | Kenney Digital Audio (pepSound1) — https://kenney.nl/assets/digital-audio | CC0 | 2026-12-19 |
| bumper.ogg | Kenney Impact Sounds (impactMetal_medium) — https://kenney.nl/assets/impact-sounds | CC0 | 2026-12-19 |
| checkpoint.ogg | Kenney Interface Sounds (confirmation_002) — https://kenney.nl/assets/interface-sounds | CC0 | 2026-12-19 |
| count.ogg | Kenney Interface Sounds (click_002) — https://kenney.nl/assets/interface-sounds | CC0 | 2026-12-19 |
| crash.ogg | Kenney Impact Sounds (impactGlass_heavy) — https://kenney.nl/assets/impact-sounds | CC0 | 2026-12-19 |
| crumble.ogg | Kenney Impact Sounds (impactWood_heavy) — https://kenney.nl/assets/impact-sounds | CC0 | 2026-12-19 |
| finish.ogg | Kenney Digital Audio (threeTone2) — https://kenney.nl/assets/digital-audio | CC0 | 2026-12-19 |
| go.ogg | Kenney Digital Audio (highUp) — https://kenney.nl/assets/digital-audio | CC0 | 2026-12-19 |
| jump.ogg | Kenney Digital Audio (phaseJump2) — https://kenney.nl/assets/digital-audio | CC0 | 2026-12-19 |
| land.ogg | Kenney Impact Sounds (impactSoft_heavy) — https://kenney.nl/assets/impact-sounds | CC0 | 2026-12-19 |
| pickup.ogg | Kenney Interface Sounds (pluck_002) — https://kenney.nl/assets/interface-sounds | CC0 | 2026-12-19 |
| power_down.ogg | Kenney Digital Audio (lowDown) — https://kenney.nl/assets/digital-audio | CC0 | 2026-12-19 |
| power_up.ogg | Kenney Digital Audio (powerUp1) — https://kenney.nl/assets/digital-audio | CC0 | 2026-12-19 |
| unlock.ogg | Kenney Interface Sounds (glass_002) — https://kenney.nl/assets/interface-sounds | CC0 | 2026-12-19 |

Licenses verified against the live OpenGameArt pages on 2026-12-19.

## Modifications (cykgames 005)

Android touch-first adaptation by **cykbot4 (bot4)** (cykgames AI-agent fleet,
2026-11-15) for the cykgames collection:
Android export preset (arm64-v8a), landscape viewport, removal of mouse
capture / mouse-look paths, touch-friendly level tips, headless smoke-test
harness (`tools/headless_test.gd`). MIT terms of the base apply to these
changes as well.
