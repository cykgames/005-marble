shader_type spatial;
render_mode cull_back, depth_draw_opaque;

// The checkerboard tile every platform, wall and hazard in the game is drawn
// with. One shader, one material per surface kind, so a whole course is a
// handful of draw calls.
//
// W1 (2026-12-14) gave it the three things a flat procedural checker never has:
//
// * **jitter** — no two tiles are exactly the same colour. A real floor is
//   laid by hand, and the eye reads an unbroken repeat as a texture, not as a
//   surface. One hash of the tile coordinate per fragment buys that back.
// * **grain** — a fine speckle that rides on the albedo and, more importantly,
//   on the roughness, so a lit floor has a skin instead of a sheen.
// * **bevel** — the tile edges are chamfered in the normal, not just darkened.
//   A lit floor now shows the grout lines as relief when the sun rakes across
//   it, which is what makes the checkerboard read as something you can stand on
//   rather than a picture of one.
//
// Everything is derived from the tile grid, so it costs one hash and one small
// noise per fragment and stays inside a mobile frame budget.

uniform vec3 color_a : source_color = vec3(0.42, 0.62, 0.35);
uniform vec3 color_b : source_color = vec3(0.5, 0.7, 0.42);
uniform vec3 side_color : source_color = vec3(0.2, 0.3, 0.18);
uniform float cell = 2.0;
uniform float roughness_value : hint_range(0.0, 1.0) = 0.75;
uniform float metallic_value : hint_range(0.0, 1.0) = 0.0;
uniform bool local_space = false;
// How far one tile's colour may drift from the next, as a fraction of itself.
uniform float jitter_amount : hint_range(0.0, 0.4) = 0.09;
// How much speckle the surface carries, on both albedo and roughness.
uniform float grain_amount : hint_range(0.0, 1.0) = 0.35;
// Width of the chamfer at a tile edge, in tile units, and how bright its
// lit side is. Zero width leaves the old flat seam.
uniform float bevel_width : hint_range(0.0, 0.3) = 0.09;
uniform float bevel_light : hint_range(0.0, 1.0) = 0.45;
// VFX: a tileable mottled texture multiplied over the albedo, sampled on the
// same world-space grid the checker uses, so a floor carries a skin of grain
// on top of the tile pattern. Zero amount leaves the old flat surface.
uniform sampler2D detail_tex : source_color, filter_linear_mipmap, repeat_enable;
uniform float detail_amount : hint_range(0.0, 1.0) = 0.0;
uniform float detail_scale = 0.35;

varying vec3 tile_position;
varying vec3 tile_normal;

void vertex() {
	if (local_space) {
		tile_position = VERTEX;
		tile_normal = NORMAL;
	} else {
		tile_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
		tile_normal = normalize((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);
	}
}

// One number per tile. Cheap, and stable: the same tile always gets the same
// value, so the floor does not shimmer as the marble moves over it.
float hash21(vec2 cell_id) {
	return fract(sin(dot(cell_id, vec2(127.1, 311.7))) * 43758.5453);
}

// Speckle: value noise sampled at a fixed world rate, so it stays the same
// size on screen no matter how big the block it lands on is.
float speckle(vec2 point) {
	vec2 p0 = floor(point);
	vec2 f = fract(point);
	f = f * f * (3.0 - 2.0 * f);
	return mix(
		mix(hash21(p0), hash21(p0 + vec2(1.0, 0.0)), f.x),
		mix(hash21(p0 + vec2(0.0, 1.0)), hash21(p0 + vec2(1.0, 1.0)), f.x), f.y);
}

void fragment() {
	vec3 facing = abs(tile_normal);
	bool is_top = tile_normal.y > 0.6;
	vec2 uv = tile_position.xz;
	if (!is_top) {
		uv = facing.x > facing.z ? tile_position.zy : tile_position.xy;
	}
	vec2 scaled = uv / cell + 0.0005;
	vec2 tile = floor(scaled);
	vec2 inside = fract(scaled);
	float checker = mod(tile.x + tile.y, 2.0);
	// A thin dark seam between tiles gives the floor some grain at speed.
	float seam = 1.0 - step(0.03, min(min(inside.x, inside.y), min(1.0 - inside.x, 1.0 - inside.y)));

	// Jitter: one hash per tile, applied to whichever colour the checker chose,
	// so the two colours of the checkerboard drift independently.
	float jitter = (hash21(tile + 0.5) - 0.5) * 2.0 * jitter_amount;
	// Grain: two octaves, the finer one doing most of the work.
	float grain = speckle(uv * 26.0) * 0.65 + speckle(uv * 61.0) * 0.35;
	float speck = (grain - 0.5) * grain_amount;

	vec3 top = mix(color_a, color_b, checker) * (1.0 + jitter);
	top *= mix(1.0, 0.8, seam);
	top *= 1.0 + speck;
	// VFX v2: the sides used to carry the same value as the top, so a slab
	// read as one flat card. They now sit a clear step darker, which is what
	// gives every platform a lit face and a shaded face.
	vec3 side = side_color * mix(0.85, 1.0, checker) * 0.72;
	side *= 1.0 + speck * 0.6;
	vec3 albedo = is_top ? top : side;
	// VFX: mottled detail over the whole surface. The texture is a bright
	// mottle (~0.75..1.0), so it is remapped around 1.0 to stay a multiplier
	// rather than a wash. Sampled on the same world grid as the checker.
	if (detail_amount > 0.0) {
		float mottle = texture(detail_tex, tile_position.xz * detail_scale).r;
		albedo *= mix(1.0, mottle * 1.5 - 0.25, detail_amount);
	}

	// Bevel: how far inside the tile we are, in tile units, folded through the
	// chamfer width. `edge` is 0 at the middle of a tile and 1 in the grout.
	float distance_to_edge = min(min(inside.x, 1.0 - inside.x), min(inside.y, 1.0 - inside.y));
	float edge = 1.0 - clamp(distance_to_edge / max(bevel_width, 0.0001), 0.0, 1.0);
	// Which edge is nearest, and which way it lies. The chamfer slopes down
	// toward it, so the grout line reads as a groove the sun can rake across.
	vec2 offset = (inside - 0.5) * 2.0;
	vec2 nearest = abs(offset).x > abs(offset).y
			? vec2(sign(offset.x), 0.0) : vec2(0.0, sign(offset.y));
	albedo *= 1.0 - edge * 0.28;
	albedo += edge * edge * bevel_light * 0.12;
	// VFX v2: a faint fresnel rim so a surface grazing the view picks up a
	// little sky light at its silhouette instead of ending in a hard edge.
	float fresnel = pow(1.0 - abs(dot(normalize(NORMAL), normalize(VIEW))), 3.0);
	albedo += fresnel * 0.05;

	ALBEDO = albedo;
	// Roughness carries more of the grain than the colour does: a speckled skin
	// scatters light unevenly long before it looks a different colour.
	ROUGHNESS = clamp(roughness_value + speck * 0.35 + edge * 0.12, 0.02, 1.0);
	METALLIC = metallic_value;
	if (is_top) {
		// The tile grid runs on world X and Z, so the slope direction is known
		// in world space; the engine wants NORMAL in view space, so the tilt is
		// carried across by the view matrix.
		vec3 slope_world = normalize(vec3(-nearest.x, 0.0, -nearest.y));
		vec3 slope_view = normalize((VIEW_MATRIX * vec4(slope_world, 0.0)).xyz);
		NORMAL = normalize(NORMAL + slope_view * (edge * bevel_light));
	}
}
