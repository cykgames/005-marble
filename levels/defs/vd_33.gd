extends LevelDef
## Generated (Verdant Deep 33/48, tier 2): drop_run, crumble_cross, step_climb, jet_run, run.


func _init() -> void:
	id = &"vd_33"
	title = "Vine Descent"
	hint = "Roll off the edges. Climb as you go. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 23.6
	silver_time = 37.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.jet(12, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(8, 2)
	t.tip("A clean roll")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(1039)
