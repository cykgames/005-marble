extends LevelDef
## Generated (Tidal Reef 13/36, tier 2): bounce_gap, bounce_up, fan_lift, belt_ride, step_climb.


func _init() -> void:
	id = &"tr_13"
	title = "Tide Bounce"
	hint = "Bounce up, jump the gap. Ride the updraft. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 19.1
	silver_time = 30.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(3, 1)
	t.belt(12, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3019)
