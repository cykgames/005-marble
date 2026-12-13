extends LevelDef
## Generated (Tidal Reef 45/48, tier 2): reef_cannon, bounce_gap, fan_bridge, ice_lane, step_climb.


func _init() -> void:
	id = &"tr_45"
	title = "Pearl Fan"
	hint = "Aim for the far ledge. Fan up, bridge across. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 30.1
	silver_time = 48.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(10, 0.0)
	t.run(16, 2)
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.ice(14, 3)
	t.tip("Ice keeps your speed")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.secret_side(1)
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3051)
