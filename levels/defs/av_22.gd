extends LevelDef
## Generated (Aurora Veil 22/36, tier 2): fan_lift, run, beam_narrow, dark_crumbles, crumble_cross.


func _init() -> void:
	id = &"av_22"
	title = "Nimbus Crumble"
	hint = "Ride the updraft. Stay on the beam. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 26.8
	silver_time = 42.9
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.run(12, 3)
	t.checkpoint()
	t.run(3, 1)
	t.beam(12, 2)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.trap(PowerUps.Kind.HEAVY)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4028)
