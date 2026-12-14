class_name Biome
extends Resource
## The palette, the light and the weather of one family of levels.
##
## A level holds one of these and [method apply] paints it onto the level's own
## copy of the world environment. Because it is a Resource it can be edited in
## the inspector and saved as a .tres, which keeps every colour out of code.
##
## W1 (2026-12-14) split the look into three blocks: the palette (what things
## are made of), the atmosphere (how the air and the lamp treat them) and the
## scenery (what stands around the course). The atmosphere block is applied by
## [class Atmosphere]; the scenery block is read by [class Scenery].

## Which set of environment geometry stands around the course. One per biome,
## so a level's setting is recognisable with its colours turned off.
enum SceneryStyle {
	GARDEN, JUNGLE, MESA, CANYON, SPIRES, MONOLITH, BEACON, ORCHARD,
	FORGE, INDUSTRY, PRISM, CURTAIN, CORAL, HARBOUR, DEBRIS,
}

@export_group("Palette")
@export var biome_name: String = "Meadow"
## The checkerboard tiles of every platform.
@export var ground_color := Color(0.42, 0.62, 0.35)
## The darker square of the checkerboard, drawn over the ground colour.
@export var stripe_color := Color(0.12, 0.26, 0.13, 0.3)
## Trees, bushes and anything else that grows.
@export var foliage_color := Color(0.16, 0.55, 0.28)
## Tree trunks and wooden props.
@export var bark_color := Color(0.45, 0.28, 0.15)
## Rocks, boulders and cliff faces.
@export var rock_color := Color(0.52, 0.54, 0.57)
## The colour the fog fades to, and the colour the sun lights the haze with.
@export var fog_color := Color(0.52, 0.68, 0.47)
@export var sky_top_color := Color(0.2, 0.5, 0.88)
@export var sky_horizon_color := Color(0.7, 0.85, 0.89)
@export var sky_ground_color := Color(0.46, 0.64, 0.4)
@export var sun_color := Color(1.0, 0.97, 0.9)

@export_group("Light")
## How bright the sun is. Night biomes drop this and let the marble's lamp do
## the work, which is what makes a dark level feel dark instead of grey. The
## spread across the fifteen biomes is deliberately wide: 0.22 on Night against
## 1.15 on Desert is most of what tells them apart before colour.
@export_range(0.0, 2.0) var sun_energy: float = 0.85
## Height of the sun above the horizon, degrees. Low angles rake the platforms
## and pull long shadows; a night biome keeps it under the horizon line.
@export_range(-30.0, 89.0) var sun_elevation: float = 42.0
## Compass bearing the sun stands at, degrees. Changing it moves the shadows
## without moving anything the player has to land on.
@export_range(0.0, 360.0) var sun_azimuth: float = 35.0
## False where there is no sun to see. The procedural sky draws its sun disc
## whenever this is on, so a night or moonlit course with it left true gets a
## noon sun sitting in a starry sky.
@export var sun_disc: bool = true
## How much of the surface shader's grain, tile jitter and bevel to draw. Ice
## and polished metal want a near-flat sheet; rock and soil want the detail.
@export_range(0.0, 1.5) var surface_detail: float = 1.0
## How polished the floors and the walls are. Metal biomes go low and shiny.
@export_range(0.0, 1.0) var ground_roughness: float = 0.8
@export_range(0.0, 1.0) var ground_metallic: float = 0.0
@export_range(0.0, 1.0) var wall_roughness: float = 0.8
@export_range(0.0, 1.0) var wall_metallic: float = 0.0
## The trim along the top of every wall, the shards in the scenery and the
## glow of anything that gives off light. Alpha 0 switches the trim off.
@export var accent_color := Color(1, 0.95, 0.6)
@export_range(0.0, 2.0) var accent_energy: float = 0.5
## True once the palette carries a usable accent. Everything that would glow
## checks this and falls back to the plain palette when it is off.
var accent_on: bool:
	get:
		return accent_color.a > 0.0 and accent_energy > 0.0
## The dust hanging in the air. Amount is clamped to 64 for the phone.
@export var mote_color := Color(1, 0.95, 0.65)
@export_range(0, 64) var mote_amount: int = 24
## The tint of the light the marble itself throws off.
@export var sheen_color := Color(1, 1, 0.9)
@export_range(0.0, 0.4) var sheen_alpha: float = 0.05

@export_group("Atmosphere")
## How thick the aerial haze is at its strongest. In the depth mode this game
## ships on it is the ceiling of the fog's opacity: 1.0 swallows a distant
## platform completely, 0.3 only greys it.
@export_range(0.0, 3.0) var fog_density: float = 1.0
## Height the ground haze is fullest at. Above it the haze thins away at the
## rate below, which is what puts a band of mist along the deck instead of a
## flat wash over the whole frame.
@export_range(0.0, 80.0) var fog_height: float = 10.0
## How fast the haze thins above [member fog_height]. Kept small on purpose:
## a strong value clears the air above the course and the scenery pops back
## out of the haze it was supposed to be standing in.
@export_range(0.0, 1.0) var fog_height_density: float = 0.3
## Where the depth haze starts and where it has swallowed everything. These are
## measured against the chase camera, which sees a few tens of units down a
## course: a begin past ~40 is a number no player ever reaches, and the fog
## might as well not be switched on.
@export_range(0.0, 200.0) var fog_near: float = 22.0
@export_range(0.0, 900.0) var fog_far: float = 130.0
## How much of the sky's light reaches the shaded side of everything.
@export_range(0.0, 3.0) var ambient_energy: float = 1.0
## Bloom: how much light spills out of bright things, how much of the whole
## frame it lifts, and how bright a pixel has to be to spill at all.
@export_range(0.0, 2.0) var glow_intensity: float = 0.45
@export_range(0.0, 1.0) var glow_bloom: float = 0.08
@export_range(0.0, 4.0) var glow_threshold: float = 1.1
## Overall brightness of the rendered frame before tone mapping.
@export_range(0.2, 2.0) var exposure: float = 0.85
## Colour grading: how much the shadows and highlights are pulled apart, and
## how far the colours are pushed from grey.
@export_range(0.5, 2.0) var contrast: float = 1.0
@export_range(0.3, 2.0) var saturation: float = 1.0

@export_group("Scenery")
## Which geometry recipe [class Scenery] builds around the course.
@export var scenery_style: SceneryStyle = SceneryStyle.GARDEN
## The colour of the big stuff: ruins, towers, rock, machinery.
@export var structure_color := Color(0.52, 0.54, 0.57)
## How many props to place. The props are batched, so this is a look dial
## rather than a frame-rate dial.
@export_range(0, 64) var structure_amount: int = 22


## Paints [param environment] and [param sun] with this biome. The environment
## must be a private copy: these are shared resources otherwise.
func apply(environment: Environment, sun: DirectionalLight3D) -> void:
	Atmosphere.apply(environment, self, sun)
