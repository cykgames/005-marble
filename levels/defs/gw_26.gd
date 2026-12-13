extends LevelDef
## Generated (Glassworks 26/36, tier 2): ferry, fan_lift, ice_lane, bridge_build, bounce_gap.


func _init() -> void:
	id = &"gw_26"
	title = "Mirror Ferry"
	hint = "The platform will not wait. Ice keeps your speed. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 26.9
	silver_time = 43


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.checkpoint()
	t.ice(10, 2)
	t.tip("Ice keeps your speed")
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.trap(PowerUps.Kind.HEAVY)
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(32)
