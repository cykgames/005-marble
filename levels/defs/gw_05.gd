extends LevelDef
## Generated (Glassworks 5/36, tier 0): gap_hop, bounce_up, slalom.


func _init() -> void:
	id = &"gw_05"
	title = "Vapor Leap"
	hint = "Mind the gaps. The pad throws you up. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 16.1
	silver_time = 25.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(2.5)
	t.run(5, 1)
	t.run(3, 1)
	t.bounce(2)
	t.run(4, 1)
	t.run(3, 1)
	t.slalom(3)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.finish()
	b.scenery(11)
