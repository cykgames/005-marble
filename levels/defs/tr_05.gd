extends LevelDef
## Generated (Tidal Reef 5/36, tier 1): turn_loop, zigzag, ferry, fan_bridge.


func _init() -> void:
	id = &"tr_05"
	title = "Harbor Loop"
	hint = "Follow the turns. The platform will not wait. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 32.4
	silver_time = 51.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.fan(3)
	t.bridge(12, 5, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.finish()
	b.scenery(3011)
