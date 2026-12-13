extends LevelDef
## Generated (Verdant Deep 20/36, tier 2): bounce_up, arena, bounce_gap, run, belt_ride.


func _init() -> void:
	id = &"vd_20"
	title = "Thorn Bounce"
	hint = "The pad throws you up. Bounce up, jump the gap. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 25.9
	silver_time = 41.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(3, 1)
	t.arena(14.0, 6, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.run(12, 1)
	t.tip("A clean roll")
	t.run(3, 1)
	t.belt(12, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.trap(PowerUps.Kind.SLOW)
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1026)
