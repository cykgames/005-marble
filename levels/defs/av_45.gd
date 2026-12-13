extends LevelDef
## Generated (Aurora Veil 45/48, tier 2): dark_crumbles, ferry, bridge_race, laser_mover, run.


func _init() -> void:
	id = &"av_45"
	title = "Comet Ferry"
	hint = "The dark hides the tiles. Beat the bridge timer. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 47.3
	silver_time = 75.7
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.tip("The lasers wait for no platform")
	t.run(8, 1)
	t.tip("A clean roll")
	t.secret_below(-1)
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4051)
