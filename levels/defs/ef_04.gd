extends LevelDef
## Generated (Ember Foundry 4/36, tier 1): slalom, beam_narrow, belt_crumble, zigzag.


func _init() -> void:
	id = &"ef_04"
	title = "Bellows Weave"
	hint = "Weave between the blocks. The belt feeds the crumble. The line never stops. Neither do you."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 27.4
	silver_time = 43.8
	gravity_scale = 1.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.slalom(4)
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
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.finish()
	b.scenery(2010)
