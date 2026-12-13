class_name Biome
extends Resource
## A palette for a level.
##
## Biomes only carry colour. Nothing about geometry or difficulty changes with
## them, so a new one is a single resource file and no code.

@export var biome_name: String = "Meadow"

@export_group("Ground")
@export var ground_color: Color = Color(0.42, 0.62, 0.35)
@export var stripe_color: Color = Color(0.12, 0.26, 0.13, 0.3)

@export_group("Props")
@export var foliage_color: Color = Color(0.16, 0.55, 0.28)
@export var bark_color: Color = Color(0.45, 0.28, 0.15)
@export var rock_color: Color = Color(0.52, 0.54, 0.57)

@export_group("Sky")
@export var fog_color: Color = Color(0.52, 0.68, 0.47)
@export var sky_top_color: Color = Color(0.2, 0.5, 0.88)
@export var sky_horizon_color: Color = Color(0.7, 0.85, 0.89)
@export var sky_ground_color: Color = Color(0.46, 0.64, 0.4)
@export var sun_color: Color = Color(1.0, 0.97, 0.9)
## The sun's energy. 0.85 is what the game scene and the menu backdrop use,
## so the default keeps every existing palette looking exactly as before.
@export var sun_energy: float = 0.85

@export_group("Surface feel")
## Roughness and metallic of the checkerboard shader, per surface kind. The
## defaults match the values the builder used before biomes could tune them.
@export var ground_roughness: float = 0.78
@export var ground_metallic: float = 0.0
@export var wall_roughness: float = 0.78
@export var wall_metallic: float = 0.0

@export_group("Accent")
## The biome's emissive accent: kerb trim, scenery crystals, trail sparkles.
## Alpha 0 switches every accent off and the look falls back to the palette
## colours, exactly as before this field existed.
@export var accent_color: Color = Color(1.0, 1.0, 1.0, 0.0)
## How strongly the accent glows. Scales trim emission and sparkle brightness.
@export var accent_energy: float = 0.0
## True once the palette carries a usable accent.
var accent_on: bool:
	get: return accent_color.a > 0.0 and accent_energy > 0.0

@export_group("Ambient particles")
## Tint of the drifting motes. Alpha 0 falls back to the foliage colour,
## lightened, which is what every level looked like before this existed.
@export var mote_color: Color = Color(0.0, 0.0, 0.0, 0.0)
## Mote count. Keep under 64: the mobile budget is one small system per level.
@export var mote_amount: int = 24

@export_group("Marble sheen")
## A faint additive shell over the marble, tinted per biome. Alpha 0 hides it.
## Cosmetic only: the shell has no collision and the skin material is untouched.
@export var sheen_color: Color = Color(1.0, 1.0, 1.0, 0.0)
@export var sheen_alpha: float = 0.07


## Tints a sky, its fog and a sun to this palette. The environment is expected
## to be a private copy: this writes to it.
func apply(environment: Environment, sun: DirectionalLight3D) -> void:
	if sun != null:
		sun.light_color = sun_color
		sun.light_energy = sun_energy
	if environment == null:
		return
	# The levels float, so there is no ground to meet the horizon. The lower
	# half of the sky fades into the haze colour instead, which reads as depth.
	var haze := sky_horizon_color
	environment.fog_light_color = haze
	if environment.sky == null:
		return
	var sky := environment.sky.sky_material as ProceduralSkyMaterial
	if sky == null:
		return
	sky.sky_top_color = sky_top_color
	sky.sky_horizon_color = sky_horizon_color
	sky.ground_horizon_color = haze
	sky.ground_bottom_color = sky_horizon_color.lerp(sky_top_color, 0.6).darkened(0.2)
