extends LevelDef
## Generated (Verdant Deep 35/36, tier 2): gap_hop, slalom, crumble_cross, sentry_run, belt_crumble.


func _init() -> void:
	id = &"vd_35"
	title = "Root Leap"
	hint = "Mind the gaps. The tiles will not hold. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 30.3
	silver_time = 48.5


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.run(3, 1)
	t.belt(8, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.secret_below(1)
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(1041)
