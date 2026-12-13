extends LevelDef
## Generated (Glassworks 10/36, tier 0): ferry, fan_bridge, step_climb.


func _init() -> void:
	id = &"gw_10"
	title = "Crystal Ferry"
	hint = "The platform will not wait. Fan up, bridge across. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 27.6
	silver_time = 44.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(6, 8)
	t.run(5, 1)
	t.run(3, 1)
	t.fan(2.5)
	t.bridge(10, 6, 2)
	t.run(4, 1)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(16)
