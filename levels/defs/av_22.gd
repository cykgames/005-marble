extends LevelDef
## Generated (Aurora Veil 22/48, tier 2): fan_lift, run, ferry, laser_mover, veil_glide.


func _init() -> void:
	id = &"av_22"
	title = "Nimbus Fan"
	hint = "Ride the updraft. The platform will not wait. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 37.9
	silver_time = 60.6
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.run(8, 3)
	t.checkpoint()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.tip("The lasers wait for no platform")
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.trap(PowerUps.Kind.HEAVY)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4028)
