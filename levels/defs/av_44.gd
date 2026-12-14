extends LevelDef
## Generated (Aurora Veil 44/48, tier 2): gap_hop, run, patrol_run, veil_glide, bridge_race.


func _init() -> void:
	id = &"av_44"
	title = "Star Leap"
	hint = "Mind the gaps. Dodge the patrol. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 25.7
	silver_time = 41.1
	dark = true
	wind = Vector3(2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(8, 3)
	t.checkpoint()
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.secret_below(-1)
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(4050)
