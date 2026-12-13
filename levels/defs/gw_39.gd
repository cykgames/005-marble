extends LevelDef
## Generated (Glassworks 39/48, tier 2): bounce_gap, beam_narrow, fan_lift, ferry, step_climb.


func _init() -> void:
	id = &"gw_39"
	title = "Crystal Bounce"
	hint = "Bounce up, jump the gap. Ride the updraft. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 27.1
	silver_time = 43.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.beam(12, 2)
	t.run(3, 1)
	t.checkpoint()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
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
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(45)
