extends LevelDef
## Generated (Glassworks 36/48, tier 2): turn_loop, slalom, gap_hop, bounce_gap, step_climb.


func _init() -> void:
	id = &"gw_36"
	title = "Prism Loop"
	hint = "Follow the turns. Mind the gaps. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 23.8
	silver_time = 38.1


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(42)
