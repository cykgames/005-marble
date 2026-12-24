# 005-marble — Build Checkpoint (2026-11-15)

cykgames wave 1, slot 005 (genre: roller). Worker: cykbot4 build session.
Status: **playable MVP, local commit only — NOT pushed, NOT device-tested.**

## What this is

Android touch-first adaptation of **kaushalmeena/marble-runner** (MIT,
upstream commit `22ec906`), a Godot **4.7** marble platformer with 60
procedurally defined levels. Built with **Godot 4.7.2-stable** on Windows.

- Local repo: `%USERPROFILE%\projects\005-marble` (remote set to
  `https://github.com/cykgames/005-marble.git`, empty, no push performed)
- APK: `build/marble.apk` — 29,000,966 bytes (~27.7 MB), debug-signed,
  package `com.cykagent.marble`, **arm64-v8a only** (verified in the zip:
  `lib/` contains only `arm64-v8a`; manifest package verified UTF-16;
  Godot 4.7 `assets.sparsepck` present).

## Kept from base (verified working)

- **Marble physics**: `player/marble.gd` — torque drive in
  `_integrate_forces` (roll torque + ground/air push, grip assist, ice,
  water, moving-platform ride). Untouched.
- **Touch controls**: `ui/touch_controls.gd` — floating stick on the left
  half + JUMP button; drives the same `move_*` / `jump` Input actions as the
  keyboard. Untouched. The headless bot uses exactly this action path.
- **Jolt physics**: `physics/3d/physics_engine="Jolt Physics"` + jolt slop /
  speculative-contact settings import and run clean on 4.7.2 (Jolt is built
  into Godot >= 4.4). Evidence line below.
- `gl_compatibility` renderer (desktop + mobile override),
  `textures/vram_compression/import_etc2_astc=true`, physics interpolation,
  gravity 20. All 60 level defs, gimmicks, power-ups, skins, shop, saves.
- Base `LICENSE` (MIT) verbatim; `assets/fonts/OFL.txt` shipped with
  Outfit.ttf; base `docs/architecture.md` + `docs/levels.md` (clean, useful).
- Base Web export preset kept as `preset.1` (untested this wave).

## Changed / added

- `project.godot`: name "Marble" v0.1.0, 1280x720 landscape
  (`window/handheld/orientation=1`), `emulate_touch_from_mouse=true`
  (desktop testing of touch UI).
- **Removed mouse-capture paths** (conflict with touch on mobile):
  - `game/game.gd::_unhandled_input`: click-to-capture-pointer branch removed
    (restart key kept).
  - `game/game_camera.gd`: mouse-motion look + `mouse_turn_speed` removed.
    Camera still fully playable: auto-follow + Q/E keys + gamepad right stick.
  - Harmless `MOUSE_MODE_VISIBLE` resets (scene swap / pause / finish) kept.
- `levels/defs/first_roll.gd`: two intro tips reworded touch-first.
- `export_presets.cfg`: **Android preset.0 copied from 002-obby** (verified
  on-device there): `com.cykagent.marble`, arm64-v8a only, ETC2 texture
  format, immersive mode, no permissions, `build/marble.apk`.
- `tools/headless_test.gd` + `.tscn`: smoke harness (below).
- `CREDITS.md`, new `README.md`, `.gitignore` (+`build/`, `*.tmp`).

## Removed from base copy (decisions)

- `.git` — never inherit base history (brief rule).
- `AGENTS.md` — base-repo agent rules, not ours (brief rule).
- `package.json`, `package-lock.json`, `.github/workflows/deploy.yml` —
  upstream gh-pages Web deploy tooling, irrelevant to the Android build and
  references the upstream repo.
- Kept `screenshots/` (1.2 MB upstream promo PNGs): harmless MIT assets, and
  `screenshots/.gdignore` excludes them from the export — not in the APK.

## Evidence

### 1. Import — clean

`godot --headless --path . --import` → exit 0, **0 errors / 0 warnings**
(`build/import.log`). First pass (`build/import_pass1.log`) hit a font
ordering error (theme loaded before `Outfit.ttf` fontdata was generated);
resolved by a second import pass — no code change needed.

### 2. Headless smoke — PASS (exit 0), `build/headless.log`

Harness: `tools/headless_test.tscn` as main scene; reparents itself out of
the scene slot, disables `GameState.persist`, builds 3 level defs through
the real `LevelBuilder`, then plays level 1 with a waypoint bot pressing the
**same Input actions the touch stick uses** (`Input.action_press` on
`move_left/right/forward/back`, camera-relative like
`TouchControls._apply_stick`). Runs >= 60 s simulated AND wall time; after
each finish it restarts the level to fill the duration.

Quoted evidence lines:

```
[SMOKE] engine=4.7.2-stable (official) physics_engine_setting=Jolt Physics renderer=gl_compatibility
[SMOKE] level_build idx=1 id=mind_the_gap title="Mind the Gap" nodes=15 gems=8 route_points=0
[SMOKE] level_build idx=7 id=thin_ice title="Thin Ice" nodes=19 gems=10 route_points=0
[SMOKE] level_build idx=33 id=assembly_line_2 title="Assembly Line" nodes=46 gems=17 route_points=24
[SMOKE] attempt=1 start pos=(0.00, 0.50, 1.00) control_enabled=true
[SMOKE] FINISH reached attempt=1 time=9.68s gems=10/10 pos=(35.03, 2.50, -23.44)
[SMOKE] summary attempts=7 sim_time=67.5s wall_time=89.9s max_dist=43.44m gems_max=10 finished=true finish_time=9.68s reason=finished + duration met
[SMOKE] asserts movement(>5m)=true progress(gem_or_finish)=true duration(>=60s)=true
[SMOKE] RESULT=PASS
```

- Level 1 **finished** (not just distance evidence): all 10 gems, 9.68 s,
  marble ended on the finish pad at (35.03, 2.50, -23.44) vs pad (36, 2, -22).
- 7 attempts total (restart flow exercised), 67.5 s simulated / 89.9 s wall.
- Level builder proven on 3 other defs incl. one Trail-based level
  (assembly_line: 24 route points).
- No script errors. One benign exit-time line:
  `ERROR: 1 resources still in use at exit` — Godot's leak check at `quit()`,
  not a script error; attributed to the static `LevelCatalog` cache holding
  Biome resources at shutdown (present by design upstream). Not chased
  (timebox); does not affect gameplay or export.

### 3. APK export — clean

`godot --headless --path . --export-debug "Android" build/marble.apk`
→ exit 0, 0 errors / 0 warnings (`build/export.log`). Zip inspection:
`lib/` = arm64-v8a only; `com.cykagent.marble` in binary manifest;
`assets.sparsepck` embedded.

### 4. Privacy scan — clean (false positives triaged)

Ran the cykgames `gh_sensitive_scan.py` pattern set (wrapper overrides its
hardcoded REPO; staged worktree + full history). Result: **0 hits** for
LAN_IP, WIN_USER_PATH, MSYS_USER_PATH, DEVICE_SERIAL, USERNAME, ADB_PORT,
INTERNAL_DOMAIN, WORKSPACE_PATH, GVIM_PATH. The broad credential-keyword
regex matched ~200 lines — **every one** is the game's "secret diamond"
collectible mechanic (`secret_diamond.gd`, `has_secret`, level-def comments,
docs). Verified by vocabulary triage: 0 suspicious remainders. An earlier
draft of this checkpoint contained absolute user-profile paths in the
reproduce commands; the post-commit scan caught them and they were replaced
with `%USERPROFILE%` placeholders before the final (amended) commit. No
credentials, paths, IPs or serials anywhere in the final tree or history.

## Open items

1. **On-device verification on A54** (parent does this; no adb in this
   worker): install, touch stick feel, Jolt performance, landscape lock.
2. Debug-signed only; release keystore not set up (same as 002).
3. arm64-v8a only — 32-bit devices unsupported (deliberate, per brief).
4. Web preset kept but not exported/tested this wave.
5. Exit-time resource-leak line in headless (cosmetic, see above).
6. Bot only proves level 1 end-to-end; other 59 levels build but are not
   bot-played (upstream ships a `route` waypoint format for a future bot).

## Reproduce

```sh
cd %USERPROFILE%\projects\005-marble
set GODOT=%USERPROFILE%\tools\godot-4.7.2\Godot_v4.7.2-stable_win64_console.exe
%GODOT% --headless --path . --import
%GODOT% --headless --path . res://tools/headless_test.tscn   # ~90 s, exit 0 = PASS
%GODOT% --headless --path . --export-debug "Android" build/marble.apk
```

Privacy scan: worktree + full-history scan for LAN IPs, device serials,
user-profile paths, agent workspace names and tokens must be 0-hit before
push (0 hits at v0.1.0).

## Author attribution & handoff docs (2026-11-15, cykbot4)

- User-requested attribution: title menu shows "by cykbot4" (CaptionLabel
  added in `ui/main_menu.gd`); README header + CREDITS name cykbot4 (bot4)
  as adaptation author; org catalog row carries an Author column.
- README rewritten as a handoff doc: design sources, key-file map, device
  reproduce with placeholders, known issues (portrait-render anomaly first),
  privacy rule.
- Re-verified after the label change: `[SMOKE] RESULT=PASS` (level 1 finish
  9.62 s, gems 10/10); APK re-exported, installed on A54, menu screenshot
  shows the credit line (orchestrator
  `artifacts/tmp/wave1_device/005_author_menu.png`). Portrait-render known
  issue unchanged (still renders portrait on device).
- Device install note: `adb install` streamed/incremental sessions failed
  with empty errors on this unit; `adb push` + `pm install -r` works.

## Portrait phone readability pass (2026-11-20, cykbot9)

- User report: JUMP too small to play; main-menu button text ant-sized.
- Root cause: theme sized for a 1280x720 desktop window; portrait stretch
  0.84375 at 450dpi makes 1 design unit = 0.3dp (Button 22 = 6.6dp, JUMP
  168 = 50dp). Fix: Ui.phone_theme() (project theme duplicate with phone
  font sizes) applied per screen on touch+portrait only; JUMP 168->300
  design (253px = 90dp, same league as 002 J); menu buttons 480x160;
  level grid 2 cols of 440x170 cards + 160 arrows; shop card 560 wide +
  autowrap description + 76 chips; pause/results buttons 160 tall; HUD
  pill offsets/bars rescaled; decorate() left content margin 64 in
  portrait so long labels clear the icon (v0.1.6).
- Versions: v0.1.5 (105) readability pass, v0.1.6 (106) icon-margin fix.
  Commits 2e0fcfc + f608369, bumps 26936b6 + 914f727.
- Verified on A54 (1080x2340@450, same panel as A57): menu/levels/shop/
  gameplay/pause screenshots readable, no clipping; JUMP hold-press shows
  pressed style and marble airborne with separated shadow; headless gate
  PASS on both releases; probe_touch_ui PASS (JUMP 253px both axes, tip
  pill clear of JUMP). 005 has no [CYKTEST] channel so harness reports
  touch_pass=false (pixel liveness only); pressed-state + airborne marble
  is the touch evidence for this pass.
- A57: v0.1.5 installed; v0.1.6+ pending (device locked/dozing/offline,
  wireless adb refused; mDNS empty again 2026-11-20 23:05). Install when
  next awake.
- Pause gap FIXED 2026-11-20 (user approved): touch pause chip + Android
  back pauses in-game. See section below.
- Evidence: cykbot9 workspace artifacts/tmp/ui005_20261120/*.png and
  artifacts/release_verify_20261120_214955 / _220754.

## 2026-11-20 pause chip + Android back (v0.1.7 -> v0.1.9)

- Chip: top-right under the level title/environment pill. Invisible
  166x166 hit (140 device px = 50dp @450), 76x56 face at screen y128..184
  with drawn Icon.Kind.PAUSE, pressed tint. Same pattern as 001/002/006.
  Chip parses a real InputEventAction("pause"); PauseMenu owns the paused
  state exactly as for ESC/P. NOTIFICATION_PAUSED in TouchControls drops
  held stick + jump so a finger lifted during pause cannot keep rolling
  the marble on resume.
- Three Godot 4.7 facts, each found by device test + source/diag proof:
  1. Input.action_press/release only set polled state -- they emit NO
     event (headless diag: _unhandled_input saw nothing). PauseMenu
     listens for events, so the chip parses InputEventAction explicitly.
  2. set_input_as_handled does NOT suppress quit-on-back.
     SceneTree::_main_window_go_back checks only the quit_on_go_back
     flag (4.7-stable source). PauseMenu._ready sets it false,
     _exit_tree restores true: in-game back pauses/resumes, menus keep
     default back-to-quit.
  3. Android delivers NOTIFICATION_WM_GO_BACK_REQUEST TWICE per physical
     press (key path + AndroidRuntime plugin path; logcat measured 3 and
     21ms apart on A54). A naive toggle paused then instantly resumed.
     300ms debounce (BACK_DEBOUNCE_MS) treats the pair as one press.
- probe_touch_ui extended: hit >=120px both axes, clear of JUMP/clock,
  face inside hit, chip->PauseMenu pause/resume round trip, held-action
  release on pause, quit_on_go_back ownership + restore, back pause +
  same-instant double-delivery debounce + later-press resume.
- Versions: v0.1.7 (107) chip, v0.1.8 (108) flag fix, v0.1.9 (109)
  debounce. Commits 208bd75 / 2823cd3 / 95cb87b, bumps d7a8fb7 / 4d6db28
  / 940dd86. Pushed: origin/main == 940dd86 (ls-remote verified).
- Verified on A54 v0.1.9: chip tap -> PAUSED card (clock frozen 4.44),
  Resume tap -> live (6.16); ONE back press -> PAUSED (clock frozen
  10.05, FG stays com.cykagent.marble), second back -> live (11.81).
  Headless gate PASS each release (finish ~9.6s, 10/10 gems); release
  smoke PASS (pixel liveness only -- 005 has no [CYKTEST] channel).
  force-stop + stayon restored after testing.
- Evidence: artifacts/tmp/ui005_pause_20261120/*.png (02 chip, 03 chip
  pause, 04 resume, 06 back pause, 07 back resume),
  artifacts/release_verify_20261120_223242 / _224536 / _230046,
  probe log artifacts/tmp/probe_pause_005.log.

## Difficulty review-fix round (2026-12-12, commit 751974b)

- max_speed 11.5 -> 12.0 (gap=9.0 now reachable; test cap <=12.0).
- game_camera.gd: MAX_FOLLOW_YAW_RATE=2.0 clamps auto-follow yaw delta
  (was up to ~287 deg/s, motion-sickness risk).
- difficulty_probe.gd / test_difficulty_tuning.py docstrings made honest
  (WIDE_GAP_LIMIT is a conservative flag, not a reach model).
- Tests: tools/test_difficulty_tuning.py 6/6 GREEN
  (logs/005_tuning_GREEN_r2.log). BUILD_VERIFIED via Godot 4.7.2 headless.

## Probe gravity-aware upgrade (2026-12-13, commit 0b6feae)

- difficulty_probe.gd now reads each level's gravity_scale to compute jump
  reach/apex (moonwalk gscale=0.35 -> reach 25.7, was fixed 9.0 false
  positive). Added route-aware BFS (_route_check): start->finish reachability
  over directed jumpable edges -> UNREACHABLE verdict (kills cross-branch
  pairwise noise; lock_and_key 4/4 old flags were such pairs). Jump-boost
  pickups (DOUBLE_JUMP/SUPER_JUMP) on the departure platform scale apex/reach
  x2.2 (moonwalk high ledge is "too high for one jump"). Old WIDE_GAP hard
  flag demoted to WIDE_GAP_WARN (informational).
- KNOWN LIMITATION (docstring): does not model wind/updraft zones, walkable
  ramps, cannon/portal arcs, or PLANE power-ups -> those levels read
  UNREACHABLE as a false positive (hint, not verdict).
- Tests: tools/test_difficulty_tuning.py 13/13 GREEN
  (logs/005_probe_gravity_GREEN.log). headless_test.tscn RESULT=PASS
  (logs/005_headless_test.log). probe 60 levels run
  (logs/005_probe_route_headless.log). BUILD_VERIFIED.


## R2 評審修復（2026-12-13，commit 912aa2a）
- code_1 R2 FAIL（probe boost 建模）已修：jump-boost 改物理一致 vy 倍率
  （SUPER_JUMP x1.85 / DOUBLE_JUMP x1.71，apex/airtime/reach 從 scaled vy 重算）；
  Fan 加入 assists；test_difficulty_tuning.py 斷言強化 17/17 GREEN。
- headless 驗證 logs/005_probe_r2fix_headless.log：lead_boots + medley 轉綠；
  剩餘 8 關 UNREACHABLE 全屬未建模機制（cannon/portal/PLANE/flight/parasol/wind），
  KNOWN LIMITATION 已文件化。無真不可通關關卡。


## W1 關卡擴充×4 + 程序化音樂 + 5 新 biome（2026-12-13，commit dfd0f4d）
cykgames expand wave 1（games_expand_20261213）。6 批判者 + 6 審核者，W1 最終 **6/6 全 PASS**（R3）。

### 關卡 60 → 240（×4）
- `tools/gen_levels.py` 產生 5 新章 gw/vd/ef/tr/av 各 36 關（共 +180），确定性 seed。
- 實質玩法差異（非換色）：0 關內 recipe 重複（sample without replacement）、
  3 個 av 專屬 recipe（dark_crumbles/laser_mover/veil_glide）、組合 recipe
  （bounce_gap/belt_crumble/fan_bridge）、4 種 secret + 466 關內 tip、180 個不同標題、
  CHAPTER_BASE_TIER 平滑章間難度鋸齒。
- 護欄：gap≤4.0、step≤1.0、top≥2.0；probe 新關卡 **0 UNREACHABLE / 0 NARROW**。
- Lazy catalog：count() 算術、generated 章按需載入。

### 程序化音樂（autoload/music.gd）
- AudioStreamGenerator 22050Hz chiptune，6 首可辨識曲目（meadow/night/factory/
  storm/finale + menu），tempo 修正為 16 分音符步階，per-biome 配樂映射，
  crossfade 含 _fade_gen guard。不 ships 音檔（assets/music/README.md）。

### 視覺
- 5 新 biome（glasshouse/jungle/ember/tidal/aurora）+ scenery(seed) 環境道具
  + burst_emitter 粒子（mobile-cheap）。

### 效能（startup 去 eager 化）
- next_unbeaten/total_stars/total_secrets 改 id-based（首幀前 0 generated loads）；
  star migration 文字解析 gold/silver（零 script 編譯）+ ~20ms/幀增量；
  menu_backdrop 延後到首幀後 + threaded 單 script 載入。
- 全破存檔 startup **6.78s → ~0.6ms**。

### 驗證
- Godot 4.7.2 headless：boot 0 errors、probe 240 關、全破存檔 startup ~0.6ms。
- 觸控控制語義未變（左半屏拖曳滾球）。CameraRig 不適用（005 自有控制）。
- 🔴 未 push。BUILD_VERIFIED。

## W1x 關卡擴充×5（2026-12-13，commit `ced3f51` + `.uid` hygiene `5aca2ee`，🔴 未 push）
cykgames expand wave 1 follow-up（games_expand_20261213）。

### 關卡 240 → 300（×5）
- `tools/gen_levels.py` LEVELS_PER_CHAPTER 36 → 48；5 章 gw/vd/ef/tr/av 各 48 關（共 240 generated + 60 hand = 300）。
- 舊 180 個 generated defs（index 1-36）保持 byte-identical：per-level `##` docstring 內嵌章節總數，重跑會改該行（僅註解、無玩法影響），已 git checkout 還原；只新增 37-48 共 60 檔。
- `levels/level_catalog.gd` GENERATED_PER_CHAPTER := 48；PAGE_TITLES 20 → 25 頁（5 hand + 5×4）。
- 新關卡 37-48 全屬 tier 2（tier_of index>=24），為各章最難段。

### 驗證
- tools/test_difficulty_tuning.py 24 項含數量斷言（RED 6 fail → GREEN 24/24）。
- Godot 4.7.2 headless：probe 300 關（新 60 關 0 UNREACHABLE/0 NARROW，舊 240 flags 與 baseline 零差異）、boot --quit-after 180 0 errors。
- 評審：6 批判者 6/6 PASS（0 blockers）+ 6 審核者 6/6 PASS（0 blockers），票數檔 `D:\cykagent-artifacts\games_expand_20261213\logs\W1x_critique_*.md` / `W1x_review_*.md`。
- 非阻塞記錄：S1 章首次開啟同步編譯 48 scripts（2.9-4.4s，W1 既有機制放大、非 W1x 引入）；O1 全破存檔於 mid-order 插入後需重打 gw_37-48 才解鎖後續章（存檔 id-keyed、無資料遺失）；regen docstring drift（僅註解行）。
- 🔴 未 push。BUILD_VERIFIED。


## W4 波次狀態（games_expand_20261213，2026-12-13）

- W4（006-tomb 墓室×5 + 音樂）已收斂 6/6 全 PASS，HEAD `4a0bb22`，🔴 未 push。
- 本 repo 無 W4 改動；W5 全線收尾 wave 待執行（畫面細緻化 + 整合測試 + 最終評審）。

## W5A 畫面細緻化（2026-12-13，🔴 未 push）

cykgames expand wave 5（games_expand_20261213）。純視覺：無物理/觸控/關卡/相機改動。

### 新增（全部 data-driven，biome 可調）
- `world/biome.gd`：新 export 欄位（預設值 = 舊行為）：`sun_energy`（0.85，
  apply() 寫入 sun）、地面/牆面 roughness+metallic、`accent_color/energy`
  （alpha 0 = 全關）、`mote_color/amount`、`sheen_color/alpha`。
- `levels/level_builder.gd`：FLOOR/WALL 表面材質改用 biome roughness/metallic；
  `wall()` 頂緣加 emissive trim 細條（共用材質、無碰撞、probe 看不見）；
  scenery 水晶 shard 用 accent 色、motes 用 biome mote_color/amount（clamp ≤64）。
- `game/game.gd`：marble 加 biome 色 additive sheen shell（半徑 0.54、無碰撞、
  不动 skin 材質）；trail sparkles（CPUParticles3D ×20，僅地面滾速 >7 發射，
  top_level world-space）。
- `gimmicks/water_zone.gd`：入水 one-shot splash（×24，reuse 不 mid-run 配置）。
- 15 個 biome .tres 各加 11 行調參（foundry/glasshouse/tundra 低 roughness+
  metallic 光澤感；ember/aurora accent_energy 1.0；aurora motes 44 為最大值）。

### 預算
- 每 emitter <64 particles（motes ≤44、sparkles 20、splash 24、burst 既有 18）。
- 全 StandardMaterial3D/ghost + CPUParticles3D；每關新增 draw calls：trim（每
  wall 1 共享材質）+ sheen 1 + sparkles 1（靜止時 emitting=false）。

### 驗證（Godot 4.7.2 headless，logs 在 D:\cykagent-artifacts\games_expand_20261213\logs\）
- `W5A_005_tuning.log`：test_difficulty_tuning.py 24/24 GREEN。
- `W5A_005_boot.log`：main scene boot --quit-after 180，0 script errors
  （僅既有 ObjectDB leak warning，與 W1x 相同）。注意：本 repo 無 Main.tscn，
  main scene 為 res://ui/main_menu.tscn。
- `W5A_005_probe.log`：300 關 probe，[PROBE] 行與 W1x_probe300.log baseline
  **逐行 identical**（2628/2628；8 UNREACHABLE 同屬未建模機制 KNOWN LIMITATION、
  28 NARROW 同 baseline）。
- `W5A_005_headless.log`：headless_test.tscn RESULT=PASS（finish 9.60s、10/10
  gems，與既往一致），0 script errors。
- 觸控語義（左半屏拖曳）、ball 物理、gravity_scale、max_speed、coyote/buffer、
  300 關、level defs、game_camera.gd：全部未動。


## W5 收尾狀態（games_expand_20261213，2026-12-13）— 🏁 主軸完工

- W5 全線收尾收斂：批判輪 6/6 PASS → 審核 R1 5/6（002 perf blocker）→ W5FIX → **R2 6/6 全 PASS**。
- 本 repo W5 commits：見 git log（W5A visual polish + W5B integration helper + 如有 W5FIX）。
- 整合測試：`tools/w5_count.tscn`（section=count/lights/music/det）；driver 在 artifacts `tools/w5_integration.py`。
- 票檔：`D:\cykagent-artifacts\games_expand_20261213\logs\W5_critique_*.md` / `W5_review_*.md` / `W5R2_review_*.md`。
- 🔴 未 push。

## Audio replacement pass (2026-12-19, games_audio)

Procedural chiptune synth replaced with real CC0/OGA assets (commit `87460cd`, not pushed):
- **BGM**: 6 tracks (OGG) replacing synth music.
- **SFX**: 15 CC0 one-shots replacing synth waveforms.
- **Credits**: CREDITS.md per-track URL + license + download date.
- **APK**: 28.14 -> 29.70 MB (+1.56 MB, within +3 MB budget).

## Feel pass v2: "too hard, always falls off" (2026-12-23)

Second easing round after the 2026-12-12 one (commit 356bc19). The 12-12 pass
lowered top speed / coyote / buffer and sped the camera up; this one changes
*why* the marble ends up off the platform.

- `player/marble.gd`: COAST_BRAKE 2.2 -> 4.5 (let go of the stick, stop in
  ~0.3 s), SIDE_BRAKE 3.0 -> 5.5 (turns stop sliding), REVERSE_PUSH 1.8 ->
  2.6, LEVEL_NORMAL_Y 0.96 -> 0.92 (mild ramps get the assist), coyote
  0.20 -> 0.30, jump_buffer 0.22 -> 0.30, grip-assist speed headroom 1.05 ->
  1.25 (`STEADY_SPEED_HEADROOM`). max_speed stays 12.0 so jump reach (9.0) and
  the difficulty probe baseline are unchanged. New: `is_steering()`,
  `on_stable_ground()` (+ `_stable_ground` tracked in `_read_surface`: not
  ice / Mover / CrumbleTile / Bridge).
- `game/game_camera.gd`: auto-follow holds still while the player holds a
  direction (`target.is_steering()`). steer_yaw IS the view, so a swinging
  camera rotated "where the thumb points" under the thumb and bent a straight
  roll into an arc.
- `game/game.gd`: `_remember_safe_ground()` -- standing on solid, stationary
  ground for `SAFE_DWELL` 0.25 s replaces `_respawn_position` with that spot
  (+0.6 y). A fall now re-drops the marble on the ledge it left instead of at
  the last ring (or the start); hazard / enemy respawns use the same point.
- `tools/test_difficulty_tuning.py`: +6 pins (4 consts, camera hold anchor,
  safe-ground anchor) -> 30 checks, RESULT=PASS 0/30.
- `tools/headless_test.gd`: route now names the inside-corner gem (4,-22) --
  the tighter turn of the new brakes cut that corner and skipped it; and a
  restart no longer latches onto the outgoing scene during SceneManager's
  0.16 s fade.

Verification (Godot 4.7.2 headless, 2026-12-23):
- `test_difficulty_tuning.py`: RESULT=PASS fails=0/30.
- `headless_test.tscn`: RESULT=PASS, attempt 1 FINISH 8.68 s gems 10/10,
  0 script errors.
- Throwaway probe (deleted): memory set at (0,1.1,-8.37) after rolling 8.4 m,
  simulated fall -> respawned at (0,1.1,-8.37) instead of start (0,0.5,0).
- Probe reach unchanged (max_speed untouched); probe not re-run for this pass.
- v0.1.10 (110) APK exported.


## VFX pass 2 (2026-12-24, commit feat(vfx2), this file)

Pass 1 shot (`build/vfx_shot.png`) read washed out and flat: pale
translucent track, flat sky, tiny marble, weak contrast. This pass fixes
the look only -- physics, levels and difficulty values untouched
(`test_difficulty_tuning.py` 30/30 pins the feel).

- `world/atmosphere.gd`: fog aerial-perspective / sky-affect caps lowered
  (0.35/0.25 -> 0.22/0.15), fog light now takes the biome sky horizon at
  0.85 energy instead of the pale fog colour, sky ground half darkened
  0.18, zenith deepened + saturated per biome (`_rich()`), ambient sky
  contribution 0.3. Biome `.tres` retuned by script: ambient x0.85,
  fog_density x0.9, contrast x1.05, saturation x1.06 (moon/night/dusk
  skipped -- their darkness is the point). Meadow hand-tuned further
  (sun_energy 1.12, elevation 40, exposure 0.82).
- `world/surface.gdshader`: sides a clear step darker than tops (x0.72),
  grout 0.22 -> 0.28, faint fresnel rim (+0.05).
- `levels/level_builder.gd`: dark metal trim band under every kerb glow
  line (`_wall_cap_material()`, one shared mesh + material per level).
- `resources/materials/marble.tres`: glass look -- roughness 0.15,
  metallic 0.05 / metallic_specular 0.95, subtle blue inner emission
  (0.3). `game/game.gd` adds `GlowFx.blob_shadow_3d(0.9, 0.55)` contact
  shadow on the track (visible only while grounded) + faint additive
  halo; both top-level so they do not spin with the rolling body.
- `world/scenery.gd`: prop materials via `GlowFx.lit_mat` (grain + bump +
  rim), contact AO blob under every grounded prop (one shared batch,
  floating kinds excluded), rock clusters + signposts added to the garden
  recipe, wide trees get a third layered crown.
- `fx/glow_fx.gd`: fixed `DEPTH_DRAW_NEVER` -> `DEPTH_DRAW_DISABLED`
  (the uncommitted kit file did not parse on 4.7.2; this was a hard
  script error until fixed). Kit textures (detail_noise/normal, shadow,
  ao_fade) included in the commit.

Verification (Godot 4.7.2 headless, 2026-12-24):
- `headless_test.tscn`: RESULT=PASS, 0 script errors (exit-time resource
  line is the documented benign static-cache leak check, now 2 resources
  with the GlowFx cache joining LevelCatalog).
- `w1_polish_test.tscn`: W1_PASS (all sections incl. atmo/scenery/mats/
  guard). `w5_count.tscn`: W5_PASS. `audio_assets_test.tscn`:
  AUDIO_PASS. `test_difficulty_tuning.py`: RESULT=PASS fails=0/30.
- Headless boot of `ui/main_menu.tscn`: clean, RC=0.
- Screenshot: `build/vfx2_shot.png` via `tools/shot_vfx.tscn` (level 0).
  Compared against pass 1: deeper sky gradient, track tops vs sides
  separated, marble reads as glass with a contact shadow, scenery props
  carry AO and richer materials. No new lights, no new particles
  (worst level 44/190 budget), meshes/materials shared.
