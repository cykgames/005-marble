class_name Atmosphere
extends RefCounted
## Turns a [Biome] into a way the air and the lamp behave.
##
## [Biome] used to own three colours and nothing else about the mood of a level:
## every biome shared one fog density, one bloom setting, one exposure and flat
## grey grading, so a night level and a desert level differed by tint alone.
## This is the other half: haze thickness, how high the haze reaches, where it
## starts to swallow distance, how much of the sky lights the shaded side of
## things, how far bright things spill, and how the colours are graded on the
## way to the screen.
##
## Everything here is a property the Compatibility renderer actually draws:
## procedural sky, ambient from sky, layered fog (colour + height + depth),
## glow and the built-in colour adjuster. No SDFGI, no volumetric fog, no SSR —
## none of those exist on the renderer this game ships on.
##
## [method apply] is called by [method Biome.apply], so every place that already
## paints a level keeps working untouched.

## The procedural sky recipe per biome, keyed by its three sky colours. The sky
## is rebuilt into every level's private environment copy, and the colours are
## the only thing that changes, so 300 level loads share a handful of skies.
static var _skies: Dictionary = {}


## Paints [param environment] and [param sun] from [param biome].
## [param sun] may be null (a preview that only wants the air).
static func apply(environment: Environment, biome: Biome,
		sun: DirectionalLight3D) -> void:
	if environment == null or biome == null:
		return
	environment.background_mode = Environment.BG_SKY
	environment.sky = _sky(biome)
	# Exposure is applied once, on the tone mapper. It used to be written here
	# as well, which squared the biome's exposure onto the sky: the background
	# went down twice while the platforms only went down once, so a dusk level
	# read as a grey sky over bright stone.
	environment.background_energy_multiplier = 1.0

	# Ambient comes from the sky, so the shaded side of a platform picks up the
	# horizon colour rather than flat grey. Biomes that want a stronger fill
	# raise it; night biomes lower it so the sun reads as the only source.
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	environment.ambient_light_energy = biome.ambient_energy
	environment.ambient_light_sky_contribution = 1.0
	environment.fog_light_color = biome.fog_color
	environment.fog_light_energy = maxf(0.25, biome.ambient_energy)

	# Three layers of haze instead of one flat wash: a colour the distance fades
	# to, a low band of ground mist that gives the floating courses depth, and a
	# depth ramp that starts past the platform the marble is on and closes over
	# the horizon.
	#
	# The mode is DEPTH: the game renders on gl_compatibility, where volumetric
	# (height) fog does not exist, so the depth ramp is the only fog the engine
	# will actually draw. fog_height* are still written for Forward+ exports but
	# are inert here.
	environment.fog_mode = Environment.FOG_MODE_DEPTH
	environment.fog_enabled = biome.fog_density > 0.001
	environment.fog_density = biome.fog_density
	environment.fog_height = biome.fog_height
	environment.fog_height_density = biome.fog_height_density
	environment.fog_aerial_perspective = clampf(biome.fog_density * 0.35, 0.0, 0.8)
	environment.fog_sky_affect = clampf(biome.fog_density * 0.25, 0.0, 0.6)
	# In depth mode the ramp is absolute: nothing before fog_near is hazed and
	# fog_density is only reached at fog_far. A begin of 55 and an end of 260 put
	# the whole playable range inside the clear part of the curve, so every biome
	# rendered with no fog at all no matter what its density said (W1 review,
	# HIGH). The biomes now sit inside what the chase camera can see down a
	# course, and the curve is eased below 1 so the near platforms stay crisp
	# while the far ones sink.
	environment.fog_depth_begin = biome.fog_near
	environment.fog_depth_end = maxf(biome.fog_near + 20.0, biome.fog_far)
	environment.fog_depth_curve = 0.8
	# Volumetric fog is a Forward+ feature; leave it firmly off so a level built
	# on this machine cannot arrive on a phone with a half-drawn effect.
	environment.volumetric_fog_enabled = false

	# Bloom. The threshold decides what counts as bright, so an emissive trim
	# set to 1.5 spills while a sunlit floor does not.
	environment.glow_enabled = biome.glow_intensity > 0.001
	environment.glow_intensity = biome.glow_intensity
	environment.glow_bloom = biome.glow_bloom
	environment.glow_hdr_threshold = biome.glow_threshold
	# glow_normalized is deliberately not touched: it only moves the balance
	# between the two glow blur passes on the Forward renderers, and this game
	# ships on Compatibility, where the engine ignores it.

	environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	environment.tonemap_exposure = biome.exposure

	# Colour grading lives straight on the environment in this engine version,
	# so a biome needs no extra resource to change how it reads on screen.
	environment.adjustment_enabled = true
	environment.adjustment_brightness = 1.0
	environment.adjustment_contrast = biome.contrast
	environment.adjustment_saturation = biome.saturation

	if sun != null:
		sun.light_color = biome.sun_color
		sun.light_energy = biome.sun_energy
		# The direction belongs to the biome as much as the colour does. It used
		# to be whatever game.tscn shipped with, so every biome in the game was
		# lit from the same mid-morning angle and a moonlit course cast the
		# shadow of a desert afternoon. DirectionalLight3D looks down its own -Y,
		# so pitching the node down by the elevation lifts the sun by it.
		sun.rotation_degrees = Vector3(-biome.sun_elevation, biome.sun_azimuth, 0.0)


## The procedural sky for a biome, shared between every environment asking for
## the same colours and the same sun.
static func _sky(biome: Biome) -> Sky:
	var key := "%f|%f|%f|%s" % [biome.sky_top_color.to_argb32(),
			biome.sky_horizon_color.to_argb32(), biome.sky_ground_color.to_argb32(),
			"sun" if biome.sun_disc else "nosun"]
	var found: Sky = _skies.get(key)
	if found != null:
		return found
	var material := ProceduralSkyMaterial.new()
	material.sky_top_color = biome.sky_top_color
	material.sky_horizon_color = biome.sky_horizon_color
	material.ground_bottom_color = biome.sky_ground_color
	material.ground_horizon_color = biome.sky_horizon_color
	# A tight curve keeps the horizon band thin, which is what makes a low sun
	# read as a sun rather than as a bright smudge across the world.
	material.sky_curve = 0.1
	material.ground_curve = 0.08
	# The disc is drawn by the sky, not by the DirectionalLight3D, so a biome
	# with no sun has to switch it off here or the night sky gets a noon sun.
	material.sun_angle_max = 18.0 if biome.sun_disc else 0.0
	var sky := Sky.new()
	sky.sky_material = material
	_skies[key] = sky
	return sky


## Drops the shared sky cache. Tests use it to prove the cache is a cache and
## not one biome's sky leaking into the next.
static func clear_cache() -> void:
	_skies.clear()
