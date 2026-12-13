extends LevelDef
## Generated (Aurora Veil 8/36, tier 2): fan_lift, bridge_race, bounce_up, laser_field, dark_crumbles.


func _init() -> void:
	id = &"av_08"
	title = "Polar Fan"
	hint = "Ride the updraft. The pad throws you up. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 32.2
	silver_time = 51.5
	dark = true
	wind = Vector3(2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.run(3, 1)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(4014)
