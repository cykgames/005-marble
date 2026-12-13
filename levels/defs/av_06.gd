extends LevelDef
## Generated (Aurora Veil 6/36, tier 2): laser_field, dark_crumbles, fan_lift, turn_loop, run.


func _init() -> void:
	id = &"av_06"
	title = "Veil Lasers"
	hint = "Wait for the dark. Ride the updraft. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 26
	silver_time = 41.6
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(8, 3)
	t.tip("A clean roll")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4012)
