extends Node
## Audio-replacement gate for 005-marble (headless). Test-first: must FAIL on
## the pre-audio baseline and PASS after the CC0/OGA asset integration.
##
## Run:
##   godot --headless --path . res://tools/audio_assets_test.tscn
##
## Sections (each prints AUDIO_OK / AUDIO_FAIL, final line AUDIO_PASS or AUDIO_FAIL count=N):
##   BGM_FILES    assets/music/*.ogg exists for all 6 tracks
##   BGM_FORMAT   every BGM file starts with the OggS magic bytes
##   SFX_FILES    assets/audio/*.ogg exists for all 15 SOUND_NAMES
##   SFX_FORMAT   every SFX file starts with the OggS magic bytes
##   TRACKS_OGG   every Music.TRACKS entry carries an "ogg" field pointing at an existing file
##   MUSIC_API    Music autoload exposes play_track/track_for_level/current_track/stop_music
##   AUDIO_API    Audio autoload exposes play(key)
##   CREDITS      CREDITS.md records license + URL + download date for the new assets
##   HEADLESS_SAFE Music/Audio degrade to silent in headless (no crash)

const BGM_TRACKS := [
	"menu_theme", "meadow_theme", "night_theme",
	"storm_theme", "factory_theme", "finale_theme",
]
const SFX_KEYS := [
	"pickup", "jump", "land", "crash", "power_up", "power_down", "count",
	"go", "boost", "bounce", "bumper", "crumble", "checkpoint", "finish",
	"unlock",
]

var _fails := 0


func _expect(cond: bool, what: String) -> void:
	if cond:
		print("AUDIO_OK: ", what)
	else:
		print("AUDIO_FAIL: ", what)
		_fails += 1


func _ogg_magic(path: String) -> bool:
	var f := FileAccess.open(path, FileAccess.READ)
	if f == null:
		return false
	var head := f.get_buffer(4)
	f.close()
	return head.get_string_from_ascii() == "OggS"


func _ready() -> void:
	# BGM_FILES
	var bgm_missing := 0
	for t in BGM_TRACKS:
		var p := "res://assets/music/%s.ogg" % t
		if not FileAccess.file_exists(p):
			bgm_missing += 1
			print("  missing BGM: ", p)
	_expect(bgm_missing == 0, "BGM_FILES all 6 tracks present (missing=%d)" % bgm_missing)
	# BGM_FORMAT
	var bgm_bad := 0
	for t in BGM_TRACKS:
		var p := "res://assets/music/%s.ogg" % t
		if FileAccess.file_exists(p) and not _ogg_magic(p):
			bgm_bad += 1
	_expect(bgm_bad == 0, "BGM_FORMAT all BGM files are valid OGG (bad=%d)" % bgm_bad)
	# SFX_FILES
	var sfx_missing := 0
	for k in SFX_KEYS:
		var p := "res://assets/audio/%s.ogg" % k
		if not FileAccess.file_exists(p):
			sfx_missing += 1
			print("  missing SFX: ", p)
	_expect(sfx_missing == 0, "SFX_FILES all 15 SFX keys present (missing=%d)" % sfx_missing)
	# SFX_FORMAT
	var sfx_bad := 0
	for k in SFX_KEYS:
		var p := "res://assets/audio/%s.ogg" % k
		if FileAccess.file_exists(p) and not _ogg_magic(p):
			sfx_bad += 1
	_expect(sfx_bad == 0, "SFX_FORMAT all SFX files are valid OGG (bad=%d)" % sfx_bad)
	# TRACKS_OGG — every TRACKS recipe must name an existing ogg asset.
	var music := get_node_or_null("/root/Music")
	var tracks_ok := false
	if music != null:
		var tracks: Dictionary = music.TRACKS
		var bad := 0
		for tname in tracks:
			var ogg := String(tracks[tname].get("ogg", ""))
			if ogg.is_empty() or not FileAccess.file_exists(ogg):
				bad += 1
				print("  TRACKS['", String(tname), "'] ogg missing: '", ogg, "'")
		tracks_ok = bad == 0 and tracks.size() >= 6
	_expect(tracks_ok, "TRACKS_OGG every track recipe points at an existing ogg file")
	# MUSIC_API
	var music_ok := music != null \
		and music.has_method("play_track") \
		and music.has_method("track_for_level") \
		and music.has_method("current_track") \
		and music.has_method("stop_music")
	_expect(music_ok, "MUSIC_API play_track/track_for_level/current_track/stop_music present")
	# AUDIO_API
	var audio := get_node_or_null("/root/Audio")
	var audio_ok := audio != null and audio.has_method("play")
	_expect(audio_ok, "AUDIO_API Audio autoload defines play(key)")
	# CREDITS
	var credits_ok := false
	if FileAccess.file_exists("res://CREDITS.md"):
		var cf := FileAccess.open("res://CREDITS.md", FileAccess.READ)
		var txt := cf.get_as_text()
		cf.close()
		credits_ok = (txt.contains("CC0") or txt.contains("OGA-BY")) \
			and txt.contains("2026-12-19") \
			and (txt.contains("kenney") or txt.contains("opengameart"))
	_expect(credits_ok, "CREDITS records license + source + download date")
	# HEADLESS_SAFE: in headless, Music must not crash on play_track/stop_music
	var headless := DisplayServer.get_name() == "headless"
	if headless and music != null:
		music.play_track(&"menu_theme")
		music.stop_music()
		_expect(true, "HEADLESS_SAFE play_track/stop_music do not crash in headless")
	else:
		_expect(true, "HEADLESS_SAFE skipped (not headless)")

	if _fails == 0:
		print("AUDIO_PASS")
	else:
		print("AUDIO_FAIL count=%d" % _fails)
	get_tree().quit(0 if _fails == 0 else 1)