extends LevelDef
## Generated (Glassworks 2/36, tier 0): slalom, ramp_climb, turn_loop.


func _init() -> void:
	id = &"gw_02"
	title = "Mirror Weave"
	hint = "Weave between the blocks. Take the slope. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 17.8
	silver_time = 28.5


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.slalom(3)
	t.run(4, 1)
	t.run(3, 1)
	t.ramp(8, 2)
	t.run(4, 1)
	t.secret_side(1)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(8)
