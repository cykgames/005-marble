shader_type spatial;
render_mode blend_mix, cull_disabled, depth_draw_opaque;
// The surface of a pool.
//
// Water is drawn as this one sheet and nothing else. A see-through box would
// put faces exactly on the pool's walls and floor, and two surfaces in the
// same place flicker as the camera moves. Seen from above, a tinted sheet
// already colours everything under it.
//
// W1 (2026-12-14) made it behave like water rather than like a moving tint:
//
// * the surface shades a real **normal**, so the sun picks a path across the
//   pool and the water lights up as the marble crosses it;
// * **foam** gathers where the sheet meets its own walls, and on the crests of
//   the biggest swells, which is where a real pool has white water.
//
// W1R2 (2026-12-15) paid for both of those properly. The normal used to be
// differenced out of the height field at four neighbouring points, which is
// five samples of a five-noise function: a hundred sin() calls per fragment,
// on every water pixel on a phone, buying a tilt that was barely visible at
// gameplay distance. The height field is now read once and the slope comes
// from two travelling waves whose derivative is known without sampling. The
// foam band is measured in metres instead of pool fractions, so a small pool
// and a large one get the same shoreline rather than the same percentage.

uniform vec3 deep : source_color = vec3(0.06, 0.3, 0.72);
uniform vec3 shallow : source_color = vec3(0.3, 0.7, 0.98);
uniform vec3 foam_color : source_color = vec3(0.92, 0.98, 1.0);
uniform float opacity : hint_range(0.0, 1.0) = 0.62;
// How wide the foam band is, in world units, and how much of it survives.
uniform float foam_width : hint_range(0.0, 2.0) = 0.55;
uniform float foam_strength : hint_range(0.0, 1.0) = 0.75;
// How far the surface normal is tilted by the ripples. Zero returns the old
// flat, uniformly-lit sheet.
uniform float wave_normal : hint_range(0.0, 1.0) = 0.55;
// The sheet's own size in world units, written by WaterZone when it builds the
// pool. Needed to turn the foam width above from metres into UV, since the
// shader only ever sees 0..1 across the pool.
uniform vec2 sheet_size = vec2(8.0, 8.0);

varying vec3 world_position;
varying vec2 sheet_uv;

void vertex() {
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	sheet_uv = UV;
}

// Value noise: a random level at each grid corner, blended smoothly between.
float hash(vec2 cell) {
	return fract(sin(dot(cell, vec2(127.1, 311.7))) * 43758.5453);
}

float noise(vec2 point) {
	vec2 cell = floor(point);
	vec2 f = fract(point);
	f = f * f * (3.0 - 2.0 * f);
	return mix(
		mix(hash(cell), hash(cell + vec2(1.0, 0.0)), f.x),
		mix(hash(cell + vec2(0.0, 1.0)), hash(cell + vec2(1.0, 1.0)), f.x), f.y);
}

// The water's height field: three octaves of one value noise. Sine swells
// repeat, and across a wide pool the eye picks the repeat out at once, so one
// slow layer bends the position the finer layers are read at and the layers
// drift in different directions. No patch of water looks like the patch beside
// it.
//
// Sampled ONCE per fragment. It used to be sampled five times to difference
// out a normal; see the header.
float swell_at(vec2 at, float t) {
	vec2 bend = vec2(noise(at * 0.23 + vec2(t, -t * 0.7)),
			noise(at * 0.23 + vec2(-t * 0.6, t) + 7.3));
	vec2 warped = at + (bend - 0.5) * 3.0;
	return noise(warped * 0.55 + vec2(t * 0.9, t * 0.4)) * 0.6
		+ noise(warped * 1.3 - vec2(t * 0.7, -t * 1.1)) * 0.3
		+ noise(warped * 2.9 + vec2(-t * 1.6, t * 1.3)) * 0.1;
}

void fragment() {
	float t = TIME * 0.35;
	vec2 at = world_position.xz;
	float swell = swell_at(at, t);
	float crest = smoothstep(0.62, 0.74, swell);

	// The slope of the surface, from two travelling waves. The height of a
	// sine is known, so its derivative is the same wave a quarter turn over
	// scaled by its own frequency: four cos() for the whole fragment instead of
	// eighty hash calls. Their phase is bent by the swell, which is noise this
	// fragment has already paid for, so the ripples wander with the big water
	// instead of lying on top of it in a grid.
	vec2 bent = at + (swell - 0.5) * 1.7;
	vec2 first = bent * 1.15 + vec2(t * 1.7, t * 0.9);
	vec2 second = bent * 2.77 - vec2(t * 1.1, -t * 1.9);
	vec2 slope = vec2(cos(first.x) * 1.15 + cos(second.x) * 2.77,
			cos(first.y) * 1.15 + cos(second.y) * 2.77)
		* (0.055 + crest * 0.05);

	// Foam where the sheet meets its walls. Real pools get their white water at
	// the boundary, and it is the one thing that tells you how big the pool
	// actually is -- so the band is a width in metres, divided by the pool's own
	// size to get here, not a fraction of the pool.
	vec2 world_from_edge = min(sheet_uv, 1.0 - sheet_uv) * max(sheet_size, vec2(0.01));
	float edge = min(world_from_edge.x, world_from_edge.y) / max(foam_width, 0.001);
	float shore_foam = 1.0 - smoothstep(0.0, 1.0, edge);
	// The line where the foam sits is not straight: the swell chews at it.
	shore_foam *= 0.55 + 0.45 * smoothstep(0.35, 0.75, swell * 1.2 + crest * 0.4);
	float foam = clamp(shore_foam + crest * foam_strength * 0.7, 0.0, 1.0) * foam_strength;

	vec3 body = mix(deep, shallow, smoothstep(0.25, 0.75, swell));
	ALBEDO = mix(body + crest * 0.2, foam_color, foam);
	ALPHA = clamp(opacity + foam * 0.3, 0.0, 1.0);
	ROUGHNESS = mix(0.08, 0.55, foam);
	SPECULAR = mix(0.6, 0.15, foam);
	// The tilt is in world space; the engine wants the normal in view space, so
	// the view matrix carries it across.
	vec3 slope_world = normalize(vec3(-slope.x, 1.0, -slope.y));
	vec3 slope_view = normalize((VIEW_MATRIX * vec4(slope_world, 0.0)).xyz);
	NORMAL = normalize(mix(NORMAL, slope_view, wave_normal));
}
