extends LevelDef
## Generated (Tidal Reef 41/48, tier 2): mud_pit, fan_lift, zigzag, drop_run, bounce_up.


func _init() -> void:
	id = &"tr_41"
	title = "Harbor Tar"
	hint = "The tar slows you down. Zigzag onward. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 22.8
	silver_time = 36.5


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mud(10)
	t.run(4, 1)
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.secret_below(1)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3047)
