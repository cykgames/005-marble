extends LevelDef
## Generated (Glassworks 25/48, tier 2): ramp_climb, gap_hop, zigzag, fan_lift, turntable.


func _init() -> void:
	id = &"gw_25"
	title = "Frost Ramp"
	hint = "Take the slope. Zigzag onward. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 22
	silver_time = 35.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.ramp(8, 3)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(3, 1)
	t.turntable(2.8, 1.1)
	t.run(4, 1)
	t.tip("The floor turns under you")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(31)
