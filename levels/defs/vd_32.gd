extends LevelDef
## Generated (Verdant Deep 32/48, tier 2): gap_hop, mud_pit, bounce_gap, zigzag, jet_run.


func _init() -> void:
	id = &"vd_32"
	title = "Thorn Leap"
	hint = "Mind the gaps. Bounce up, jump the gap. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 26
	silver_time = 41.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.mud(10)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.jet(12, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1038)
