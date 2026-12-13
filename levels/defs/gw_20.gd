extends LevelDef
## Generated (Glassworks 20/36, tier 1): slalom, bumper_alley, step_climb, bounce_up.


func _init() -> void:
	id = &"gw_20"
	title = "Shard Weave"
	hint = "Weave between the blocks. Climb as you go. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 21.8
	silver_time = 34.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.slalom(4)
	t.run(4, 1)
	t.run(3, 1)
	t.bumpers(4)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.bounce(2.5)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.finish()
	b.scenery(26)
