extends LevelDef
## Generated (Glassworks 2/48, tier 0): slalom, fan_bridge, ramp_climb.


func _init() -> void:
	id = &"gw_02"
	title = "Mirror Weave"
	hint = "Weave between the blocks. Fan up, bridge across. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 24.2
	silver_time = 38.7


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(3, 1)
	t.slalom(3)
	t.run(4, 1)
	t.run(3, 1)
	t.fan(2.5)
	t.bridge(12, 6, 2)
	t.run(4, 1)
	t.run(3, 1)
	t.ramp(8, 2)
	t.run(4, 1)
	t.tip("Take the slope")
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(8)
