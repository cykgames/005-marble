extends LevelDef
## Generated (Glassworks 43/48, tier 2): bounce_up, crumble_cross, fan_lift, turn_loop, bounce_gap.


func _init() -> void:
	id = &"gw_43"
	title = "Frost Bounce"
	hint = "The pad throws you up. Ride the updraft. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 20.7
	silver_time = 33.1


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.secret_below(-1)
	t.checkpoint()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(49)
