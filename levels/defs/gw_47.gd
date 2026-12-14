extends LevelDef
## Generated (Glassworks 47/48, tier 2): bumper_alley, bounce_up, ferry, step_climb, laser_field.


func _init() -> void:
	id = &"gw_47"
	title = "Vapor Bumpers"
	hint = "The bumpers scatter you. The platform will not wait. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 33.4
	silver_time = 53.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bumpers(5)
	t.run(4, 1)
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(53)
