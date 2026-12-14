extends LevelDef
## Generated (Aurora Veil 24/48, tier 2): crumble_cross, zigzag, bounce_up, fan_lift, turntable.


func _init() -> void:
	id = &"av_24"
	title = "Nimbus Crumble"
	hint = "The tiles will not hold. The pad throws you up. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 23.3
	silver_time = 37.3
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.secret_side(-1)
	t.run(3, 1)
	t.turntable(2.8, 1.1)
	t.run(4, 1)
	t.tip("The floor turns under you")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4030)
