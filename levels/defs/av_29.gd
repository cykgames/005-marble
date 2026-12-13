extends LevelDef
## Generated (Aurora Veil 29/36, tier 2): zigzag, dark_crumbles, bounce_up, bridge_race, veil_glide.


func _init() -> void:
	id = &"av_29"
	title = "Star Zigzag"
	hint = "Zigzag onward. The pad throws you up. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 32
	silver_time = 51.2
	dark = true
	wind = Vector3(-2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4035)
