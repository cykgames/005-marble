extends LevelDef
## Generated (Glassworks 12/48, tier 0): bumper_alley, step_climb, turn_loop.


func _init() -> void:
	id = &"gw_12"
	title = "Prism Bumpers"
	hint = "The bumpers scatter you. Climb as you go. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 16.6
	silver_time = 26.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bumpers(3)
	t.run(4, 1)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.finish()
	b.scenery(18)
