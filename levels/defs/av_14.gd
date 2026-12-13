extends LevelDef
## Generated (Aurora Veil 14/36, tier 2): dark_crumbles, crumble_cross, fan_lift, ferry, bounce_up.


func _init() -> void:
	id = &"av_14"
	title = "Polar Crumble"
	hint = "The dark hides the tiles. Ride the updraft. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 31.8
	silver_time = 50.9
	dark = true
	wind = Vector3(2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(4020)
