extends LevelDef
## Generated (Verdant Deep 39/48, tier 2): ferry, slalom, gap_hop, bounce_gap, patrol_run.


func _init() -> void:
	id = &"vd_39"
	title = "Vine Ferry"
	hint = "The platform will not wait. Mind the gaps. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 30.2
	silver_time = 48.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(1045)
