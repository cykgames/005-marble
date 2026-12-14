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
// * the swell now shades a real **normal**, so the sun picks a path across the
//   surface and the pools light up as the marble crosses them;
// * **foam** gathers where the sheet meets its own walls, and on the crests of
//   the biggest swells, which is where a real pool has white water.

uniform vec3 deep : source_color = vec3(0.06, 0.3, 0.72);
uniform vec3 shallow : source_color = vec3(0.3, 0.7, 0.98);
uniform vec3 foam_color : source_color = vec3(0.92, 0.98, 1.0);
uniform float opacity : hint_range(0.0, 1.0) = 0.62;
// How far in from the pool's edge the foam band reaches, in UV units, and how
// much of the crest foam survives.
uniform float foam_width : hint_range(0.0, 0.3) = 0.07;
uniform float foam_strength : hint_range(0.0, 1.0) = 0.75;
// How far the surface normal is tilted by the swell. Zero returns the old
// flat, uniformly-lit sheet.
uniform float wave_normal : hint_range(0.0, 1.0) = 0.55;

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

// The water's height field. Sampled three times per fragment for the normal,
// so it is kept to three octaves of one noise.
float swell_at(vec2 at, float t) {
	// Sine swells repeat, and across a wide pool the eye picks the repeat out
	// at once. Noise does not: one slow layer bends the position the finer
	// layers are read at, and the layers drift in different directions, so no
	// patch of water ever looks like the patch beside it.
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
	// The slope of the surface, from the height field either side of this
	// point. Cheap, and it is what lets the sun rake across the pool at all.
	float step_len = 0.35;
	float dx = swell_at(at + vec2(step_len, 0.0), t) - swell_at(at - vec2(step_len, 0.0), t);
	float dz = swell_at(at + vec2(0.0, step_len), t) - swell_at(at - vec2(0.0, step_len), t);

	float crest = smoothstep(0.62, 0.74, swell);
	// Foam where the sheet meets its walls: the pool's own UV, folded in from
	// each edge. Real pools get their white water at the boundary, and it is
	// the one thing that tells you how big the pool actually is.
	vec2 from_edge = min(sheet_uv, 1.0 - sheet_uv);
	float edge = min(from_edge.x, from_edge.y);
	float shore_foam = 1.0 - smoothstep(0.0, max(foam_width, 0.001), edge);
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
	vec3 slope_world = normalize(vec3(-dx, step_len * 2.0, -dz));
	vec3 slope_view = normalize((VIEW_MATRIX * vec4(slope_world, 0.0)).xyz);
	NORMAL = normalize(mix(NORMAL, slope_view, wave_normal));
}
