extends LevelDef
## Generated (Ember Foundry 7/36, tier 1): zigzag, beam_narrow, belt_crumble, crumble_cross.


func _init() -> void:
	id = &"ef_07"
	title = "Cinder Zigzag"
	hint = "Zigzag onward. The belt feeds the crumble. The line never stops. Neither do you."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 26.8
	silver_time = 42.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.run(3, 1)
	t.beam(12, 2)
	t.run(3, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(8, false, 5)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.secret_side(1)
	t.run(3, 1)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.finish()
	b.scenery(2013)
