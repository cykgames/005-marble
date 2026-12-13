extends LevelDef
## Generated (Aurora Veil 19/36, tier 2): turn_loop, veil_glide, ferry, zigzag, fan_lift.


func _init() -> void:
	id = &"av_19"
	title = "Aurora Loop"
	hint = "Follow the turns. The platform will not wait. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 29.2
	silver_time = 46.7
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.checkpoint()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.trap(PowerUps.Kind.DIZZY)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4025)
