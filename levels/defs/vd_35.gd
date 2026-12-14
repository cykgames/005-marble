extends LevelDef
## Generated (Verdant Deep 35/48, tier 2): gap_hop, slalom, crumble_cross, drop_run, bounce_gap.


func _init() -> void:
	id = &"vd_35"
	title = "Root Leap"
	hint = "Mind the gaps. The tiles will not hold. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 26.8
	silver_time = 42.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1041)
