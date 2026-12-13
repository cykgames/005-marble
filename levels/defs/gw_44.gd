extends LevelDef
## Generated (Glassworks 44/48, tier 2): beam_narrow, fan_lift, crumble_cross, ferry, slalom.


func _init() -> void:
	id = &"gw_44"
	title = "Mirror Beam"
	hint = "Stay on the beam. The tiles will not hold. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 34.8
	silver_time = 55.7


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.beam(14, 2)
	t.run(3, 1)
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(50)
