extends Node
## W5B cross-game integration helper for 005-marble (headless, no gameplay).
## Sections (cmdline user args after "--", e.g. `-- section=count`):
##   count : LevelCatalog.count() == 300 (60 hand-written + 5 chapters x 48)
##   music : every level (LevelCatalog.at(i)) resolves through
##           Music.track_for_level(def, i) to a track in Music.TRACKS
## Run: godot --headless --path . res://tools/w5_count.tscn [-- section=all]
## Prints W5_COUNT_PASS/FAIL, W5_MUSIC_PASS/FAIL per executed section, then
## W5_PASS or W5_FAIL count=N. Exit 0 only if every executed section passes.

const EXPECT_COUNT := 300

var _fails := 0


func _expect(cond: bool, what: String) -> void:
	if cond:
		print("W5_OK: ", what)
	else:
		_fails += 1
		print("W5_FAIL: ", what)


func _ready() -> void:
	var sections := "all"
	for a in OS.get_cmdline_user_args():
		var kv := a.split("=", true, 1)
		if kv.size() == 2 and kv[0] == "section":
			sections = kv[1]
	var list := sections.split(",")
	if list.has("all") or list.has("count"):
		_sec_count()
	if list.has("all") or list.has("music"):
		_sec_music()
	if _fails == 0:
		print("W5_PASS")
		get_tree().quit(0)
	else:
		print("W5_FAIL count=", _fails)
		get_tree().quit(1)


func _sec_count() -> void:
	var f0 := _fails
	var n := LevelCatalog.count()
	_expect(n == EXPECT_COUNT, "LevelCatalog.count()==%d (got %d)" % [EXPECT_COUNT, n])
	_sec_report("COUNT", f0)


func _sec_music() -> void:
	var f0 := _fails
	var music := get_node_or_null("/root/Music")
	if music == null:
		_fails += 1
		print("W5_FAIL: /root/Music autoload missing")
		_sec_report("MUSIC", f0)
		return
	var tracks: Dictionary = music.TRACKS
	var total := LevelCatalog.count()
	var bad := 0
	for i in total:
		var def := LevelCatalog.at(i)
		var t: StringName = music.track_for_level(def, i)
		if not tracks.has(t):
			bad += 1
			print("W5_FAIL: level %d -> unknown track '%s'" % [i, String(t)])
	_expect(bad == 0, "all %d levels map to a known track (%d bad)" % [total, bad])
	_sec_report("MUSIC", f0)


func _sec_report(name: String, f0: int) -> void:
	if _fails == f0:
		print("W5_%s_PASS" % name)
	else:
		print("W5_%s_FAIL count=%d" % [name, _fails - f0])