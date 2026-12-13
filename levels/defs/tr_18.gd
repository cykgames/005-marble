extends LevelDef
## Generated (Tidal Reef 18/36, tier 2): bounce_up, bridge_build, ice_lane, ferry, fan_lift.


func _init() -> void:
	id = &"tr_18"
	title = "Pearl Bounce"
	hint = "The pad throws you up. Ice keeps your speed. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 25.8
	silver_time = 41.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(3, 1)
	t.bridge(10, 0.0, 2)
	t.run(4, 1)
	t.checkpoint()
	t.ice(10, 3)
	t.tip("Ice keeps your speed")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3024)
