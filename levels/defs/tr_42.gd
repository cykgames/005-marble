extends LevelDef
## Generated (Tidal Reef 42/48, tier 2): gap_hop, bridge_build, ferry, bounce_up, belt_ride.


func _init() -> void:
	id = &"tr_42"
	title = "Pearl Leap"
	hint = "Mind the gaps. The platform will not wait. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 28.3
	silver_time = 45.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.bridge(10, 0.0, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.belt(10, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3048)
