extends LevelDef
## Generated (Verdant Deep 17/48, tier 2): belt_ride, crumble_cross, drop_run, ferry, gap_hop.


func _init() -> void:
	id = &"vd_17"
	title = "Root Belt"
	hint = "The belt carries you. Roll off the edges. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 31.7
	silver_time = 50.7


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.belt(12, false, 6)
	t.run(4, 1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1023)
