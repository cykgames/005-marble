extends LevelDef
## Generated (Aurora Veil 15/48, tier 2): beam_narrow, bridge_race, ferry, laser_field, step_climb.


func _init() -> void:
	id = &"av_15"
	title = "Comet Beam"
	hint = "Stay on the beam. The platform will not wait. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 39.4
	silver_time = 63
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.beam(14, 1)
	t.run(3, 1)
	t.run(3, 1)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(4021)
