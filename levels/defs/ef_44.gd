extends LevelDef
## Generated (Ember Foundry 44/48, tier 2): crumble_cross, turn_loop, beam_narrow, slalom, belt_fight.


func _init() -> void:
	id = &"ef_44"
	title = "Forge Crumble"
	hint = "The tiles will not hold. Stay on the beam. Heat and hurry, keep rolling."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 31.8
	silver_time = 50.9
	gravity_scale = 1.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.beam(10, 1)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.run(3, 1)
	t.belt(10, true, 6)
	t.run(4, 1)
	t.tip("Roll back against the belt")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(2050)
