extends LevelDef
## Generated (Glassworks 20/48, tier 1): slalom, fan_bridge, bumper_alley, step_climb.


func _init() -> void:
	id = &"gw_20"
	title = "Shard Weave"
	hint = "Weave between the blocks. The bumpers scatter you. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 28.8
	silver_time = 46.1


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.slalom(4)
	t.run(4, 1)
	t.run(3, 1)
	t.fan(3)
	t.bridge(10, 5, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bumpers(4)
	t.run(4, 1)
	t.tip("The bumpers scatter you")
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.finish()
	b.scenery(26)
