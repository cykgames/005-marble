extends LevelDef
## Generated (Aurora Veil 29/48, tier 2): turntable, zigzag, dark_crumbles, bounce_up, bridge_race.


func _init() -> void:
	id = &"av_29"
	title = "Star Turntable"
	hint = "The floor turns under you. The dark hides the tiles. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 31.3
	silver_time = 50.1
	dark = true
	wind = Vector3(-2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.turntable(2.8, 1.1)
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
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4035)
