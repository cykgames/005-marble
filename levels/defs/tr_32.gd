extends LevelDef
## Generated (Tidal Reef 32/48, tier 2): ferry, zigzag, drop_run, fan_bridge, bounce_up.


func _init() -> void:
	id = &"tr_32"
	title = "Coral Ferry"
	hint = "The platform will not wait. Roll off the edges. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 34.4
	silver_time = 55


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3038)
