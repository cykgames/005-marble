extends LevelDef
## Generated (Aurora Veil 43/48, tier 2): step_climb, run, laser_field, fan_lift, dark_crumbles.


func _init() -> void:
	id = &"av_43"
	title = "Aurora Steps"
	hint = "Climb as you go. Wait for the dark. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 26.4
	silver_time = 42.2
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.run(10, 1)
	t.checkpoint()
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.secret_side(1)
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.trap(PowerUps.Kind.DIZZY)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4049)
