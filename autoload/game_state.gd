extends Node
## Owns the player's progress: which levels are beaten and how fast, which
## secret diamonds are found, the purse of gems, and the skins.
##
## Nothing else in the project writes to these values directly. Gameplay
## reports a finished level through [method complete_level], and the UI reads.

## Emitted when the purse changes.
signal gems_changed(gems: int)
## Emitted when the persisted star total changes, including while the
## one-time star backfill for old saves is still running.
signal stars_changed(total: int)
## Emitted when a skin is bought.
signal skin_unlocked(id: StringName)
## Emitted when the equipped skin changes.
signal skin_selected(id: StringName)

const SAVE_PATH := "user://marble_runner.cfg"
const SAVE_SECTION := "progress"
# The purse was once counted in coins; the key is kept so old saves carry over.
const SAVE_KEY_GEMS := "coins"
const SAVE_KEY_SECRETS := "secret_diamonds"
const SAVE_KEY_UNLOCKED := "unlocked_skins"
const SAVE_KEY_SKIN := "selected_skin"
const SAVE_KEY_TIMES := "best_times"
const SAVE_KEY_STARS := "stars_per_level"
const SAVE_KEY_UNLOCK_ALL := "all_unlocked"
const SAVE_KEY_PAGE := "level_page"

## Every gem collected is banked when the level is finished, every time.
## Replaying is the steady income.
## On top of that, gems for each star earned for the first time, and for a
## level's secret diamond the first time it is brought home. These are the big
## payouts, and each can only be collected once.
const GEMS_PER_NEW_STAR := 25
const GEMS_PER_SECRET := 50

## When false nothing is written to disk. Test harnesses turn this off so an
## automated run cannot overwrite a real player's times.
var persist: bool = true

## Level played next, as an index into [LevelCatalog].
var current_level: int = 0

## Page of the level select last looked at, so it reopens where it was left.
## Negative until the player has opened it once.
var level_page: int = -1

## Gems banked across all runs. This is what the shop is priced in.
var gems: int = 0:
	set(value):
		var clamped := maxi(0, value)
		if gems == clamped:
			return
		gems = clamped
		gems_changed.emit(gems)

## Skin ids the player owns. Free skins are always considered owned, so this
## only ever holds purchases.
var unlocked_skins: PackedStringArray = PackedStringArray()

## Equipped skin id.
var selected_skin: StringName = &"classic":
	set(value):
		if selected_skin == value:
			return
		selected_skin = value
		skin_selected.emit(selected_skin)

## Best finishing time per level id, in seconds. A level with no entry has not
## been finished.
var _best_times: Dictionary = {}
## Stars banked per level id (0..3), persisted so the main menu can total them
## without compiling any level script. Saves written before this key existed
## are backfilled once by the incremental [_run_star_migration] pass.
var _stars: Dictionary = {}
## Set by the cheat that opens every level. Saved, so it sticks.
var _all_unlocked: bool = false
## Ids of the levels whose secret diamond has been found and carried to the finish.
var _secrets := PackedStringArray()
## True once the one-time star backfill has nothing left to do.
var _star_migration_done := false


func _ready() -> void:
	load_progress()


## Best time for [param level], or a negative number if it is unbeaten.
func best_time(level: LevelDef) -> float:
	return float(_best_times.get(String(level.id), -1.0))


func is_completed(level: LevelDef) -> bool:
	return best_time(level) >= 0.0


## Stars held on [param level], 0..3.
func stars(level: LevelDef) -> int:
	var time := best_time(level)
	return level.stars_for(time) if time >= 0.0 else 0


func total_stars() -> int:
	# Sum the persisted star counts: no level script is compiled, so a
	# fully-cleared save starts as fast as a fresh one. Old saves without
	# stored stars are backfilled by the incremental _run_star_migration pass, which
	# emits stars_changed as it goes.
	var total := 0
	for id in _stars:
		total += int(_stars[id])
	return total


## A level opens once the one before it has been finished. Ids only, so this
## never compiles a generated script (it runs from the level-select grid, but
## the id-based check is free anyway).
func is_unlocked(index: int) -> bool:
	if _all_unlocked:
		return true
	return index <= 0 or float(
		_best_times.get(String(LevelCatalog.id_at(index - 1)), -1.0)) >= 0.0


## Index of the first level not yet finished, or the last level if all are.
func next_unbeaten() -> int:
	# Ids only: id_at() is arithmetic for generated levels and touches the
	# preloaded hand-written defs, so scanning for the first unbeaten level
	# never compiles a generated script (the old at()-based scan froze startup
	# for 1.9 s on a 100-beaten save and 6.8 s on a full clear).
	for index in LevelCatalog.count():
		if float(_best_times.get(String(LevelCatalog.id_at(index)), -1.0)) < 0.0:
			return index
	return LevelCatalog.count() - 1


## True once [param level]'s secret diamond has been brought to the finish.
func has_secret(level: LevelDef) -> bool:
	return _secrets.has(String(level.id))


func total_secrets() -> int:
	# Ids only: a secret count needs no level script at all, so this never
	# triggers a load (see total_stars for the same startup reasoning).
	var total := 0
	for index in LevelCatalog.count():
		if _secrets.has(String(LevelCatalog.id_at(index))):
			total += 1
	return total


## Records a finished level and pays out. [param secret_found] is whether the
## secret diamond was picked up on this run. Returns what happened, for the
## results screen: [code]stars[/code], [code]new_stars[/code],
## [code]new_best[/code], [code]previous_best[/code], [code]gems[/code] and
## [code]new_secret[/code].
func complete_level(level: LevelDef, time: float, gem_count: int,
		secret_found: bool = false) -> Dictionary:
	var previous := best_time(level)
	var stars_before := stars(level)
	var is_best := previous < 0.0 or time < previous
	if is_best:
		_best_times[String(level.id)] = time
	var stars_now := level.stars_for(time)
	# Keep the persisted star table in step with the best time, so total_stars()
	# never needs the level script. A replay that does not beat the best still
	# records the (unchanged) star count for old saves missing the entry.
	if is_best:
		_stars[String(level.id)] = stars_now
	elif not _stars.has(String(level.id)):
		_stars[String(level.id)] = stars_before
	var new_stars := maxi(0, stars_now - stars_before)
	var new_secret := secret_found and not has_secret(level)
	if new_secret:
		_secrets.append(String(level.id))
	var earned := gem_count + new_stars * GEMS_PER_NEW_STAR + (
		GEMS_PER_SECRET if new_secret else 0)
	gems += earned
	save_progress()
	return {
		"stars": stars_now,
		"new_stars": new_stars,
		"new_best": is_best,
		"previous_best": previous,
		"gems": earned,
		"new_secret": new_secret,
	}


## What a finished run that must not count reports to the results screen:
## no stars, no gems, no secret, nothing saved.
func unrecorded_outcome(level: LevelDef) -> Dictionary:
	return {
		"stars": 0,
		"new_stars": 0,
		"new_best": false,
		"previous_best": best_time(level),
		"gems": 0,
		"new_secret": false,
		"cheated": true,
	}


## Opens every level, or with [param open] false goes back to unlocking them
## one at a time.
func unlock_all(open: bool = true) -> void:
	_all_unlocked = open
	save_progress()


## True when the player owns [param skin], or it costs nothing.
func is_skin_unlocked(skin: MarbleSkin) -> bool:
	if skin == null:
		return false
	return skin.is_free() or unlocked_skins.has(String(skin.id))


## Spends gems on a skin. Returns false, changing nothing, when it is already
## owned or unaffordable.
func purchase_skin(skin: MarbleSkin) -> bool:
	if skin == null or is_skin_unlocked(skin) or gems < skin.price:
		return false
	gems -= skin.price
	unlocked_skins.append(String(skin.id))
	skin_unlocked.emit(skin.id)
	save_progress()
	return true


## Equips a skin the player owns. Returns whether it took.
func select_skin(skin: MarbleSkin) -> bool:
	if not is_skin_unlocked(skin):
		return false
	selected_skin = skin.id
	save_progress()
	return true


func load_progress() -> void:
	var config := ConfigFile.new()
	if config.load(SAVE_PATH) != OK:
		return
	gems = int(config.get_value(SAVE_SECTION, SAVE_KEY_GEMS, 0))
	_secrets = PackedStringArray(
		config.get_value(SAVE_SECTION, SAVE_KEY_SECRETS, PackedStringArray()))
	unlocked_skins = PackedStringArray(
		config.get_value(SAVE_SECTION, SAVE_KEY_UNLOCKED, PackedStringArray()))
	selected_skin = StringName(config.get_value(SAVE_SECTION, SAVE_KEY_SKIN, "classic"))
	var times: Variant = config.get_value(SAVE_SECTION, SAVE_KEY_TIMES, {})
	if times is Dictionary:
		_best_times = times
	var stars: Variant = config.get_value(SAVE_SECTION, SAVE_KEY_STARS, {})
	if stars is Dictionary:
		_stars = stars
	_all_unlocked = bool(config.get_value(SAVE_SECTION, SAVE_KEY_UNLOCK_ALL, false))
	level_page = int(config.get_value(SAVE_SECTION, SAVE_KEY_PAGE, -1))
	# Old saves carry best times but no stored stars: backfill them AFTER the
	# first frame, incrementally (see _run_star_migration). call_deferred is
	# NOT enough here: it drains in the first iteration's idle flush BEFORE
	# the first draw, which blocked the first frame for seconds on old saves.
	if _stars_missing():
		_star_migration_done = false
		_run_star_migration()


func save_progress() -> void:
	if not persist:
		return
	var config := ConfigFile.new()
	# Load first so keys this version does not know about survive the write.
	config.load(SAVE_PATH)
	config.set_value(SAVE_SECTION, SAVE_KEY_GEMS, gems)
	config.set_value(SAVE_SECTION, SAVE_KEY_SECRETS, _secrets)
	config.set_value(SAVE_SECTION, SAVE_KEY_UNLOCKED, unlocked_skins)
	config.set_value(SAVE_SECTION, SAVE_KEY_SKIN, String(selected_skin))
	config.set_value(SAVE_SECTION, SAVE_KEY_TIMES, _best_times)
	config.set_value(SAVE_SECTION, SAVE_KEY_STARS, _stars)
	config.set_value(SAVE_SECTION, SAVE_KEY_UNLOCK_ALL, _all_unlocked)
	config.set_value(SAVE_SECTION, SAVE_KEY_PAGE, level_page)
	var error := config.save(SAVE_PATH)
	if error != OK:
		push_warning("Could not save progress to %s (error %d)." % [SAVE_PATH, error])


## True when some beaten level has no stored star count, i.e. the save was
## written before SAVE_KEY_STARS existed (or a backfill was interrupted).
func _stars_missing() -> bool:
	for id in _best_times:
		if float(_best_times[id]) >= 0.0 and not _stars.has(id):
			return true
	return false


## One-time backfill of _stars for old saves. B3-R: this used to be scheduled
## with call_deferred, which drains BEFORE the first draw -- an old-format
## full-clear save blocked the first frame for ~7 s desktop (180 generated
## scripts compiled on the main thread). It is now a coroutine that (1) waits
## for a real frame via `await get_tree().process_frame`, (2) reads each
## beaten generated level's gold/silver times from its SOURCE TEXT (no
## compilation -- see _stars_for_generated for why compiling is unsafe here),
## and (3) fills the stars chapter by chapter, saving and emitting
## [signal stars_changed] after each one so the star pill fills in gradually.
## Work within a chapter is capped at MIGRATION_BATCH_MS per frame, so no
## frame blocks. An interrupted backfill resumes on the next startup.
## [var star_migration_running] is true while this runs.
var star_migration_running: bool = false

## Per-frame work budget (ms) for the star migration: process levels until
## this is spent, then yield, so every migration frame stays small.
const MIGRATION_BATCH_MS := 20

## Literal `gold_time = <num>` / `silver_time = <num>` extractors used by the
## text-parsing migration (every generated def sets both as literals).
var _gold_re := RegEx.create_from_string(r"gold_time\s*=\s*([0-9]*\.?[0-9]+)")
var _silver_re := RegEx.create_from_string(r"silver_time\s*=\s*([0-9]*\.?[0-9]+)")


func _run_star_migration() -> void:
	# Past the first frame: the menu has drawn before any work happens here.
	await get_tree().process_frame
	if not is_inside_tree():
		return
	# Map every catalog index to its id once (arithmetic for generated levels,
	# preloaded defs for hand-written), then collect the beaten-but-unstarred.
	var index_of := {}
	for index in LevelCatalog.count():
		index_of[String(LevelCatalog.id_at(index))] = index
	var pending: Array[int] = []
	for id in _best_times:
		if float(_best_times[id]) >= 0.0 and not _stars.has(id) and index_of.has(id):
			pending.append(index_of[id])
	if pending.is_empty():
		_star_migration_done = true
		return
	pending.sort()
	star_migration_running = true
	# Chapter by chapter, so each save/emit is one resumable step. Within a
	# chapter, process levels until the per-frame time budget is spent, then
	# yield -- keeps every frame small regardless of chapter size.
	var i := 0
	while i < pending.size():
		var chapter := _chapter_key(pending[i])
		var j := i
		while j < pending.size() and _chapter_key(pending[j]) == chapter:
			j += 1
		var batch_start := Time.get_ticks_msec()
		for k in range(i, j):
			var index := pending[k]
			var id := String(LevelCatalog.id_at(index))
			var time := float(_best_times[id])
			if chapter == "hand":
				# Hand-written defs are preloaded: at() is free, no compile.
				_stars[id] = LevelCatalog.at(index).stars_for(time)
			else:
				_stars[id] = _stars_for_generated(index, time)
			if Time.get_ticks_msec() - batch_start >= MIGRATION_BATCH_MS:
				await get_tree().process_frame
				if not is_inside_tree():
					star_migration_running = false
					return
				batch_start = Time.get_ticks_msec()
		save_progress()
		stars_changed.emit(total_stars())
		i = j
		await get_tree().process_frame
		if not is_inside_tree():
			star_migration_running = false
			return
	star_migration_running = false
	_star_migration_done = true


## res:// path of the generated level script at [param index].
func _generated_path(index: int) -> String:
	var g := index - LevelCatalog.SCRIPTS.size()
	var prefix := LevelCatalog.GENERATED_PREFIXES[g / LevelCatalog.GENERATED_PER_CHAPTER]
	return "res://levels/defs/%s_%02d.gd" % [
		prefix, g % LevelCatalog.GENERATED_PER_CHAPTER + 1]


## Stars for the generated level at [param index] given clear [param time].
## B3-R: the migration must NOT compile generated scripts. Compiling on the
## main thread blocks the frame (45-129 ms each); compiling on a worker thread
## (ResourceLoader.load_threaded_*) races with synchronous LevelCatalog.at()
## loads elsewhere (level select, difficulty probe) and crashes with an access
## violation. Instead read the def's SOURCE TEXT and pull the literal
## gold_time/silver_time (every generated def sets both as literals), then
## replicate LevelDef.stars_for() -- no compilation, no race, ~1 ms/level.
## Falls back to a single synchronous compile only if the source is unreadable
## or the times are not literals (e.g. a binary-token export), where load() is
## a fast deserialize anyway.
func _stars_for_generated(index: int, time: float) -> int:
	var path := _generated_path(index)
	var times := _parse_stars_times(path)
	if times.is_empty():
		var def: LevelDef = (load(path) as GDScript).new()
		return def.stars_for(time)
	return _stars_from_times(time, float(times[0]), float(times[1]))


## Reads the generated def source at [param path]; returns [gold, silver] when
## both are literal numeric assignments, else an empty Array (caller compiles).
func _parse_stars_times(path: String) -> Array:
	if not FileAccess.file_exists(path):
		return []
	var f := FileAccess.open(path, FileAccess.READ)
	if f == null:
		return []
	var src := f.get_as_text()
	f = null
	var gm := _gold_re.search(src)
	var sm := _silver_re.search(src)
	if gm == null or sm == null:
		return []
	return [gm.get_string(1).to_float(), sm.get_string(1).to_float()]


## Replicates LevelDef.stars_for() EXACTLY (same thresholds, same min of 1 --
## there is no zero-time special case there), so a text-parsed result is
## identical to the compiled one for every clear time.
func _stars_from_times(time: float, gold: float, silver: float) -> int:
	if time <= gold:
		return 3
	if time <= silver:
		return 2
	return 1


## Chapter key of a catalog index: "hand" for the preloaded defs, otherwise the
## generated prefix. Batches the star migration so each pass loads one chapter.
func _chapter_key(index: int) -> String:
	if index < LevelCatalog.SCRIPTS.size():
		return "hand"
	var g := index - LevelCatalog.SCRIPTS.size()
	return LevelCatalog.GENERATED_PREFIXES[g / LevelCatalog.GENERATED_PER_CHAPTER]
