extends LevelDef
## Generated (Glassworks 40/48, tier 2): turn_loop, step_climb, crumble_cross, fan_lift, slalom.


func _init() -> void:
	id = &"gw_40"
	title = "Crystal Loop"
	hint = "Follow the turns. The tiles will not hold. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 26
	silver_time = 41.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.secret_guard(3.0, 3.6)
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(46)
