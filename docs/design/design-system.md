# Archisign design system

Status: **Draft for M0 review** · Owner: product design · Last updated: 2026-12-12
Platforms: iOS 17+ / iPadOS 17+ (native SwiftUI), web dashboard (parity via shared tokens).
Builds on: the Fieldwork language in `apps/house-capture/HouseCapture/FieldworkDesign.swift`, the measurement
rules in `docs/architecture/measurement-engine.md`, and the data model in `docs/architecture/spatial-data-model.md`.
Segment templates that switch modes on and off: `docs/product/industry-workflows.md`.

## 1. Principles

1. **Precision you can audit.** Every number shows its unit, its source and its uncertainty, one tap from its
   evidence (photo, scan region, laser reading). We never show more decimal places than the uncertainty supports
   (measurement-engine §1.4).
2. **Calm.** Paper, ink and one accent. Motion and color are spent only on state changes the user must notice:
   snap, stable, tracking lost, failed.
3. **Trustworthy numbers.** We separate *measured*, *derived*, *suggested* and *entered* values visually and in
   words. AI never produces a number; AI-proposed geometry stays visibly "Suggested" until a person accepts it.
4. **Field-ready.** Built for gloves, sunlight, ladders and one hand: big targets, bottom-anchored controls,
   high-contrast chips on camera, haptic confirmation, and no step that needs two hands while capturing.
5. **Honest about the device.** Capability is detected at runtime (`CaptureCapabilities`,
   hardware-compatibility §3). If a device can't do something, we say so plainly and offer what it can do.
6. **Never color-only.** Every state carried by color is also carried by a glyph, a line style or a word.

Competitor complaints we design against (from the M0 competitor notes, not copied designs): measurement drift and
awkward dimension edits with no way to override a constraint; objects that exist in 2D but not 3D; scans lost when
a capture view fails; paywalled dimensions; lock-out after a subscription lapses; steep learning curves with no
in-context help; non-editable plans that can't attach to estimates. Our answers: editable, traceable measurements;
autosave per room (already in the capture engine); read-only access to your own data forever; coaching inline.

## 2. From Fieldwork to tokens

The existing Fieldwork palette is kept in spirit: warm paper, near-black ink, ruled hairlines, monospaced
eyebrows, an orange action color and corner brackets (`FieldworkCorners`). Two values change to pass WCAG AA:

| Fieldwork value | Hex | Problem | Token value |
|---|---|---|---|
| `orange` | #C2471F | 4.49:1 on paper, just under the 4.5:1 AA text minimum | `accent` #B8431C (4.91:1) |
| `secondary` | #63635C | 4.95:1 on the new sunken surface is fine, but we standardize on one secondary ink | `ink.secondary` #5C5C55 (6.08:1) |

Tokens are named semantically (`color.surface.paper`), never by hue, so dark mode, Increase Contrast and the web
dashboard can swap values without code changes. iOS: an asset catalog color set per token (Any/Dark, plus High
Contrast variants). Web: CSS custom properties under `prefers-color-scheme` and `prefers-contrast`.

## 3. Color

All ratios are WCAG 2.x relative-luminance contrast, computed for this document. AA targets: **4.5:1** for text,
**3:1** for large text (≥ 17 pt semibold / 24 pt regular in practice) and for UI boundaries and glyphs.

### 3.1 Surfaces and ink

| Token | Light | Dark | Use |
|---|---|---|---|
| `surface.paper` | #F6F3EB | #161714 | App background (Fieldwork paper) |
| `surface.raised` | #FFFDF8 | #21221E | Cards, sheets, inspectors |
| `surface.sunken` | #ECE8DF | #0F100E | Wells, table stripes, input fields |
| `ink.primary` | #1F211F | #F1EDE4 | Text, plan linework |
| `ink.secondary` | #5C5C55 | #B2AEA4 | Supporting text, eyebrows |
| `ink.tertiary` | #6E6C64 | #99958B | Placeholders, timestamps (paper/raised only) |
| `rule.hairline` | #CFC9BF | #3A3B36 | Decorative 0.5 pt rules (exempt: not a boundary) |
| `rule.strong` | #8E897F | #77736A | Field outlines, toggles, chart axes |
| `accent` | #B8431C | #F27D50 | Primary actions, focus, selected tool |
| `accent.pressed` | #963515 | #D9693F | Pressed state (replaces 0.7 opacity) |
| `on.accent` | #FFFFFF | #1A1410 | Text/glyph on filled accent |

| Pair | Light | Dark |
|---|---|---|
| ink.primary on paper / raised / sunken | 14.62 / 15.94 / 13.26 | 15.40 / 13.70 / 16.33 |
| ink.secondary on paper / raised / sunken | 6.08 / 6.63 / 5.51 | 8.13 / 7.23 / 8.62 |
| ink.tertiary on paper / raised / sunken | 4.74 / 5.17 / **4.30** | 6.02 / 5.35 / 6.38 |
| accent (as text) on paper / raised / sunken | 4.91 / 5.35 / **4.45** | 6.71 / 5.96 / 7.11 |
| on.accent on accent / accent.pressed | 5.44 / 7.46 | 6.80 / 5.25 |
| rule.strong on paper / raised / sunken | 3.14 / 3.42 / **2.85** | 3.81 / 3.39 / 4.04 |

Rules from the bold cells: in light mode, no `ink.tertiary` or `accent` text and no `rule.strong` boundaries on
`surface.sunken`; use `ink.secondary` there. Dark-mode filled buttons use dark `on.accent` text: white on #F27D50
would fail. Disabled controls keep 0.4 opacity (WCAG exempts disabled controls) but must also lose their fill or
show a lock glyph, so "disabled" doesn't rely on faintness alone.

### 3.2 Measurement source classes

One token per `sourceClass` in measurement-engine §2. Color shows the class at a glance; the **glyph and the
word are mandatory** (§5.1). Light values are text-safe on every surface; as fills they carry white text.

| Source class | Token | Light | Dark | Glyph (SF Symbol) | Line style | Word |
|---|---|---|---|---|---|---|
| `sensor_derived` | `source.sensor` | #1C5D9F | #7DB4F0 | `dot.viewfinder` | solid | Measured |
| `geometry_derived` | `source.geometry` | #00695C | #4FC7B2 | `skew` | solid, double tick | Derived |
| `ai_inferred` (unaccepted) | `source.suggested` | #7A3E9D | #C99BE8 | `sparkles` | **dashed 4-3** | Suggested |
| `manual_entry` | `source.manual` | #5C5A52 | #B8B4AA | `pencil` | solid, open ticks | Entered |
| `external_device` | `source.laser` | #7A5900 | #E3B94A | `laser.burst` | solid | Laser |
| `professionally_verified` | `source.verified` | #2B6838 | #7CCB8C | `checkmark.seal` | solid, heavier | Verified |

Contrast, light: on paper 5.82–6.31:1; on sunken 5.27–5.72:1; white text on each as a fill 6.45–6.99:1.
Dark: on paper 8.00–9.69:1; dark paper text on each as a fill 8.00–9.69:1.

**Color-vision check** (Machado 2009 simulation at full severity, CIELAB ΔE between class colors). Normal vision:
every pair ≥ 21 ΔE. Pairs that collapse (ΔE < 10) and what disambiguates them:

| Simulation | Collapsing pairs (light ΔE) | Non-color channel that separates them |
|---|---|---|
| Deuteranopia | sensor ↔ suggested (5.0), geometry ↔ manual (7.5) | Suggested is dashed and always says "Suggested"; glyphs differ |
| Protanopia | geometry ↔ manual (3.6), sensor ↔ suggested (8.5) | Same as above |
| Tritanopia | geometry ↔ verified (4.5), sensor ↔ geometry (9.9) | Verified has a seal glyph and heavier line |

The palette cannot keep six hues apart under every deficiency at text-safe lightness. That is why glyph, word and
line style are part of the component, not optional decoration. Settings → Accessibility → *Differentiate Without
Color* additionally prints the word inside every badge.

### 3.3 Status, uncertainty and coverage

| Token | Light | Dark | Glyph | Contrast |
|---|---|---|---|---|
| `status.caution` (text) | #8A4B00 | #F0B45A | `exclamationmark.triangle` | 6.13 on paper / 9.75 dark |
| `status.caution.fill` + ink | #F6E3B4 | #3D2E12 | — | ink 12.79 / 11.25; caution text on fill 5.37 / 7.12 |
| `status.critical` (text) | #A8231B | #FF8A80 | `xmark.octagon` | 6.48 / 7.88 |
| `status.critical.fill` + ink | #F7DAD6 | #3E1A17 | — | ink 12.31 / 13.17; critical text on fill 5.46 / 6.74 |
| `status.success` | = `source.verified` | | `checkmark.circle` | 6.03 / 9.24 |
| `status.info` | = `source.sensor` | | `info.circle` | 6.08 / 8.28 |

Uncertainty states (badge styles, §5.1): **within target** (outline badge, `ink.secondary`), **estimated,
uncalibrated** (outline + "est."; the default until the validation plan calibrates the depth model),
**exceeds template tolerance** (`status.caution.fill` + triangle), **not estimable** ("± ?" + `questionmark.circle`).

Coverage states replace today's red/green mesh tint (red vs green is the most common color-vision confusion):

| State | AR mesh overlay | Plan/3D review | Glyph in HUD |
|---|---|---|---|
| Photo-covered | No overlay (clean camera image) | Neutral clay or photo texture | `checkmark.circle` |
| Needs photos | 45° hatch, `status.caution` at 35% opacity | Same hatch | `camera.badge.ellipsis` |
| Not observed (no mesh) | Nothing to draw; HUD names the gap ("Ceiling not seen") | Gray hatch + "Not observed" label | `eye.slash` |
| Inferred (RoomPlan guessed) | Dotted outline | Dotted outline + "Inferred" | `questionmark.square.dashed` |

### 3.4 AR overlay colors (on camera feed)

Labels sit on an **ink chip at 84% opacity** (100% with Reduce Transparency or Increase Contrast). Worst case is
a pure-white background behind the chip (effective #434543):

| Text on AR chip | Over white | Over mid-gray | Over black |
|---|---|---|---|
| White value text | 9.67 | 13.25 | 17.14 |
| AR accent #FF9A6E | 4.65 | 6.37 | 8.24 |
| AR source tints: sensor #8EC1F5, geometry #5FD3BE, suggested #D4A8F0, laser #F0C85A, verified #8ED69C, manual #C9C5BB | 4.91–6.04 | 6.73–8.28 | 8.70–10.71 |

AR dimension lines are white 2 pt strokes with a 1 pt `ink.primary` halo on both sides (16.2:1 between the two),
so one of the two always contrasts with the scene.

## 4. Typography, spacing, shape, icons

### 4.1 Type

SF Pro for UI (system font, Dynamic Type). Numbers use **tabular figures** (`.monospacedDigit()`) so live values
don't jitter. SF Mono for eyebrows (existing `FieldworkEyebrow`), coordinates, tables and export previews.

| Role | iOS text style | Weight | Notes |
|---|---|---|---|
| `display.value` | `.largeTitle` | semibold, tabular | Quick Measure result, inspector hero value |
| `title` / `headline` | `.title2` / `.headline` | semibold | Screen and card titles |
| `body` / `callout` | `.body` / `.callout` | regular | Content, coaching |
| `value.inline` | `.body` | medium, tabular | Values in lists and inspectors |
| `value.ar` | `.headline` | semibold, tabular | AR label; capped at `.accessibility1`, then the list panel takes over (§6) |
| `value.plan` | fixed 9–14 pt by zoom | regular, tabular | Plan dimension text; scales with zoom, never < 9 pt printed |
| `eyebrow` | `.caption` SF Mono | regular, tracking 2, uppercase | Section labels |
| `footnote` | `.footnote` | regular | Uncertainty notes, disclaimers (never smaller) |

All text scales with Dynamic Type through AX5. Layouts reflow to stacked at accessibility sizes (inspector rows
become label-over-value). Value formatting: number, non-breaking space, unit (`3.42 m`, `12' 4 3/8"`, `214 ft²`).

### 4.2 Spacing, grid, shape

- 4 pt base: `space.1`=4, `2`=8, `3`=12, `4`=16, `5`=24, `6`=32, `7`=48.
- Margins: iPhone 16 (20 on Pro Max widths); iPad 24, content max readable width for forms.
- Radius: `radius.chip` 8, `radius.control` 12 (Fieldwork buttons and cards), sheets use system defaults.
- Hairline sections (`FieldworkRule`) separate content; avoid nested cards.
- Targets: 44×44 pt minimum everywhere; **60 pt** for capture-time controls (gloves); shutter/add-point **72 pt**.
  Primary capture actions live in the bottom third of the screen, reachable by either thumb.
- Plan grid: 1 m or 1 ft major lines in `rule.hairline`, 0.1 m or 1 in minor at high zoom only.

### 4.3 Icons

SF Symbols only, in monochrome or hierarchical rendering, matching text weight. Custom symbols (e.g. a LiDAR mark,
a "plan" glyph) are drawn from Apple's SF Symbols template so they scale with Dynamic Type. Verify each symbol's
availability for the iOS 17 deployment target in the SF Symbols app before shipping; fall back where needed.

| Concept | Symbol | Concept | Symbol |
|---|---|---|---|
| Smart Scan | `viewfinder` | Floor Plans | `square.split.bottomrightquarter` |
| Quick Measure | `ruler` | Material Takeoff | `list.bullet.rectangle` |
| Object Scan | `cube.transparent` | Site Documentation | `camera` |
| Measure in 3D | `cube` | Estimates | `dollarsign.square` |
| Projects | `folder` | CAD Export | `square.and.arrow.up.on.square` |

## 5. Components

### 5.1 Measurement label

Anatomy, left to right: **source glyph · value · unit · uncertainty badge · (verification mark)**.
Example: `[dot.viewfinder] 3.42 m  ±1 cm est.`

- Value uses `value.*` styles; precision follows measurement-engine §8 (never finer than U95 supports).
- Uncertainty badge: capsule, `radius.chip`, `footnote` size; states from §3.3. Tap opens the detail sheet:
  method, inputs, U95, device, engine version, history, and "Verify with laser / tape".
- Suggested values: dashed capsule border, sparkles glyph, word "Suggested", plus **Accept** / **Edit** / **Dismiss**.
- Warnings from the engine (`planes_not_parallel`) show a caution triangle; the detail sheet explains in plain words.
- Edited, recomputed values show "Updated" for one session and keep the old value in history.
- States: default, selected (accent outline 2 pt), stale/recomputing (progress glyph), hidden-by-filter.

### 5.2 Dimension lines

| | AR (camera) | Plan / elevation (2D) | 3D viewer |
|---|---|---|---|
| Line | 2 pt white + 1 pt ink halo | 0.5 pt `ink.primary` (1 pt print); source color only when "Color by source" is on | 1.5 pt screen-space, depth-tested |
| Ends | 6 pt dots with halo | Architectural 45° ticks (imperial default) or dots/arrows (template) | Dots |
| Extension lines | None | 2 pt gap from object, 3 pt overshoot | None |
| Hidden/occluded part | Dashed at 40% | n/a | Dashed through geometry |
| Suggested | Dashed 4-3 | Dashed 4-3 + "S" marker | Dashed |
| Label | Chip, billboarded, mid-line | Above line, parallel, upright-readable | Chip |

### 5.3 Snapping reticle

Centered ring, 44 pt outer, built from the Fieldwork corner-bracket language. Each state has a distinct shape and
haptic (Core Haptics; respects the system haptics switch):

| State | Shape | Haptic | VoiceOver announcement |
|---|---|---|---|
| Searching | Open ring, 1 pt | none | — |
| On surface | Ring + flat disc oriented to the surface normal | light selection tick | "On wall" / "On floor" |
| On edge | Ring + short line along the edge | medium impact | "On edge" |
| On corner | Four corner brackets closing in (`FieldworkCorners`) | rigid impact | "Corner" |
| Axis lock | Ring + axis line across the screen labeled "Vertical" / "Level" / "Square to wall" | soft double tick | "Locked vertical" |
| Steady | Ring fills accent once raycast spread is below the stability threshold (engine §5.2) | success notification | "Steady" |
| Unsteady | Ring dotted; "Hold steady" below | none | "Hold steady" |
| Out of range | Ring with slash; "Too far, move within 5 m" | warning notification | same text |
| Snapping off | Plain crosshair, "Snap off" pill | none | "Snapping off" |

### 5.4 Scan coverage HUD

Top-anchored, ink chip, never covering the center third. Rows: tracking state, walls found (count), photo detail
(% of observed area, the existing metric, never called "% of room scanned"), gaps ("Ceiling not seen",
"Corner behind sofa"). Bottom bar: Pause · **Finish room** (always enabled; finishing partial work is allowed) ·
Add photo. Thermal/storage degradation appears as an info row ("Lower detail to keep the phone cool").

### 5.5 Processing states

One component (row in lists, banner in detail views) with a glyph, a word and a next step. Never spinner-only.

| State | Glyph | Text pattern | Action |
|---|---|---|---|
| Queued | `clock` | "Waiting to upload · 312 MB" + "Wi-Fi only" if set | Upload now (cellular confirm) |
| Uploading | `arrow.up.circle` + progress | "Uploading 64% · 2 min left" | Pause |
| Processing | `gearshape.2` (static with Reduce Motion) | "Building floor plan · usually 3–8 min" | Notify me |
| Needs review | `eye` + count | "3 suggestions to review" | Review |
| Ready | `checkmark.circle` | "Floor plan ready" | Open |
| Failed | `exclamationmark.triangle` | Plain cause + "Your scan is safe on this device." | **Retry** (primary), Details, Contact support |

Local data is never deleted by a failed upload or processing job; the copy says so every time.

### 5.6 Capability-gated features (non-LiDAR devices)

Show the mode, don't hide it, and explain once without blame:
- Title: "Smart Scan needs a LiDAR scanner". Body: "This iPhone doesn't have one. LiDAR is on iPhone 12 Pro and
  later Pro models and iPad Pro (2020 and later)." Actions: **Draw a plan with corner taps** (Assisted Plan),
  **Take site photos**, **Open a teammate's scan**.
- The mode card shows a "Needs LiDAR" text tag with no lock glyph, so it never reads as a paywall. No upgrade
  nags. Device facts come from `docs/research/hardware-compatibility.md` (verified 2026-12-12); re-check per release.
- Imported scans are fully viewable, measurable in 3D and exportable on any device.

### 5.7 Empty states, offline, errors

- Empty states: one sentence of purpose, one primary action, one example. "No measurements yet. Measure from the
  3D model or the camera." [Measure]. No illustrations of people; a single line drawing in `ink.secondary`.
- Offline banner: slim, `surface.sunken`, `wifi.slash`, "Offline. Capture and measuring work; uploads wait."
  Not dismissible while offline, never modal. Synced-state chips on rows: `icloud.slash` / `checkmark.icloud`.
- Errors say what happened, what is safe, and what to do: "Tracking lost. Point at the last spot you scanned.
  Everything up to now is saved."

## 6. AR overlay guidelines

1. **Legibility:** chips only (no bare text on camera); min `value.ar` size; white value text; halos on lines.
2. **Density caps:** ≤ 12 labels on iPhone, ≤ 20 on iPad visible at once; beyond that, show the nearest/selected
   ones and a "+8 more" pill that opens the measurement list.
3. **Priority when culling:** selected > just created > snapped to elements > auto-measurements > others;
   labels farther than 4 m or behind the camera fade out.
4. **Collision avoidance:** place at mid-line; if overlapping, slide along the line, then offset perpendicular
   with a 1 pt leader; minimum 8 pt gap between chips; labels never overlap the reticle or the bottom bar.
5. **Stability:** values update at ≤ 10 Hz (engine §7), with a stable-value hold so digits don't flicker.
6. **Occlusion:** depth-test lines against the mesh; occluded segments dashed, labels stay visible.
7. **Accessible alternative:** an always-available list panel (bottom sheet) mirrors every AR label as rows.

## 7. Layouts: iPhone vs iPad (and web)

**iPhone:** tab bar (§8) with navigation stacks; capture screens full-screen with bottom controls; inspectors as
resizable sheets (medium/large detents) so the 3D view stays visible.

**iPad:** `NavigationSplitView` — sidebar (Projects, Capture, Activity, Templates) → content list (project sections)
→ detail canvas (3D, plan, photo) with a trailing **inspector** (`.inspector`) for the selected element or
measurement. Keyboard shortcuts for tools (M measure, W wall, D dimension, Space pan). Pointer hover reveals snaps.

**Apple Pencil (plan editing):** Pencil draws, finger pans/zooms (`PKCanvasView`-style split; toggle in settings).
Draw a wall line → snaps to ends and 90°; tap two walls → dimension; Scribble writes into labels; double-tap or
squeeze toggles last tool; hover (supported iPad Pro models) previews the snap target before contact.
Edits are ASG operations (undoable, attributed), never raster markup on top of the plan, except in Markup mode.

**Web dashboard:** same tokens as CSS variables, `font-variant-numeric: tabular-nums`, system font stack
(`-apple-system, system-ui`; `ui-monospace` for SF Mono). Left sidebar = iPad sidebar; property view = 3D/plan
canvas + right inspector. Capture modes are not offered on web; everything else is.

## 8. Information architecture

### 8.1 Mode evaluation

| Mode | Placement | Rationale |
|---|---|---|
| Projects | **Top-level tab** (home) | Every deliverable belongs to a project; it is the daily entry point |
| Smart Scan | **Capture tab** (+ inside project) | Field users start from "I'm on site", not from a menu |
| Quick Measure | **Capture tab** (+ inside project) | Must be one tap away; results can go to Unfiled and be filed later |
| Object Scan | **Capture tab** | A capture action; device-gated |
| Site Documentation | **Capture tab** for taking photos; **project section** for the log | Capture is generic; the log is project-bound |
| Measure in 3D | Contextual (property/space) | Needs a scan; top-level would open on "pick a scan first" |
| Floor Plans | Contextual (property) | Derived from a scan (L4 layer) |
| Material Takeoff | Contextual (project) | Needs plan + template assemblies |
| Estimates | Contextual (project) | Needs takeoff; template-dependent; off for some segments |
| CAD Export | Contextual (Deliverables in project) | An output, chosen per job with template presets |

### 8.2 Navigation structure (iPhone)

Tab bar: **Projects · Capture · Activity** + system **Search** tab. Account, Templates and Settings live behind the
profile button in the Projects navigation bar.

- **Projects** → Project → Overview · Spaces (3D, plans, Measure in 3D) · Measurements · Photos (Site
  Documentation) · Takeoff & Estimate · Deliverables (CAD Export, reports, shares). Sections shown are set by the
  project's workflow template; hidden ones stay reachable from "More".
- **Capture** → mode cards (Smart Scan, Quick Measure, Object Scan, Photos), each with a capability tag; a "File
  into" project picker defaulting to the last project; **Unfiled** list below for captures not yet assigned.
- **Activity** → processing queue (§5.5), review requests, client comments/sign-offs. Badge = items needing the user.

## 9. Accessibility

- **VoiceOver for measurements:** label = value with spelled-out units + source + uncertainty + status, built
  with `MeasurementFormatter` (`.long` unit style) — e.g. "3.42 meters, plus or minus 1 centimeter, estimated,
  measured by LiDAR, not verified"; imperial: "12 feet 4 and 3 eighths inches". Details as
  `accessibilityCustomContent` (method, device, date). A custom rotor "Measurements" walks every dimension in a plan.
- **AR with VoiceOver:** reticle state announcements (§5.3), "Add point" as the default action, and the list panel
  as the primary way to review results.
- **Haptics:** snap kinds, steady lock, point added, tracking lost (warning, existing behavior), finish saved.
  Never the only feedback; all have visual and spoken equivalents.
- **Reduce Motion:** no pulsing reticle, no fly-through camera moves; cross-fades and instant cuts instead.
- **Reduce Transparency / Increase Contrast:** opaque chips, 1.5× line weights, `rule.strong` instead of hairlines.
- **Color-blind safety:** §3.2 simulation; glyph + word + line style on every class; hatches for coverage.
- **Dynamic Type and Bold Text:** honored everywhere, including plan dimension text in on-screen (not print) mode.
- **Sunlight mode** (auto with high ambient light where detectable, or manual): heavier weights, opaque chips.

## 10. Key flows

**First scan**
1. Welcome → choose your work (sets a workflow template; changeable later).
2. Device check runs silently; non-LiDAR devices get §5.6 options instead of Smart Scan.
3. Camera permission primer ("to measure rooms; nothing leaves the phone unless you upload it") → system prompt.
4. Name the project (address optional) → Scan a room → 20-second coaching card (slow walk, walls first, 50+ lux).
5. Scan with coverage HUD → **Finish room** → review in 3D with auto-measurements (each labeled with source and ±).
6. Next room or Finish visit → processing states → plan ready notification → Review suggestions (if any).

**Quick measure**
1. Capture → Quick Measure (or from a project). 2. Aim; reticle snaps; tap Add point (72 pt).
3. Second point → label appears with ±; drag a handle to adjust. 4. Switch kind (height, area, angle) in the
bottom bar. 5. Save → to the current project or Unfiled; optional photo with overlay. 6. Optional: Verify with
laser or type a tape reading (stored as reference, delta shown).

**Post-scan measure (Measure in 3D)**
1. Project → Spaces → room → Measure. 2. Pick two features; snaps to corners/edges/planes from ASG first.
3. Inspector shows value, ±, method, warnings. 4. Rename, pin to plan, or mark Verified with a reference reading.

**Export**
1. Project → Deliverables → New export → presets from the template (e.g. "Plan PDF", "DXF for CAD", "IFC").
2. Preview sheet: what's included, units, layers, what is Suggested/unverified, the uncertainty statement.
3. Generate (processing states) → share sheet or connected integration. Format names are never faked.

**Share with a client**
1. Project → Share → choose items (3D view link, plan PDF, report). 2. Options: view-only, expiry, hide internal
notes and costs (on by default). 3. "Preview as client". 4. Send via share sheet (Archisign sends nothing by itself).
5. Client view shows values with units and simplified source words; sign-off uses the existing signature flow.

## 11. Copywriting rules

1. **Never overclaim accuracy.** No "exact", "precise to the millimeter", "survey-grade", "certified",
   "compliant". Show "±1 cm (estimated)" instead of adjectives. Accuracy figures appear only after the validation
   plan publishes them, with device and conditions.
2. **Label AI.** "Suggested" on anything ML proposed, until accepted. Say what to do: "Check and accept".
3. **Plain contractor language.** "Wall length", not "plane intersection"; "Couldn't see the ceiling", not
   "mesh coverage insufficient". Units as the trade says them (sq ft, LF, squares).
4. **Say what's safe.** Every failure message states whether data is kept.
5. **Estimates are estimates.** "Estimate — check quantities and prices before quoting."
6. **Observations aren't inspections.** Fire-safety and code notes say "observation", never "inspection" or
   "passes".
7. **Standards are named carefully.** "Area calculated using a method based on ANSI Z765" only after the
   standard is licensed, implemented and reviewed by counsel; until then, "Gross area (Archisign method)".
8. **Trademarks referentially.** "Exports DXF for use with AutoCAD", never "AutoCAD file" or logos.
9. **Short, active, second person.** Sentence case. No exclamation marks in errors. Numbers as numerals.
