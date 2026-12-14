extends LevelDef
## Generated (Glassworks 45/48, tier 2): turntable, bounce_gap, bumper_alley, ice_turn, ramp_climb.


func _init() -> void:
	id = &"gw_45"
	title = "Crystal Turntable"
	hint = "The floor turns under you. The bumpers scatter you. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 24.6
	silver_time = 39.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.turntable(2.8, 1.1)
	t.run(4, 1)
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bumpers(5)
	t.run(4, 1)
	t.tip("The bumpers scatter you")
	t.ice(8, 1)
	t.turn(Trail.LEFT)
	t.ice(8, 1)
	t.tip("Brake before the corner")
	t.run(3, 1)
	t.ramp(8, 3)
	t.run(4, 1)
	t.tip("Take the slope")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(51)
