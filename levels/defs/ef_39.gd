extends LevelDef
## Generated (Ember Foundry 39/48, tier 2): bumper_alley, laser_field, belt_crumble, bridge_race, turn_loop.


func _init() -> void:
	id = &"ef_39"
	title = "Bellows Bumpers"
	hint = "The bumpers scatter you. The belt feeds the crumble. Slag underfoot, the forge waits."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 37.2
	silver_time = 59.5
	gravity_scale = 1.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bumpers(5)
	t.run(4, 1)
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(8, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(2045)
