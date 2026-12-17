extends LevelDef
## Teaches rolling, turning and what gems are for. Kerbs everywhere: nobody
## should fall off the first level.


func _init() -> void:
	id = &"first_roll"
	title = "First Roll"
	hint = "Find your feet. Well, your roll."
	gold_time = 12.0
	silver_time = 20.0


func build(b: LevelBuilder) -> void:
	b.start(Vector3(0, 0, 1))
	# The secret diamond: on a ledge behind the start, over the kerb.
	b.secret_ledge(Vector3(0, -2.5, 7.5))
	b.tip_touch(Vector3(0, 0, 1), "Drag the stick to roll. Swipe anywhere else to look around.",
		"Drag on the left half of the screen to roll. WASD works too.")
	b.floor(0, -7, 8, 22)
	b.wall(Vector3(-3.8, 0, 3.8), Vector3(3.8, 0, 3.8))
	b.wall(Vector3(-3.8, 0, 3.8), Vector3(-3.8, 0, -25.8))
	b.wall(Vector3(3.8, 0, 3.8), Vector3(3.8, 0, -18))
	b.gem_line(Vector3(0, 0, -4), Vector3(0, 0, -16), 4)

	b.tip_touch(Vector3(0, 0, -15), "The camera follows you on its own. Swipe to look around.",
		"The camera follows you on its own. Q and E turn it.", 4.0)
	b.floor(8, -22, 24, 8)
	b.wall(Vector3(-3.8, 0, -25.8), Vector3(20, 0, -25.8))
	b.wall(Vector3(3.8, 0, -18.2), Vector3(20, 0, -18.2))
	b.gem_line(Vector3(4, 0, -22), Vector3(16, 0, -22), 4)

	b.ramp(Vector3(20, 0, -22), Vector3(28, 2, -22), 8)
	b.tip(Vector3(18, 0, -22), "Collect every gem to open the finish.", 4.0)
	b.floor(34, -22, 12, 12, 2)
	b.wall(Vector3(39.8, 2, -27.8), Vector3(39.8, 2, -16.2))
	b.wall(Vector3(28, 2, -27.8), Vector3(39.8, 2, -27.8))
	b.wall(Vector3(28, 2, -16.2), Vector3(39.8, 2, -16.2))
	b.gem(Vector3(31, 2, -19))
	b.gem(Vector3(31, 2, -25))
	b.finish_at(Vector3(36, 2, -22))
