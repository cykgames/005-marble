extends LevelDef
## Generated (Glassworks 35/36, tier 2): turn_loop, ice_lane, beam_narrow, bounce_gap, ferry.


func _init() -> void:
	id = &"gw_35"
	title = "Vapor Loop"
	hint = "Follow the turns. Stay on the beam. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 28.5
	silver_time = 45.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.ice(14, 1)
	t.checkpoint()
	t.run(3, 1)
	t.beam(12, 1)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(41)
