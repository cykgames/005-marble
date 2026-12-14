extends LevelDef
## Generated (Aurora Veil 12/48, tier 2): patrol_run, crumble_cross, dark_crumbles, ferry, fan_lift.


func _init() -> void:
	id = &"av_12"
	title = "Veil Crumble"
	hint = "Dodge the patrol. The dark hides the tiles. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 32
	silver_time = 51.2
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.secret_below(-1)
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(4018)
