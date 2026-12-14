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
	environment.background_energy_multiplier = biome.exposure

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
	environment.fog_enabled = biome.fog_density > 0.001
	environment.fog_density = biome.fog_density
	environment.fog_height = biome.fog_height
	environment.fog_height_density = biome.fog_height_density
	environment.fog_aerial_perspective = clampf(biome.fog_density * 0.35, 0.0, 0.8)
	environment.fog_sky_affect = clampf(biome.fog_density * 0.25, 0.0, 0.6)
	environment.fog_depth_begin = biome.fog_near
	environment.fog_depth_end = maxf(biome.fog_near + 20.0, biome.fog_far)
	environment.fog_depth_curve = 1.2
	# Volumetric fog is a Forward+ feature; leave it firmly off so a level built
	# on this machine cannot arrive on a phone with a half-drawn effect.
	environment.volumetric_fog_enabled = false

	# Bloom. The threshold decides what counts as bright, so an emissive trim
	# set to 1.5 spills while a sunlit floor does not.
	environment.glow_enabled = biome.glow_intensity > 0.001
	environment.glow_intensity = biome.glow_intensity
	environment.glow_bloom = biome.glow_bloom
	environment.glow_hdr_threshold = biome.glow_threshold
	environment.glow_normalized = true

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


## The procedural sky for a biome, shared between every environment asking for
## the same three colours.
static func _sky(biome: Biome) -> Sky:
	var key := "%f|%f|%f" % [biome.sky_top_color.to_argb32(),
			biome.sky_horizon_color.to_argb32(), biome.sky_ground_color.to_argb32()]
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
	material.sun_angle_max = 18.0
	var sky := Sky.new()
	sky.sky_material = material
	_skies[key] = sky
	return sky


## Drops the shared sky cache. Tests use it to prove the cache is a cache and
## not one biome's sky leaking into the next.
static func clear_cache() -> void:
	_skies.clear()
