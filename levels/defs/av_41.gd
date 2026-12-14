extends LevelDef
## Generated (Aurora Veil 41/48, tier 2): bounce_up, zigzag, laser_mover, run, bridge_race.


func _init() -> void:
	id = &"av_41"
	title = "Star Bounce"
	hint = "The pad throws you up. The lasers wait for no platform. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 37.7
	silver_time = 60.3
	dark = true
	wind = Vector3(-2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.tip("The lasers wait for no platform")
	t.secret_guard(3.0, 3.6)
	t.run(10, 2)
	t.tip("A clean roll")
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4047)
