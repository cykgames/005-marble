extends LevelDef
## Generated (Aurora Veil 1/36, tier 2): laser_field, zigzag, laser_mover, bridge_race, veil_glide.


func _init() -> void:
	id = &"av_01"
	title = "Aurora Lasers"
	hint = "Wait for the dark. The lasers wait for no platform. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 44.5
	silver_time = 71.2
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.trap(PowerUps.Kind.SLOW)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4007)
