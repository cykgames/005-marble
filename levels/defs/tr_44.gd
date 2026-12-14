extends LevelDef
## Generated (Tidal Reef 44/48, tier 2): bounce_up, turn_loop, fan_lift, jet_run, bridge_build.


func _init() -> void:
	id = &"tr_44"
	title = "Spray Loop"
	hint = "The pad throws you up. Ride the updraft. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 20.4
	silver_time = 32.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(3, 1)
	t.jet(10, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3050)
