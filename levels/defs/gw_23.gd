extends LevelDef
## Generated (Glassworks 23/48, tier 1): ramp_climb, bounce_gap, zigzag, ice_turn.


func _init() -> void:
	id = &"gw_23"
	title = "Vapor Ramp"
	hint = "Take the slope. Zigzag onward. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 20.2
	silver_time = 32.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.ramp(8, 2.5)
	t.run(4, 1)
	t.run(3, 1)
	t.bounce(2.5)
	t.gap(3)
	t.run(5, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.ice(8, 1)
	t.turn(Trail.RIGHT)
	t.ice(8, 1)
	t.tip("Brake before the corner")
	t.finish()
	b.scenery(29)
