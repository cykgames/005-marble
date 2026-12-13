extends LevelDef
## Generated (Glassworks 38/48, tier 2): bounce_gap, ferry, ramp_climb, fan_lift, bumper_alley.


func _init() -> void:
	id = &"gw_38"
	title = "Mirror Bounce"
	hint = "Bounce up, jump the gap. Take the slope. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 29.5
	silver_time = 47.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.ramp(8, 3)
	t.run(4, 1)
	t.tip("Take the slope")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(3, 1)
	t.bumpers(5)
	t.run(4, 1)
	t.tip("The bumpers scatter you")
	t.trap(PowerUps.Kind.DIZZY)
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(44)
