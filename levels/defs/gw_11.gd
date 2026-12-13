extends LevelDef
## Generated (Glassworks 11/36, tier 0): bridge_build, ramp_climb, ice_turn.


func _init() -> void:
	id = &"gw_11"
	title = "Vapor Bridge"
	hint = "The button builds the bridge. Take the slope. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 17.6
	silver_time = 28.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(3, 1)
	t.bridge(10, 0.0, 2)
	t.run(4, 1)
	t.run(3, 1)
	t.ramp(8, 2)
	t.run(4, 1)
	t.ice(8, 1)
	t.turn(Trail.LEFT)
	t.ice(8, 1)
	t.tip("Brake before the corner")
	t.finish()
	b.scenery(17)
