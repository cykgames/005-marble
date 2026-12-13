extends LevelDef
## Generated (Ember Foundry 25/36, tier 2): bridge_race, crumble_cross, run, step_climb, turn_loop.


func _init() -> void:
	id = &"ef_25"
	title = "Cinder Bridge"
	hint = "Beat the bridge timer. A clean roll. The line never stops. Neither do you."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 28.6
	silver_time = 45.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(8, 2)
	t.tip("A clean roll")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(2031)
