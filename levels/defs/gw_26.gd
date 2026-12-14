extends LevelDef
## Generated (Glassworks 26/48, tier 2): ferry, fan_lift, ice_lane, step_climb, fan_bridge.


func _init() -> void:
	id = &"gw_26"
	title = "Mirror Fan"
	hint = "The platform will not wait. Ice keeps your speed. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 32.2
	silver_time = 51.5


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
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.trap(PowerUps.Kind.HEAVY)
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(32)
