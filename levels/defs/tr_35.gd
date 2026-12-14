extends LevelDef
## Generated (Tidal Reef 35/48, tier 2): bridge_build, gap_hop, bounce_up, jet_run, zigzag.


func _init() -> void:
	id = &"tr_35"
	title = "Harbor Bridge"
	hint = "The button builds the bridge. The pad throws you up. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 23.3
	silver_time = 37.3
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bridge(10, 0.0, 2)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.jet(12, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3041)
