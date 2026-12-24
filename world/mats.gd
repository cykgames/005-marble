class_name Mats
extends RefCounted
## Shared material and mesh factories, so a level builds geometry instead of
## building objects.
##
## Two families, and the difference between them matters:
##
## [method solid], [method glow] and [method ghost] hand back a **fresh**
## material every call. A gimmick that pulses its own brightness, tints itself
## when it wakes up or fades itself out owns that material outright, and the
## ones that do are exactly why this file cannot simply cache everything.
##
## [method solid_shared], [method glow_shared] and [method ghost_shared] hand
## back **one** material per recipe, shared by every caller. Use them for
## anything that only ever gets drawn: scenery, trims, the new gimmicks' static
## parts. A foundry level places thirty smokestacks; thirty materials and thirty
## meshes is thirty state changes for one look, so they take the shared path.
##
## The mesh factories ([method box_shared], [method cylinder_shared], …) work
## the same way: one mesh per size, reused by every instance. Godot can only
## batch geometry it recognises as the same mesh, and a course made of a hundred
## boxes that each own a copy of the same cube gets no batching at all.
##
## [method surface] builds the one shader material a level's floors, walls and
## hazards run on.

static var _cache: Dictionary = {}
static var _meshes: Dictionary = {}

const GlowFx = preload("res://fx/glow_fx.gd")


## A flat-coloured material. [param metallic] is for the metal biomes.
static func solid(color: Color, roughness: float, metallic: float = 0.0) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = roughness
	material.metallic = metallic
	return material


## An emissive material: the gems, the glow trim, anything that gives light.
static func glow(color: Color, energy: float) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.emission_enabled = true
	material.emission = color
	material.emission_energy_multiplier = energy
	material.roughness = 0.3
	return material


## A translucent material for beams, force fields and water.
static func ghost(color: Color, alpha: float) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(color, alpha)
	material.emission_enabled = true
	material.emission = color
	material.emission_energy_multiplier = 0.6
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	material.roughness = 0.15
	return material


## A mesh instance wearing [param material], at [param position]. Passing null
## for the material leaves the mesh's own material in charge.
static func mesh(shape: Mesh, material: Material, position := Vector3.ZERO) -> MeshInstance3D:
	var instance := MeshInstance3D.new()
	instance.mesh = shape
	instance.material_override = material
	instance.position = position
	return instance


## A collision shape node at [param position].
static func collider(shape: Shape3D, position := Vector3.ZERO) -> CollisionShape3D:
	var node := CollisionShape3D.new()
	node.shape = shape
	node.position = position
	return node


## A round tube following [param path], as one mesh with smooth normals.
##
## For anything that curves: built from separate straight pieces, a curve
## shows a ridge at every joint.
##
## Each ring is squared up against [param reference], so the path must never
## run along it: where it does, the ring collapses and the tube pinches and
## twists. A coil wound round the Y axis is fine with the default; a flat
## spiral in the XY plane heads straight up twice a turn and needs
## [code]Vector3.BACK[/code].
static func tube(path: PackedVector3Array, radius: float, sides: int = 10,
		reference := Vector3.UP) -> ArrayMesh:
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	var count := path.size()
	for index in count:
		# Direction of travel, averaged across the point so the rings on
		# either side of it meet without a crease.
		var ahead := path[mini(index + 1, count - 1)] - path[maxi(index - 1, 0)]
		var tangent := ahead.normalized()
		var side := (reference - tangent * reference.dot(tangent)).normalized()
		var other := tangent.cross(side)
		for corner in sides:
			var angle := TAU * corner / sides
			var normal := side * cos(angle) + other * sin(angle)
			tool.set_normal(normal)
			tool.add_vertex(path[index] + normal * radius)
	for index in count - 1:
		for corner in sides:
			var a := index * sides + corner
			var b := index * sides + (corner + 1) % sides
			var c := a + sides
			var d := b + sides
			tool.add_index(a)
			tool.add_index(c)
			tool.add_index(b)
			tool.add_index(b)
			tool.add_index(c)
			tool.add_index(d)
	return tool.commit()


# --- Shared (read-only) materials -------------------------------------------

## [method solid] with one material per (colour, roughness, metallic). Only for
## geometry that never changes its own look; anything that tints or pulses must
## take [method solid] and own its material.
static func solid_shared(color: Color, roughness: float,
		metallic: float = 0.0) -> StandardMaterial3D:
	var key := "solid|%f|%f|%f" % [color.to_argb32(), roughness, metallic]
	if _cache.has(key):
		return _cache[key]
	var material := solid(color, roughness, metallic)
	# VFX: world-triplanar mottling + bump + a faint rim so the scenery and
	# the gimmicks' static parts read as material instead of flat colour.
	# In place, on the cached instance: no extra materials, no extra state.
	GlowFx.decorate(material, 0.5, 0.15, 0.55)
	return _remember(key, material)


## [method glow] with one material per (colour, energy).
static func glow_shared(color: Color, energy: float) -> StandardMaterial3D:
	var key := "glow|%f|%f" % [color.to_argb32(), energy]
	return _cache.get(key) if _cache.has(key) else _remember(key, glow(color, energy))


## [method ghost] with one material per (colour, alpha).
static func ghost_shared(color: Color, alpha: float) -> StandardMaterial3D:
	var key := "ghost|%f|%f" % [color.to_argb32(), alpha]
	return _cache.get(key) if _cache.has(key) else _remember(key, ghost(color, alpha))


# --- Shared meshes -----------------------------------------------------------


## A box mesh, one per size. A course of a hundred slabs shares one cube.
static func box_shared(size: Vector3) -> BoxMesh:
	var key := "box|%s" % size
	return _meshes.get(key) if _meshes.has(key) else _remember_mesh(key, _box(size))


## A cylinder mesh, one per shape. Low segment counts: these are props seen
## from a distance, and the marble never inspects them. [param caps] is part of
## the key because a tube with no ends is a different mesh, not a different
## material — and a cached mesh must never be edited by whoever borrows it.
static func cylinder_shared(top: float, bottom: float, height: float,
		radial: int = 8, caps: bool = true) -> CylinderMesh:
	var key := "cyl|%f|%f|%f|%d|%s" % [top, bottom, height, radial, caps]
	if not _meshes.has(key):
		var cylinder := CylinderMesh.new()
		cylinder.top_radius = top
		cylinder.bottom_radius = bottom
		cylinder.height = height
		cylinder.radial_segments = radial
		cylinder.rings = 1
		cylinder.cap_top = caps
		cylinder.cap_bottom = caps
		_remember_mesh(key, cylinder)
	return _meshes[key]


## A cone, built from a cylinder that closes at the top.
static func cone_shared(radius: float, height: float, radial: int = 8) -> CylinderMesh:
	return cylinder_shared(0.001, radius, height, radial)


## A sphere mesh, one per shape. [param height] defaults to a true sphere.
static func sphere_shared(radius: float, radial: int = 12, rings: int = 8,
		height: float = -1.0) -> SphereMesh:
	var key := "sph|%f|%d|%d|%f" % [radius, radial, rings, height]
	if not _meshes.has(key):
		var sphere := SphereMesh.new()
		sphere.radius = radius
		sphere.height = radius * 2.0 if height < 0.0 else height
		sphere.radial_segments = radial
		sphere.rings = rings
		_remember_mesh(key, sphere)
	return _meshes[key]


## A ring: coral fans, buoys, the rim of a crater, a gear's body.
static func torus_shared(inner: float, outer: float, rings: int = 6,
		radial: int = 14) -> TorusMesh:
	var key := "tor|%f|%f|%d|%d" % [inner, outer, rings, radial]
	if not _meshes.has(key):
		var torus := TorusMesh.new()
		torus.inner_radius = inner
		torus.outer_radius = outer
		torus.rings = rings
		torus.ring_segments = radial
		_remember_mesh(key, torus)
	return _meshes[key]


## A flat quad, for banners, ribbons of light and sail cloth.
static func quad_shared(width: float, height: float) -> QuadMesh:
	var key := "quad|%f|%f" % [width, height]
	if not _meshes.has(key):
		var quad := QuadMesh.new()
		quad.size = Vector2(width, height)
		_remember_mesh(key, quad)
	return _meshes[key]


## A triangular prism: rooflines, wedges, shards of broken rock.
static func prism_shared(size: Vector3) -> PrismMesh:
	var key := "prism|%s" % size
	if not _meshes.has(key):
		var prism := PrismMesh.new()
		prism.size = size
		_remember_mesh(key, prism)
	return _meshes[key]


## A capsule: dead trunks, pipes, masts.
static func capsule_shared(radius: float, height: float) -> CapsuleMesh:
	var key := "cap|%f|%f" % [radius, height]
	if not _meshes.has(key):
		var capsule := CapsuleMesh.new()
		capsule.radius = radius
		capsule.height = height
		capsule.radial_segments = 8
		capsule.rings = 4
		_remember_mesh(key, capsule)
	return _meshes[key]


## Drops the shared caches. Only for tests: the caches are meant to live as long
## as the process.
static func clear_cache() -> void:
	_cache.clear()
	_meshes.clear()


static func _box(size: Vector3) -> BoxMesh:
	var mesh := BoxMesh.new()
	mesh.size = size
	return mesh


static func _remember(key: String, material: Material) -> Material:
	_cache[key] = material
	return material


static func _remember_mesh(key: String, mesh: Mesh) -> Mesh:
	_meshes[key] = mesh
	return mesh
