extends LevelDef
## Generated (Aurora Veil 8/48, tier 2): turntable, fan_lift, bridge_race, bounce_up, laser_field.


func _init() -> void:
	id = &"av_08"
	title = "Polar Turntable"
	hint = "The floor turns under you. Beat the bridge timer. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 28.7
	silver_time = 45.9
	dark = true
	wind = Vector3(2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.turntable(2.8, 1.1)
	t.run(4, 1)
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(4014)
