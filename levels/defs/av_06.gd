extends LevelDef
## Generated (Aurora Veil 6/48, tier 2): laser_field, dark_crumbles, fan_lift, veil_glide, turntable.


func _init() -> void:
	id = &"av_06"
	title = "Veil Lasers"
	hint = "Wait for the dark. Ride the updraft. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 28.5
	silver_time = 45.6
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.run(3, 1)
	t.turntable(2.8, 1.1)
	t.run(4, 1)
	t.tip("The floor turns under you")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4012)
