extends LevelDef
## Generated (Aurora Veil 3/36, tier 2): dark_crumbles, gap_hop, turn_loop, ferry, veil_glide.


func _init() -> void:
	id = &"av_03"
	title = "Comet Crumble"
	hint = "The dark hides the tiles. Follow the turns. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 32.1
	silver_time = 51.4
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(4009)
