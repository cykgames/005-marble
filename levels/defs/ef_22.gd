extends LevelDef
## Generated (Ember Foundry 22/48, tier 2): ferry, belt_crumble, turn_loop, belt_fight, laser_field.


func _init() -> void:
	id = &"ef_22"
	title = "Bellows Belt"
	hint = "The platform will not wait. Follow the turns. The line never stops. Neither do you."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 39.8
	silver_time = 63.7


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(3, 1)
	t.belt(10, true, 6)
	t.run(4, 1)
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(2028)
