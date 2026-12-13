extends LevelDef
## Generated (Tidal Reef 27/36, tier 2): bridge_build, ferry, ice_lane, belt_ride, mud_pit.


func _init() -> void:
	id = &"tr_27"
	title = "Kelp Bridge"
	hint = "The button builds the bridge. Ice keeps your speed. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 32.2
	silver_time = 51.5
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.checkpoint()
	t.ice(12, 1)
	t.tip("Ice keeps your speed")
	t.run(3, 1)
	t.belt(12, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(3, 1)
	t.mud(6)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3033)
