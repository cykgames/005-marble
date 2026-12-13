class_name LevelCatalog
extends RefCounted
## The ordered list of levels. Order here is the order they unlock in.

const SCRIPTS: Array[GDScript] = [
	preload("res://levels/defs/first_roll.gd"),
	preload("res://levels/defs/mind_the_gap.gd"),
	preload("res://levels/defs/gem_garden.gd"),
	preload("res://levels/defs/high_hopes.gd"),
	preload("res://levels/defs/fast_lane.gd"),
	preload("res://levels/defs/moving_day.gd"),
	preload("res://levels/defs/pinball.gd"),
	preload("res://levels/defs/thin_ice.gd"),
	preload("res://levels/defs/updraft.gd"),
	preload("res://levels/defs/crumble_run.gd"),
	preload("res://levels/defs/gauntlet.gd"),
	preload("res://levels/defs/summit.gd"),
	preload("res://levels/defs/guard_duty.gd"),
	preload("res://levels/defs/lock_and_key.gd"),
	preload("res://levels/defs/shortcut.gd"),
	preload("res://levels/defs/deep_end.gd"),
	preload("res://levels/defs/springboard.gd"),
	preload("res://levels/defs/moonwalk.gd"),
	preload("res://levels/defs/hunted.gd"),
	preload("res://levels/defs/pad_rally.gd"),
	preload("res://levels/defs/sunken_vault.gd"),
	preload("res://levels/defs/clockwork.gd"),
	preload("res://levels/defs/lunar_garden.gd"),
	preload("res://levels/defs/far_side.gd"),
	preload("res://levels/defs/belt_line.gd"),
	preload("res://levels/defs/lights_out.gd"),
	preload("res://levels/defs/red_light.gd"),
	preload("res://levels/defs/push_button.gd"),
	preload("res://levels/defs/tar_pit.gd"),
	preload("res://levels/defs/cannonball.gd"),
	preload("res://levels/defs/sentry_row.gd"),
	preload("res://levels/defs/booby_traps.gd"),
	preload("res://levels/defs/night_watch.gd"),
	preload("res://levels/defs/assembly_line.gd"),
	preload("res://levels/defs/switchyard.gd"),
	preload("res://levels/defs/graveyard_shift.gd"),
	preload("res://levels/defs/crosswind.gd"),
	preload("res://levels/defs/headwind.gd"),
	preload("res://levels/defs/heavy_metal.gd"),
	preload("res://levels/defs/gale_force.gd"),
	preload("res://levels/defs/mire.gd"),
	preload("res://levels/defs/blackout.gd"),
	preload("res://levels/defs/barrage.gd"),
	preload("res://levels/defs/lead_boots.gd"),
	preload("res://levels/defs/stormglass.gd"),
	preload("res://levels/defs/flooded_works.gd"),
	preload("res://levels/defs/eye_of_storm.gd"),
	preload("res://levels/defs/storm_peak.gd"),
	preload("res://levels/defs/long_way_round.gd"),
	preload("res://levels/defs/switchback.gd"),
	preload("res://levels/defs/parasol.gd"),
	preload("res://levels/defs/clockwork_yard.gd"),
	preload("res://levels/defs/thin_line.gd"),
	preload("res://levels/defs/night_flight.gd"),
	preload("res://levels/defs/rogues_gallery.gd"),
	preload("res://levels/defs/heavy_going.gd"),
	preload("res://levels/defs/windward.gd"),
	preload("res://levels/defs/moonshot.gd"),
	preload("res://levels/defs/medley.gd"),
	preload("res://levels/defs/grand_tour.gd"),
]

## Generated chapters (tools/gen_levels.py): five chapters of 48 levels each,
## files named <prefix>_<nn>.gd. Order here is the unlock order.
const GENERATED_PREFIXES: Array[String] = ["gw", "vd", "ef", "tr", "av"]
const GENERATED_PER_CHAPTER := 48

## Levels shown per page of the level select, and what each page is called.
const PAGE_SIZE := 12
const PAGE_TITLES: Array[String] = [
	"SKY COURSES", "FAR SIDE", "NIGHT SHIFT", "STORM PEAK", "GRAND TOUR",
	"GLASSWORKS I", "GLASSWORKS II", "GLASSWORKS III", "GLASSWORKS IV",
	"VERDANT DEEP I", "VERDANT DEEP II", "VERDANT DEEP III",
	"VERDANT DEEP IV",
	"EMBER FOUNDRY I", "EMBER FOUNDRY II", "EMBER FOUNDRY III",
	"EMBER FOUNDRY IV",
	"TIDAL REEF I", "TIDAL REEF II", "TIDAL REEF III", "TIDAL REEF IV",
	"AURORA VEIL I", "AURORA VEIL II", "AURORA VEIL III", "AURORA VEIL IV"]

## Lazy loading (P-B1). The 60 hand-written defs stay as preload() constants,
## so they cost nothing extra. The 240 generated defs are load()ed one chapter
## at a time, the first time a level from that chapter is asked for, and each
## instantiated LevelDef is cached. count() is pure arithmetic, so the main
## menu can show progress and the "Continue" button without compiling a single
## generated script (the old eager _all_scripts() froze startup for 6-8.5 s).
static var _hand: Array[LevelDef] = []
static var _chapter_scripts: Dictionary = {}  # prefix -> Array[GDScript]
static var _level_cache: Dictionary = {}      # index -> LevelDef


## Total number of levels, without touching the filesystem: hand-written plus
## every generated chapter. This is the arithmetic the startup path needs.
static func count() -> int:
	return SCRIPTS.size() + GENERATED_PREFIXES.size() * GENERATED_PER_CHAPTER


## The generated chapter (prefix) a global index falls in.
static func _chapter_of(index: int) -> String:
	var g := index - SCRIPTS.size()
	return GENERATED_PREFIXES[g / GENERATED_PER_CHAPTER]


## Load (once) and cache the 48 scripts of one generated chapter.
static func _chapter(prefix: String) -> Array[GDScript]:
	if not _chapter_scripts.has(prefix):
		var scripts: Array[GDScript] = []
		for i in range(1, GENERATED_PER_CHAPTER + 1):
			scripts.append(load("res://levels/defs/%s_%02d.gd" % [prefix, i]))
		_chapter_scripts[prefix] = scripts
	return _chapter_scripts[prefix]


## The stable id of a level WITHOUT touching the filesystem. Hand-written ids
## are NOT always the filename (16 hard variants are "<name>_2"), so read the
## def's own id -- LevelDef is RefCounted, so the temporary is freed at once.
## Generated ids are computed from the file-naming convention, so progress
## questions (stars, secrets) are answered before any generated script loads.
static func id_at(index: int) -> StringName:
	index = clampi(index, 0, count() - 1)
	if index < SCRIPTS.size():
		return StringName(SCRIPTS[index].new().id)
	var g := index - SCRIPTS.size()
	return StringName("%s_%02d" % [GENERATED_PREFIXES[g / GENERATED_PER_CHAPTER],
			g % GENERATED_PER_CHAPTER + 1])


## The level at [param index], loading only its own chapter on first use.
static func at(index: int) -> LevelDef:
	index = clampi(index, 0, count() - 1)
	if index < SCRIPTS.size():
		if _hand.is_empty():
			for script in SCRIPTS:
				_hand.append(script.new() as LevelDef)
		return _hand[index]
	if _level_cache.has(index):
		return _level_cache[index]
	var prefix := _chapter_of(index)
	var scripts := _chapter(prefix)
	var local := index - SCRIPTS.size() \
			- GENERATED_PREFIXES.find(prefix) * GENERATED_PER_CHAPTER
	var def := scripts[local].new() as LevelDef
	_level_cache[index] = def
	return def


## Every level, in unlock order. Loads all chapters (the tools and any
## whole-catalog sweep want this); the startup path must use count()/at()/
## id_at() instead so it never compiles the generated chapters eagerly.
static func all() -> Array[LevelDef]:
	var out: Array[LevelDef] = []
	for index in count():
		out.append(at(index))
	return out


static func page_count() -> int:
	return ceili(float(count()) / PAGE_SIZE)


## The page a level sits on.
static func page_of(index: int) -> int:
	return clampi(index / PAGE_SIZE, 0, page_count() - 1)


static func page_title(page: int) -> String:
	return PAGE_TITLES[page] if page < PAGE_TITLES.size() else "PAGE %d" % (page + 1)
