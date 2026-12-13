extends Node
## Procedural chiptune music: six tracks synthesised in real time.
##
## Nothing here loads an audio file. Each track is a note pattern plus a
## tempo, and [AudioStreamGenerator] turns it into samples on the fly, so the
## game ships with no music assets and no licensing to track. Two players
## crossfade between tracks, and the whole thing is cheap enough for a phone:
## one pre-allocated buffer per channel, no per-frame allocation.
##
## Usage: [code]Music.play_track(&"meadow_theme")[/code], or
## [code]Music.play_track(Music.track_for_level(level))[/code] to let the
## level's biome and weather pick the tune.

## Synthesis rate. 22050 Hz is plenty for square/triangle chiptune and half
## the CPU of 44100.
const SAMPLE_RATE := 22050.0
## Seconds of audio buffered per channel. Long enough to survive a slow frame.
const BUFFER_SECONDS := 0.12
## Crossfade length between tracks, in seconds.
const CROSSFADE_SECONDS := 0.5
## Volume a channel fades from/to when it is not the audible one.
const FADE_FLOOR_DB := -40.0
## Where the music volume setting lives, shared with the rest of the save.
const SAVE_PATH := "user://marble_runner.cfg"
const SAVE_SECTION := "audio"
const SAVE_KEY_VOLUME := "music_volume_db"

## Bit flags for one drum step.
const DRUM_KICK := 1
const DRUM_SNARE := 2
const DRUM_HAT := 4

## The six tracks. Every pattern is a run of 16th notes; -1 is a rest and any
## other number is a MIDI note. Drum steps are bit flags (see above).
##
## Each track differs in scale, tempo, timbre and rhythm on purpose:
##  - menu_theme:    calm, slow, triangle lead, no drums.
##  - meadow_theme:  bright and bouncy, square lead, four-on-the-floor hats.
##  - night_theme:   sparse D-minor drone, long notes, no drums.
##  - storm_theme:   driving E-minor 8ths, kick on every beat, snare backbeat.
##  - factory_theme: mechanical 16th-note arpeggio ostinato over a square bass.
##  - finale_theme:  triumphant C-major fanfare with full drums.
##
## A static var rather than a const: packed-array literals are not constant
## expressions in GDScript.
static var TRACKS: Dictionary = {
	&"menu_theme": {
		"tempo": 84.0,
		"spb": 4,
		"lead": PackedInt32Array([
			67, -1, -1, -1, -1, -1, 72, -1, -1, -1, -1, -1, 71, -1, -1, -1,
			69, -1, -1, -1, -1, -1, 67, -1, 64, -1, -1, -1, 62, -1, -1, -1,
		]),
		"bass": PackedInt32Array([
			48, -1, -1, -1, -1, -1, -1, -1, 50, -1, -1, -1, -1, -1, -1, -1,
			45, -1, -1, -1, -1, -1, -1, -1, 43, -1, -1, -1, -1, -1, -1, -1,
		]),
		"arp": PackedInt32Array(),
		"drums": PackedInt32Array(),
		"lead_wave": 1,
		"lead_tau": 1.6,
		"lead_amp": 0.16,
		"bass_wave": 1,
		"bass_tau": 1.2,
		"bass_amp": 0.20,
		"arp_wave": 0,
		"arp_tau": 0.4,
		"arp_amp": 0.0,
	},
	&"meadow_theme": {
		"tempo": 132.0,
		"spb": 4,
		"lead": PackedInt32Array([
			60, -1, 64, -1, 67, -1, 72, -1, 71, -1, 67, -1, 64, -1, 67, -1,
			60, -1, 64, -1, 67, -1, 72, -1, 76, -1, 79, -1, 76, -1, 72, -1,
		]),
		"bass": PackedInt32Array([
			36, -1, 36, -1, 43, -1, 43, -1, 45, -1, 45, -1, 41, -1, 41, -1,
			36, -1, 36, -1, 43, -1, 43, -1, 41, -1, 41, -1, 43, -1, 43, -1,
		]),
		"arp": PackedInt32Array([
			-1, 72, -1, 76, -1, 79, -1, 72, -1, 74, -1, 77, -1, 81, -1, 79,
			-1, 72, -1, 76, -1, 79, -1, 72, -1, 77, -1, 81, -1, 84, -1, 79,
		]),
		"drums": PackedInt32Array([
			5, 4, 6, 4, 5, 4, 6, 4, 5, 4, 6, 4, 5, 4, 6, 4,
			5, 4, 6, 4, 5, 4, 6, 4, 5, 4, 6, 4, 5, 4, 6, 7,
		]),
		"lead_wave": 0,
		"lead_tau": 0.35,
		"lead_amp": 0.15,
		"bass_wave": 0,
		"bass_tau": 0.30,
		"bass_amp": 0.19,
		"arp_wave": 0,
		"arp_tau": 0.18,
		"arp_amp": 0.07,
	},
	&"night_theme": {
		"tempo": 72.0,
		"spb": 4,
		"lead": PackedInt32Array([
			62, -1, -1, -1, -1, -1, -1, -1, -1, -1, 65, -1, -1, -1, -1, -1,
			69, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 67, -1, -1, -1,
		]),
		"bass": PackedInt32Array([
			38, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 41, -1, -1, -1,
			45, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 43, -1, -1, -1,
		]),
		"arp": PackedInt32Array([
			-1, -1, -1, -1, -1, -1, -1, -1, 86, -1, -1, -1, -1, -1, -1, -1,
			-1, -1, -1, -1, -1, -1, -1, -1, 84, -1, -1, -1, 81, -1, -1, -1,
		]),
		"drums": PackedInt32Array(),
		"lead_wave": 1,
		"lead_tau": 2.4,
		"lead_amp": 0.15,
		"bass_wave": 1,
		"bass_tau": 2.0,
		"bass_amp": 0.20,
		"arp_wave": 0,
		"arp_tau": 0.9,
		"arp_amp": 0.06,
	},
	&"storm_theme": {
		"tempo": 150.0,
		"spb": 4,
		"lead": PackedInt32Array([
			71, -1, -1, -1, -1, -1, 72, -1, 71, -1, -1, -1, -1, -1, 67, -1,
			71, -1, -1, -1, -1, -1, 72, -1, 76, -1, -1, -1, -1, -1, 75, -1,
		]),
		"bass": PackedInt32Array([
			40, -1, 40, -1, 40, -1, 40, -1, 40, -1, 40, -1, 40, -1, 40, -1,
			40, -1, 40, -1, 40, -1, 40, -1, 45, -1, 45, -1, 43, -1, 43, -1,
		]),
		"arp": PackedInt32Array(),
		"drums": PackedInt32Array([
			1, 4, 3, 4, 1, 4, 3, 4, 1, 4, 3, 4, 1, 4, 3, 4,
			1, 4, 3, 4, 1, 4, 3, 4, 1, 4, 3, 4, 1, 4, 3, 7,
		]),
		"lead_wave": 0,
		"lead_tau": 0.5,
		"lead_amp": 0.14,
		"bass_wave": 0,
		"bass_tau": 0.22,
		"bass_amp": 0.19,
		"arp_wave": 0,
		"arp_tau": 0.2,
		"arp_amp": 0.0,
	},
	&"factory_theme": {
		"tempo": 120.0,
		"spb": 4,
		"lead": PackedInt32Array([
			-1, -1, -1, -1, -1, -1, 69, -1, -1, -1, -1, -1, -1, -1, 72, -1,
			-1, -1, -1, -1, -1, -1, 69, -1, -1, -1, -1, -1, -1, -1, 74, -1,
		]),
		"bass": PackedInt32Array([
			33, -1, -1, -1, 33, -1, -1, -1, 33, -1, -1, -1, 33, -1, -1, -1,
			33, -1, -1, -1, 33, -1, -1, -1, 33, -1, -1, -1, 36, -1, 36, -1,
		]),
		"arp": PackedInt32Array([
			57, 60, 57, 62, 57, 60, 57, 64, 57, 60, 57, 62, 57, 60, 57, 65,
			57, 60, 57, 62, 57, 60, 57, 64, 57, 60, 57, 62, 57, 60, 57, 67,
		]),
		"drums": PackedInt32Array([
			1, 4, 2, 4, 1, 4, 2, 4, 1, 4, 2, 4, 1, 4, 2, 4,
			1, 4, 2, 4, 1, 4, 2, 4, 1, 4, 2, 4, 1, 4, 2, 6,
		]),
		"lead_wave": 0,
		"lead_tau": 0.3,
		"lead_amp": 0.13,
		"bass_wave": 0,
		"bass_tau": 0.4,
		"bass_amp": 0.18,
		"arp_wave": 0,
		"arp_tau": 0.12,
		"arp_amp": 0.08,
	},
	&"finale_theme": {
		"tempo": 140.0,
		"spb": 4,
		"lead": PackedInt32Array([
			67, -1, 67, -1, 72, -1, -1, 72, 76, -1, -1, -1, 79, -1, -1, -1,
			77, -1, 77, -1, 79, -1, -1, 79, 84, -1, -1, -1, 84, -1, -1, -1,
		]),
		"bass": PackedInt32Array([
			36, -1, -1, -1, 36, -1, -1, -1, 43, -1, -1, -1, 43, -1, -1, -1,
			41, -1, -1, -1, 41, -1, -1, -1, 43, -1, -1, -1, 43, -1, -1, -1,
		]),
		"arp": PackedInt32Array([
			-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1,
			-1, -1, -1, -1, -1, -1, -1, -1, 72, -1, 76, -1, 79, -1, 84, -1,
		]),
		"drums": PackedInt32Array([
			5, 4, 7, 4, 5, 4, 7, 4, 5, 4, 7, 4, 5, 4, 7, 4,
			5, 4, 7, 4, 5, 4, 7, 4, 5, 4, 7, 4, 5, 4, 7, 7,
		]),
		"lead_wave": 0,
		"lead_tau": 0.45,
		"lead_amp": 0.15,
		"bass_wave": 0,
		"bass_tau": 0.5,
		"bass_amp": 0.19,
		"arp_wave": 0,
		"arp_tau": 0.2,
		"arp_amp": 0.07,
	},
}

## Master music volume in dB, persisted with the rest of the save.
var music_volume_db: float = -6.0:
	set(value):
		music_volume_db = clampf(value, FADE_FLOOR_DB, 6.0)
		# The audible channel follows the new volume; the fading one is on
		# its way out and must not be touched.
		if _active != null and _active.active:
			_active.player.volume_db = music_volume_db
		# Skip the write-back while loading at startup: nothing changed.
		if not _loading_volume:
			_save_volume()

## How far the music dips while a sound effect plays, as a linear gain.
const DUCK_GAIN := 0.6
## How fast the duck recovers, per second.
const DUCK_RECOVER := 1.4

## One synthesiser voice pair: a player, its generator, and the sequencer
## state that feeds it. Two of these exist so tracks can crossfade.
class Channel:
	extends RefCounted

	# Mirrors the outer constants: an inner class cannot safely reference the
	# outer script by name, so the few values it needs are repeated here.
	const SR := 22050.0
	const KICK := 1
	const SNARE := 2
	const HAT := 4

	var player: AudioStreamPlayer
	var generator: AudioStreamGenerator
	var playback: AudioStreamGeneratorPlayback
	var buffer: PackedVector2Array

	var active: bool = false
	var track: Dictionary = {}
	var lead_pat := PackedInt32Array()
	var bass_pat := PackedInt32Array()
	var arp_pat := PackedInt32Array()
	var drums_pat := PackedInt32Array()
	var pattern_len: int = 0
	var samples_per_step: float = 1.0

	# Sequencer position.
	var step: int = 0
	var step_pos: float = 0.0

	# Lead voice.
	var lead_wave: int = 0
	var lead_note: int = -1
	var lead_phase: float = 0.0
	var lead_inc: float = 0.0
	var lead_env: float = 0.0
	var lead_env_mul: float = 1.0
	var lead_amp: float = 0.0

	# Bass voice.
	var bass_wave: int = 0
	var bass_note: int = -1
	var bass_phase: float = 0.0
	var bass_inc: float = 0.0
	var bass_env: float = 0.0
	var bass_env_mul: float = 1.0
	var bass_amp: float = 0.0

	# Arpeggio voice.
	var arp_wave: int = 0
	var arp_note: int = -1
	var arp_phase: float = 0.0
	var arp_inc: float = 0.0
	var arp_env: float = 0.0
	var arp_env_mul: float = 1.0
	var arp_amp: float = 0.0

	# Drums. Timers count down in samples; -1 means silent.
	var kick_t: float = -1.0
	var kick_phase: float = 0.0
	var snare_t: float = -1.0
	var hat_t: float = -1.0
	var hat_prev: float = 0.0
	var kick_len: float = 1.0
	var snare_len: float = 1.0
	var hat_len: float = 1.0

	# Cheap deterministic noise for snare and hat.
	var noise: int = 8869347

	func load_track(t: Dictionary) -> void:
		track = t
		lead_pat = t.get("lead", PackedInt32Array())
		bass_pat = t.get("bass", PackedInt32Array())
		arp_pat = t.get("arp", PackedInt32Array())
		drums_pat = t.get("drums", PackedInt32Array())
		pattern_len = lead_pat.size()
		var tempo := float(t.get("tempo", 120.0))
		var spb := int(t.get("spb", 4))
		# One step is one 16th note: a beat is 60/tempo seconds and a beat
		# holds spb steps, so a step is 60/tempo/spb seconds.
		samples_per_step = (60.0 / tempo) / float(spb) * SR
		lead_wave = int(t.get("lead_wave", 0))
		lead_amp = float(t.get("lead_amp", 0.15))
		lead_env_mul = exp(-1.0 / (float(t.get("lead_tau", 0.4)) * SR))
		bass_wave = int(t.get("bass_wave", 0))
		bass_amp = float(t.get("bass_amp", 0.19))
		bass_env_mul = exp(-1.0 / (float(t.get("bass_tau", 0.4)) * SR))
		arp_wave = int(t.get("arp_wave", 0))
		arp_amp = float(t.get("arp_amp", 0.07))
		arp_env_mul = exp(-1.0 / (float(t.get("arp_tau", 0.2)) * SR))
		kick_len = 0.13 * SR
		snare_len = 0.09 * SR
		hat_len = 0.03 * SR
		step = 0
		step_pos = 0.0
		lead_note = -1
		bass_note = -1
		arp_note = -1
		kick_t = -1.0
		snare_t = -1.0
		hat_t = -1.0
		# Trigger step 0 immediately so the track starts on the downbeat.
		_advance()

	## Moves to the next pattern step and re-triggers whatever it holds.
	func _advance() -> void:
		if pattern_len <= 0:
			return
		step = (step + 1) % pattern_len
		var n: int = lead_pat[step]
		if n >= 0:
			lead_note = n
			lead_phase = 0.0
			lead_inc = 440.0 * pow(2.0, (n - 69) / 48.0) / SR
			lead_env = 1.0
		else:
			lead_note = -1
		n = bass_pat[step] if step < bass_pat.size() else -1
		if n >= 0:
			bass_note = n
			bass_phase = 0.0
			bass_inc = 440.0 * pow(2.0, (n - 69) / 48.0) / SR
			bass_env = 1.0
		else:
			bass_note = -1
		n = arp_pat[step] if step < arp_pat.size() else -1
		if n >= 0:
			arp_note = n
			arp_phase = 0.0
			arp_inc = 440.0 * pow(2.0, (n - 69) / 48.0) / SR
			arp_env = 1.0
		else:
			arp_note = -1
		var d: int = drums_pat[step] if step < drums_pat.size() else 0
		if d & KICK:
			kick_t = 0.0
			kick_phase = 0.0
		if d & SNARE:
			snare_t = 0.0
		if d & HAT:
			hat_t = 0.0

	## Renders [param count] mono samples into [member buffer] (first
	## [param count] entries), scaled by [param duck].
	func render(count: int, duck: float) -> void:
		var step_inc := 1.0 / samples_per_step
		for i in count:
			step_pos += 1.0
			if step_pos >= samples_per_step:
				step_pos = 0.0
				_advance()
			var s := 0.0
			if lead_note >= 0 and lead_env > 0.004:
				lead_phase += lead_inc
				if lead_phase >= 1.0:
					lead_phase -= 1.0
				var v: float
				if lead_wave == 1:
					v = 4.0 * absf(lead_phase - 0.5) - 1.0
				elif lead_wave == 2:
					v = 2.0 * lead_phase - 1.0
				else:
					v = 1.0 if lead_phase < 0.5 else -1.0
				s += v * lead_env * lead_amp
				lead_env *= lead_env_mul
			if bass_note >= 0 and bass_env > 0.004:
				bass_phase += bass_inc
				if bass_phase >= 1.0:
					bass_phase -= 1.0
				var bv: float
				if bass_wave == 1:
					bv = 4.0 * absf(bass_phase - 0.5) - 1.0
				else:
					bv = 1.0 if bass_phase < 0.5 else -1.0
				s += bv * bass_env * bass_amp
				bass_env *= bass_env_mul
			if arp_note >= 0 and arp_env > 0.004:
				arp_phase += arp_inc
				if arp_phase >= 1.0:
					arp_phase -= 1.0
				var av: float
				if arp_wave == 1:
					av = 4.0 * absf(arp_phase - 0.5) - 1.0
				else:
					av = 1.0 if arp_phase < 0.5 else -1.0
				s += av * arp_env * arp_amp
				arp_env *= arp_env_mul
			if kick_t >= 0.0:
				kick_t += 1.0
				var ke := 1.0 - kick_t / kick_len
				if ke <= 0.0:
					kick_t = -1.0
				else:
					kick_phase += (42.0 + 110.0 * exp(-kick_t * 0.025)) / SR
					if kick_phase >= 1.0:
						kick_phase -= 1.0
					s += sin(TAU * kick_phase) * ke * 0.5
			if snare_t >= 0.0:
				snare_t += 1.0
				var se := 1.0 - snare_t / snare_len
				if se <= 0.0:
					snare_t = -1.0
				else:
					var n := _lcg()
					s += (n * 0.7 + sin(TAU * 190.0 * snare_t / SR) * 0.3) \
							* se * 0.26
			if hat_t >= 0.0:
				hat_t += 1.0
				var he := 1.0 - hat_t / hat_len
				if he <= 0.0:
					hat_t = -1.0
				else:
					var n := _lcg()
					s += (n - hat_prev) * he * 0.13
					hat_prev = n
			s *= duck
			# Gentle saturation so stacked voices never clip harshly.
			s = s / (1.0 + absf(s) * 0.2)
			buffer[i] = Vector2(s, s)

	## One step of a 31-bit linear congruential generator, mapped to [-1, 1].
	func _lcg() -> float:
		noise = (noise * 1103515245 + 12345) & 0x7FFFFFFF
		return noise * 9.313225746154785e-10 - 1.0


var _channels: Array[Channel] = []
## The channel currently audible (or fading in).
var _active: Channel = null
## The channel fading out, or null.
var _fading: Channel = null
## Name of the track currently loaded, for the "already playing" check.
var _current: StringName = &""
## Linear gain applied to every sample; dips when SFX play, eases back to 1.
var _duck_gain: float = 1.0
## Bumped on every fade start; a fade-out callback whose generation is stale
## must not deactivate a channel that has since become the active one.
var _fade_gen: int = 0
## True while _load_volume() assigns the stored value, so the setter does not
## write the file straight back at startup.
var _loading_volume: bool = false


func _ready() -> void:
	# Like the SFX bank, music stops with the game instead of playing on.
	process_mode = Node.PROCESS_MODE_PAUSABLE
	_load_volume()
	for i in 2:
		var channel := Channel.new()
		channel.player = AudioStreamPlayer.new()
		channel.player.volume_db = FADE_FLOOR_DB
		channel.generator = AudioStreamGenerator.new()
		channel.generator.mix_rate = SAMPLE_RATE
		channel.generator.buffer_length = BUFFER_SECONDS
		channel.player.stream = channel.generator
		add_child(channel.player)
		channel.buffer.resize(int(BUFFER_SECONDS * SAMPLE_RATE))
		_channels.append(channel)
	# Duck under sound effects, so pickups and crashes stay audible.
	Audio.sfx_played.connect(_on_sfx_played)
	# Follow the scene: menu-ish scenes get the menu tune, the game scene
	# picks its own track from game.gd.
	get_tree().scene_changed.connect(_on_scene_changed)
	_on_scene_changed.call_deferred()


func _process(delta: float) -> void:
	if _duck_gain < 1.0:
		_duck_gain = minf(1.0, _duck_gain + delta * DUCK_RECOVER)
	for channel: Channel in _channels:
		if not channel.active or channel.playback == null:
			continue
		# Push whole pre-allocated buffers only: no per-frame allocation.
		while channel.playback.get_frames_available() >= channel.buffer.size():
			channel.render(channel.buffer.size(), _duck_gain)
			channel.playback.push_buffer(channel.buffer)


func exit_tree() -> void:
	# Drop the playback references so the generator objects do not leak at
	# exit, and silence the players on the way out.
	for channel: Channel in _channels:
		channel.playback = null
		if channel.player.playing:
			channel.player.stop()


## Starts [param track_name], crossfading from whatever is playing. Unknown
## names are ignored with a warning. Starting the track that is already
## audible does nothing, so restarting a level does not restart the music.
func play_track(track_name: StringName) -> void:
	if not TRACKS.has(track_name):
		push_warning("Music: unknown track '%s'." % track_name)
		return
	if track_name == _current and _active != null and _active.active:
		return
	_current = track_name
	var target: Channel = null
	for channel: Channel in _channels:
		if channel != _active and channel != _fading:
			target = channel
			break
	if target == null:
		# Both channels busy: steal the one fading out, else the active one.
		target = _fading if _fading != null else _active
		if target != null and target.player.playing:
			target.player.stop()
	# Fade the old channel out.
	if _active != null and _active.active:
		_fading = _active
		_fade_gen += 1
		var gen := _fade_gen
		var tween := create_tween()
		tween.tween_property(_fading.player, ^"volume_db", FADE_FLOOR_DB,
			CROSSFADE_SECONDS)
		tween.tween_callback(_end_fade.bind(_fading, gen))
	_active = target
	target.load_track(TRACKS[track_name])
	target.active = true
	target.player.stream = target.generator
	target.player.play()
	# Godot 4 hands the generator's playback through the player, not the
	# stream (the old AudioStreamGenerator.get_playback() is gone).
	target.playback = target.player.get_stream_playback() as AudioStreamGeneratorPlayback
	target.player.volume_db = FADE_FLOOR_DB
	var fade_in := create_tween()
	fade_in.tween_property(target.player, ^"volume_db", music_volume_db,
		CROSSFADE_SECONDS)


## Stops the music with a short fade.
func stop_music(fade: bool = true) -> void:
	_current = &""
	if _active == null or not _active.active:
		return
	var channel := _active
	_active = null
	if not fade:
		channel.active = false
		channel.player.stop()
		return
	var tween := create_tween()
	_fade_gen += 1
	var gen := _fade_gen
	tween.tween_property(channel.player, ^"volume_db", FADE_FLOOR_DB,
		CROSSFADE_SECONDS)
	tween.tween_callback(_end_fade.bind(channel, gen))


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


func _end_fade(channel: Channel, gen: int = -1) -> void:
	if channel == null:
		return
	# A stale fade-out (superseded by a newer play_track/stop_music) must not
	# kill the channel: it may already be the active one again.
	if gen >= 0 and gen != _fade_gen:
		return
	channel.active = false
	channel.player.stop()
	channel.playback = null
	if _fading == channel:
		_fading = null


func _on_sfx_played(_sound_name: StringName) -> void:
	_duck_gain = DUCK_GAIN


func _on_scene_changed() -> void:
	var scene := get_tree().current_scene
	var path := scene.scene_file_path if scene != null else ""
	if path != "res://game/game.tscn":
		# Menus, level select and the shop all share the calm menu tune.
		play_track(&"menu_theme")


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
