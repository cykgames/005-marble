extends Node
## Asset music for 005-marble: six looping tracks (CC0 / OGA-BY 3.0), one per
## mood the level generator can ask for. Replaces the old procedural
## AudioStreamGenerator chiptune synthesiser with real OGG assets (see
## CREDITS.md for sources).
##
## TRACKS keeps the six track names (tools/w5_count.gd asserts every level
## maps to a known track) plus an "ogg" field naming the streamed asset.
##
## Track selection is automatic: scene changes outside game.tscn play the
## menu tune; game.gd calls play_track(track_for_level(...)) per level.
## SFX duck the music through the `sfx_played` signal emitted by the Audio
## autoload. The music volume setting is persisted in user://marble_runner.cfg.
##
## Headless safety: when DisplayServer is headless no AudioStreamPlayer is
## created and play_track/stop_music only update the mapping state.

const CROSSFADE_SECONDS := 0.5
const FADE_FLOOR_DB := -40.0
## Master music volume floor for fades; the audible level is music_volume_db.
const FADE_SPEED_DB := 68.0
## How far the music dips (dB) while a sound effect plays. The old synth
## ducked by a linear gain of 0.6 (~-4.4 dB); same audible effect here.
const DUCK_DIP_DB := -4.4
## Duck recovery speed, dB per second (old: linear 0.6 -> 1.0 in ~0.29 s).
const DUCK_RECOVER_DB := 15.5
## Where the music volume setting lives, shared with the rest of the save.
const SAVE_PATH := "user://marble_runner.cfg"
const SAVE_SECTION := "audio"
const SAVE_KEY_VOLUME := "music_volume_db"

## The six tracks. Each differs in character on purpose:
##  - menu_theme:    calm, slow, welcoming.
##  - meadow_theme:  bright and bouncy (default level theme).
##  - night_theme:   sparse, dark, long notes (dark/night/jungle/aurora).
##  - storm_theme:   driving, urgent (windy/storm/tidal levels).
##  - factory_theme: mechanical, arpeggiated (foundry/ember levels).
##  - finale_theme:  triumphant fanfare (last two levels of the tour).
##
## A static var rather than a const: dictionary literals are not constant
## expressions in GDScript.
static var TRACKS: Dictionary = {
	&"menu_theme": {"ogg": "res://assets/music/menu_theme.ogg"},
	&"meadow_theme": {"ogg": "res://assets/music/meadow_theme.ogg"},
	&"night_theme": {"ogg": "res://assets/music/night_theme.ogg"},
	&"storm_theme": {"ogg": "res://assets/music/storm_theme.ogg"},
	&"factory_theme": {"ogg": "res://assets/music/factory_theme.ogg"},
	&"finale_theme": {"ogg": "res://assets/music/finale_theme.ogg"},
}

## Master music volume in dB, persisted with the rest of the save.
var music_volume_db: float = -6.0:
	set(value):
		music_volume_db = clampf(value, FADE_FLOOR_DB, 6.0)
		if not _headless and not _players.is_empty() and _players[_active_idx].playing:
			_players[_active_idx].volume_db = music_volume_db
		if not _loading_volume:
			_save_volume()

var _players: Array[AudioStreamPlayer] = []
## Index of the audible (or fading-in) player.
var _active_idx := 0
## Name of the track currently loaded, for the "already playing" check.
var _current: StringName = &""
## Current duck offset in dB (0 = no duck); recovers toward 0 in _process.
var _duck_db := 0.0
## Set while stop_music() fades the active player out.
var _stopping := false
## True while _load_volume() assigns the stored value, so the setter does not
## write the file straight back at startup.
var _loading_volume: bool = false
var _headless: bool = false


func _ready() -> void:
	# Like the SFX bank, music stops with the game instead of playing on.
	process_mode = Node.PROCESS_MODE_PAUSABLE
	_headless = DisplayServer.get_name() == "headless"
	_load_volume()
	if not _headless:
		for i in 2:
			var p := AudioStreamPlayer.new()
			p.volume_db = FADE_FLOOR_DB
			add_child(p)
			_players.append(p)
	# Duck under sound effects, so pickups and crashes stay audible.
	Audio.sfx_played.connect(_on_sfx_played)
	# Follow the scene: menu-ish scenes get the menu tune, the game scene
	# picks its own track from game.gd.
	get_tree().scene_changed.connect(_on_scene_changed)
	_on_scene_changed.call_deferred()


func _process(delta: float) -> void:
	# Duck recovery.
	if _duck_db < 0.0:
		_duck_db = minf(0.0, _duck_db + delta * DUCK_RECOVER_DB)
	if _headless or _players.is_empty():
		return
	if _stopping:
		# Fade the active player out, then stop it.
		var sp := _players[_active_idx]
		if sp.playing:
			sp.volume_db = maxf(FADE_FLOOR_DB, sp.volume_db - delta * FADE_SPEED_DB)
			if sp.volume_db <= FADE_FLOOR_DB:
				sp.stop()
				_stopping = false
		else:
			_stopping = false
		return
	# Fade the active player up toward its target (music level + duck offset).
	var p := _players[_active_idx]
	var target := music_volume_db + _duck_db
	if p.playing and p.volume_db < target:
		p.volume_db = minf(target, p.volume_db + delta * FADE_SPEED_DB)
	# Fade the other player out, then stop it.
	var other := _players[1 - _active_idx]
	if other.playing:
		other.volume_db = maxf(FADE_FLOOR_DB, other.volume_db - delta * FADE_SPEED_DB)
		if other.volume_db <= FADE_FLOOR_DB:
			other.stop()


func exit_tree() -> void:
	for p in _players:
		if p.playing:
			p.stop()


## Starts [param track_name], crossfading from whatever is playing. Unknown
## names are ignored with a warning. Starting the track that is already
## audible does nothing, so restarting a level does not restart the music.
func play_track(track_name: StringName) -> void:
	if not TRACKS.has(track_name):
		push_warning("Music: unknown track '%s'." % String(track_name))
		return
	if track_name == _current and not _headless \
			and not _players.is_empty() and _players[_active_idx].playing:
		return
	_current = track_name
	if _headless:
		return
	var ogg := String(TRACKS[track_name].get("ogg", ""))
	if ogg.is_empty() or not ResourceLoader.exists(ogg):
		push_warning("Music: missing track file '%s'." % ogg)
		return
	var stream := load(ogg) as AudioStreamOggVorbis
	if stream == null:
		push_warning("Music: '%s' is not an OggVorbis stream." % ogg)
		return
	# Looping is baked into the asset by the .ogg.import file (loop=true).
	_stopping = false
	var next := 1 - _active_idx
	var new_p := _players[next]
	new_p.stream = stream
	new_p.volume_db = FADE_FLOOR_DB
	new_p.play()
	_active_idx = next
	_duck_db = 0.0


## Stops the music with a short fade.
func stop_music(fade: bool = true) -> void:
	_current = &""
	if _headless or _players.is_empty():
		return
	var p := _players[_active_idx]
	if not p.playing:
		return
	if not fade:
		p.stop()
		return
	_stopping = true


## Sets and persists the master music volume, in dB.
func set_music_volume_db(db: float) -> void:
	music_volume_db = db


## Picks the track that fits [param level]: the last two levels of the tour
## get the finale, dark levels get the night theme, windy levels the storm
## theme, and the biome name decides the rest.
func track_for_level(level: LevelDef, index: int = -1) -> StringName:
	if index < 0:
		index = GameState.current_level
	if index >= LevelCatalog.count() - 2:
		return &"finale_theme"
	if level != null:
		if level.dark:
			return &"night_theme"
		if level.wind != Vector3.ZERO:
			return &"storm_theme"
		var biome_name := level.biome.biome_name if level.biome != null else ""
		match biome_name:
			"Foundry":
				return &"factory_theme"
			"Storm":
				return &"storm_theme"
			"Night", "Moon":
				return &"night_theme"
			# Generated chapters (glasshouse/jungle/ember/tidal/aurora).
			"Glasshouse":
				return &"meadow_theme"
			"Jungle":
				return &"night_theme"
			"Ember":
				return &"factory_theme"
			"Tidal":
				return &"storm_theme"
			"Aurora":
				return &"night_theme"
	return &"meadow_theme"


## The name of the track that is currently loaded, or empty if none.
func current_track() -> StringName:
	return _current


func _on_scene_changed() -> void:
	var scene := get_tree().current_scene
	var path := scene.scene_file_path if scene != null else ""
	if path != "res://game/game.tscn":
		# Menus, level select and the shop all share the calm menu tune.
		play_track(&"menu_theme")


func _on_sfx_played(_sound_name: StringName) -> void:
	_duck_db = DUCK_DIP_DB


func _load_volume() -> void:
	var config := ConfigFile.new()
	if config.load(SAVE_PATH) != OK:
		return
	_loading_volume = true
	music_volume_db = float(config.get_value(SAVE_SECTION, SAVE_KEY_VOLUME, -6.0))
	_loading_volume = false


func _save_volume() -> void:
	var config := ConfigFile.new()
	# Load first so keys this version does not know about survive the write.
	config.load(SAVE_PATH)
	config.set_value(SAVE_SECTION, SAVE_KEY_VOLUME, music_volume_db)
	config.save(SAVE_PATH)