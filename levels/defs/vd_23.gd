extends LevelDef
## Generated (Verdant Deep 23/48, tier 2): ferry, bounce_gap, gap_hop, turn_loop, drop_run.


func _init() -> void:
	id = &"vd_23"
	title = "Root Ferry"
	hint = "The platform will not wait. Mind the gaps. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 27
	silver_time = 43.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1029)
