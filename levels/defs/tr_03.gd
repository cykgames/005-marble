extends LevelDef
## Generated (Tidal Reef 3/48, tier 1): gap_hop, bounce_up, fan_lift, step_climb.


func _init() -> void:
	id = &"tr_03"
	title = "Kelp Leap"
	hint = "Mind the gaps. Ride the updraft. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 15.6
	silver_time = 25
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3)
	t.run(5, 1)
	t.secret_guard(3.0, 3.6)
	t.run(3, 1)
	t.bounce(2.5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.fan(3)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.finish()
	b.scenery(3009)
