extends LevelDef
## Generated (Aurora Veil 16/48, tier 2): zigzag, patrol_run, fan_lift, crumble_cross, bounce_up.


func _init() -> void:
	id = &"av_16"
	title = "Nimbus Zigzag"
	hint = "Zigzag onward. Ride the updraft. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 22
	silver_time = 35.2
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.trap(PowerUps.Kind.HEAVY)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4022)
