---
name: bangla-geopolitics-map-explainer
description: Use when given a voiceover and SRT to build a video in this style.
---

# Bangla Geopolitics Country-Face Map Explainer — Production Skill

## 1. Style Summary & 5 Recognisable Traits

This production system creates high-retention **9:16 vertical geopolitics, border, river, and history map explainers** in Bangla. The entire video lives inside one continuous, high-contrast, color-tinted satellite-relief map world—there are no talking heads, no B-roll cutaways, and no UI cards. Countries themselves become expressive characters through floating 2D cartoon face rigs anchored directly onto the terrain, while real photo-cutout props and punchy kinetic Bangla headlines explain complex treaties, border standoffs, and historical ironies with dry comedic wit.

### The 5 Signature Traits
1. **Color-Tinted Satellite-Relief Map with Crisp Glowing White Borders**: Real topographic/satellite relief (rivers, delta channels, alluvial plains, Himalayan snow ridges, bathymetric ocean contours) tinted by country (`#2D8040` / `#019930` emerald green, `#C2730F` / `#EF7801` warm ochre-orange, `#917E03` olive, `#004B99` cobalt sea) with a razor-sharp `4–5px` pure white `#FFFFFF` border line carrying a soft white outer glow.
2. **Disembodied Anthropomorphic "Country Faces" Directly on the Land**: Paired large vertical-oval white eyes (`#FAFAFA`) with thick `#111111` black outlines, glossy pupils with single specular catchlights, floating thick bar eyebrows, **country-color-matched half-eyelids**, and minimal expressive mouths—anchored directly on top of the terrain with zero circular frame or body.
3. **Mixed-Media Photo-Cutout Props & Archival Medallions**: High-detail photographic cutouts (excavators, border patrol units, sandbag bunkers, livestock, warships, measuring tape, human hand holding a fountain pen, wooden ballot boxes) plus circular gold-rimmed archival B&W portraits (`#F2C94C` ring) popping onto the map with soft drop shadows.
4. **Selective Kinetic Emphasis Typography + Comic Speech Bubbles (Zero Continuous Subtitles)**: Never shows bottom-bar SRT captions. Uses only **1–4 word punchy Bangla key-phrases** in extra-bold rounded display type (white `#FDFEFB` or golden-yellow `#FCFC47` / `#FFE033`) revealing via left-to-right Gaussian-blur wipe or scale-pop, paired with pure white black-outlined comic speech bubbles for comedic country dialogue.
5. **Witty Investigative Rhythm & Musical Contrast**: Smooth, witty Bangla narration (`135–155 WPM`) with comedic pause beats before punchlines, riding over quirky pizzicato/investigative strings (`110–120 BPM`) that pivot to tense low cello drones during conflict/crisis beats, punctuated by crisp pop, whoosh, radar ping, stamp thud, and cartoon blink SFX.

---

## 2. Required Inputs

Before building any video in this style, collect all 5 inputs:
1. **Voiceover Audio (`.mp3` or `.wav`)**: Clean mono/stereo Bangla narration (48 kHz preferred, normalized around `-14.5 LUFS` final mix).
2. **Timed Subtitle File (`.srt`)**: Exact word/phrase timing used strictly to synchronize scene beats, camera moves, prop pops, and selective 1–4 word emphasis callouts (never rendered as continuous bottom subtitles).
3. **This Skill File (`SKILL.md`)**: Authoritative technical spec for tokens, templates, presets, and QA rules.
4. **Reference Frames (`10–15` PNG/JPG screenshots)**: Ground-truth visual benchmark for color vibrancy, eye geometry, text scale, and map contrast.
5. **Generated & Prepared Assets**: Country-face part sprites (or modular SVG face rig matching reference), transparent PNG props/cutouts from `asset-pack.md`, optional cameo mini-characters, archival circular portraits, and high-res satellite/GeoJSON map tiles.

---

## 3. Output Specification, HyperFrames Engine & Audio Mix Levels

### HyperFrames Composition Contract (Mandatory)
- **Engine**: Build with **HyperFrames** (`index.html` root composition + one scene per sub-composition under `compositions/scene-*.html` + `assets/` for images, fonts, and audio). Read `/hyperframes`, `/hyperframes-core`, `/hyperframes-animation`, and `/hyperframes-audio` before building.
- **Deterministic Paused Timeline**: Every scene builds one paused GSAP timeline registered via `window.__timelines["<data-composition-id>"] = tl`. Zero `Date.now()`, unseeded `Math.random()`, `repeat: -1`, network fetches, or CSS `transform` on GSAP-animated elements.
- **Editable Markup**: Every timed element uses `class="clip"`, `data-start`, `data-duration` (seconds), and a stable `id`. Copy/colors/swappable media use `data-var-text`, `data-var-src`, `var(--id)`.
- **Local Fonts**: Bundle Bangla `.woff2`/`.ttf` fonts (`Baloo Da 2`, `Hind Siliguri`) inside `assets/fonts/` with `@font-face` (never rely on CDN `<link>`).
- **Audio Elements**: Every `<audio>` has a unique `id`, uses `<hf-audio-group>` / HyperFrames audio ducking for BGM under VO, and never calls `.play()` or `.pause()`.
- **Verification Loop**: Run `npx hyperframes check --json` and `npx hyperframes snapshot --review` before rendering; render via `npx hyperframes render`.

### Video Output Spec
| Parameter | Specification |
|---|---|
| Resolution | `1080 × 1920` (9:16 Vertical) |
| Frame Rate | `30 fps` (exact smooth interpolation; stepped poses only on intentional expression swaps) |
| Codec / Container | H.264 (`.mp4`), `yuv420p`, High Profile, CRF `18` (or `10–14 Mbps`) |
| Typical Duration | `105s – 135s` (`1:45 – 2:15`; up to `180s` max for YouTube Shorts) |
| Color Space | Rec.709 sRGB |

### Audio Mix Spec (Measured Master Standard)
| Track / Target | Measured Level | Notes |
|---|---|---|
| Final Master Integrated Loudness | `-14.5 LUFS` (`±0.3 LU`) | Observed across all 5 flagship videos (`-14.5` to `-14.7 LUFS`) |
| Loudness Range (LRA) | `3.0 – 5.0 LU` | Tight, consistent mobile-friendly punch |
| True Peak Ceiling | `-1.2 dBFS` (`-1.5` to `-1.1 dBFS`) | Brickwall limiter at `-1.2 dBTP` |
| Primary Voiceover (VO) | `-14.5 LUFS` (`0 dB` reference) | Clear, warm mid-presence; high-pass at `85 Hz`, light compression `3:1` |
| Acted Character Dialogue VO | `-14.0 LUFS` (`+0.5 dB` vs narrator) | Slight playful EQ/pitch character for speech-bubble gags |
| Background Music (BGM) under VO | `-28 to -24 dB` below VO (`-38` to `-34 LUFS` bed) | Ducks smoothly (`250ms` release) whenever VO speaks; swells `+4 to +6 dB` during `0.6–1.2s` dramatic/comedic pauses |
| Punctuation SFX (Pop, Whoosh, Stamp, Ping) | `-10 to -6 dB` below VO peaks | Short, dry transients; never masks Bangla consonants |
| Full Audio Silences | `0.25s – 0.55s` music drop-out before major punchlines | Used 2–6 times per video to spotlight comedic reveals |

---

## 4. Design Tokens (TypeScript Theme Object)

```ts
export const theme = {
  canvas: {
    width: 1080,
    height: 1920,
    fps: 30,
  },
  colors: {
    // Map Terrain Tints (Applied over Satellite Relief with multiply/color blend)
    landPrimarySat: '#2D8040',      // Focus country (e.g., Bangladesh) satellite emerald
    landPrimarySolid: '#019930',    // Solid highlight fill for focus country
    landPrimaryBright: '#2EE66B',   // Highlighted district / enclave / eyelid green
    landSecondarySat: '#C2730F',    // Neighbor A (e.g., India) satellite warm ochre
    landSecondaryDark: '#866829',   // Zoomed terrain ochre midtone
    landSecondarySolid: '#EF7801',  // Solid highlight fill for Neighbor A
    landSecondaryEyelid: '#F78C1C', // Eyelid tint for Neighbor A
    landTertiarySat: '#917E03',     // Neighbor B (e.g., Myanmar) satellite olive
    landTertiaryEyelid: '#B8A820',  // Eyelid tint for Neighbor B
    landCrisisBg: '#453B2E',        // Desaturated dark sepia-grey for conflict flashbacks
    landCrisisRival: '#4D2C22',     // Dark crimson-brown rival tint in crisis scenes

    // Ocean & Water
    seaDeep: '#004B99',             // Deep cobalt Bay of Bengal / ocean
    seaCoastal: '#0079A2',          // Shallow turquoise coastal shelf
    seaNight: '#06274F',            // Nighttime surveillance / radar ocean

    // Data & Zone Overlays
    zoneDisputedPink: '#DA63C7',    // Disputed maritime/territory claim polygon
    zoneVictoryMint: '#0AB88E',     // Won territory / EEZ highlight gradient
    zoneBufferYellow: '#F7D72C',    // 150-yard no-build buffer zone (at 0.45 opacity)

    // Borders & Routes
    borderWhite: '#FFFFFF',         // Crisp international boundary
    borderGlow: 'rgba(255, 255, 255, 0.65)',
    borderAlertRed: '#EE392C',      // Conflict/tension flashing border line
    routeDashedGold: '#FFB800',     // Dashed maritime/border claim stroke
    routeCasingBlack: '#1A1400',    // Dark outer casing behind dashed lines

    // Typography & Speech Bubbles
    textWhite: '#FDFEFB',           // Primary emphasis headline white
    textYellow: '#FCFC47',          // High-impact punchline / year / stat yellow
    textGoldGrad: '#FFE033',        // Giant display year numeral gold
    textAlertRed: '#FF4B3E',        // Warning / danger accent word
    textShadow: 'rgba(0, 0, 0, 0.72)',
    bubbleFill: '#FDFDFC',          // Comic speech bubble background
    bubbleStroke: '#111111',        // Speech bubble crisp black border
    bubbleText: '#111111',          // Speech bubble inner Bangla text

    // Country Face Rig
    eyeWhite: '#FAFAFA',
    eyeOutline: '#111111',
    eyePupil: '#111111',
    eyeCatchlight: '#FFFFFF',
    mouthInterior: '#7A1818',
    mouthTongue: '#C83232',

    // Archival Medallions & Accents
    medallionGoldRing: '#F2C94C',
    stampRed: '#CC2929',
    radarGreen: '#2BFF6E',
  },
  typography: {
    displayFont: "'Baloo Da 2', 'Anek Bangla', 'Noto Sans Bengali', sans-serif",
    labelFont: "'Hind Siliguri', 'Noto Sans Bengali', sans-serif",
    weights: {
      headline: 800,
      bubble: 700,
      mapLabel: 700,
    },
    sizesPx: {
      giantStat: 164,      // 8.5% of 1920px (e.g., ২০০৯, ২০০১, ১৬২)
      emphasisMain: 96,    // 5.0% of 1920px (e.g., যুদ্ধ লাগছে নাকি?, গরু!)
      emphasisSub: 68,     // 3.5% of 1920px (e.g., ৫টা বিএসএফ ক্যাম্প)
      bubbleText: 46,      // 2.4% of 1920px (speech bubble text)
      mapPlaceLabel: 36,   // 1.9% of 1920px (district/city tags like রৌমারী, সেন্ট মার্টিন)
    },
    headlineShadow: '0 8px 20px rgba(0,0,0,0.75), 0 2px 4px rgba(0,0,0,0.9)',
    headlineStrokePx: 3,
  },
  radii: {
    speechBubble: 36,
    calendarCard: 14,
    signboard: 18,
  },
  shadows: {
    propDrop: 'drop-shadow(0px 10px 16px rgba(0, 0, 0, 0.48))',
    faceDrop: 'drop-shadow(0px 4px 8px rgba(0, 0, 0, 0.32))',
    medallionDrop: 'drop-shadow(0px 14px 28px rgba(0, 0, 0, 0.55))',
    bubbleDrop: 'drop-shadow(0px 8px 18px rgba(0, 0, 0, 0.38))',
  },
} as const;
```

---

## 5. Layout, Safe Zones & Layer Order (% Coordinates)

All coordinates are percentages of the `1080 × 1920` canvas (`0%` = top/left edge, `100%` = bottom/right edge).

### YouTube Shorts / Reels Safe Zones
- **Top Safe Margin**: `0% – 13%` (keep clear of status bar / Shorts top chrome; Himalayas or upper map bleed lives here).
- **Bottom Safe Margin**: `80% – 100%` (keep clear of YouTube Shorts title/channel UI; lower map/ocean fills this region—never place headlines below `y = 78%`).
- **Right Edge Action Zone**: `x = 85% – 100%, y = 45% – 82%` (keep key text and speech bubbles left of `x = 84%` to avoid Like/Comment/Share buttons).
- **Primary Visual Stage**: `x = 6% – 94%, y = 14% – 78%`.
- **Headline Focal Band**: `y = 66% – 77%`, horizontally centered (`x = 50%`), max width `84%` of frame width.
- **Country Face Placement Band**:
  - Two-country zoomed border confrontation: Left country face at `x = 18%–28%, y = 20%–30%`; Right country face at `x = 72%–82%, y = 20%–30%` (assembly width `~22%` of frame).
  - Three-country regional overview: Center country face `x = 48%, y = 24%` (`width ~15%`); West neighbor `x = 19%, y = 31%`; East neighbor `x = 84%, y = 38%`.
- **Prop Action Zone**: `x = 10% – 90%, y = 34% – 64%` (directly beneath the faces and above the headline band).

### Strict Z-Index Layer Stack (Bottom to Top)
1. **Layer 0 — Base Satellite-Relief Map**: High-resolution terrain/bathymetry raster (`100%` full-bleed canvas, overscaled `1.3x–3.0x` for camera pan/zoom).
2. **Layer 1 — Country Color Tint Polygons**: Exact GeoJSON/Natural Earth country fills using CSS `mix-blend-mode: color` or `multiply` + opacity `0.62–0.78` (or `0.95` flat solid mode for simplified explainer beats).
3. **Layer 2 — Territory / Maritime / Buffer Overlays**: Semi-transparent polygons (pink claim `#DA63C7`, mint EEZ `#0AB88E`, yellow 150-yard buffer `#F7D72C` at `45%` opacity, concentric enclave circles, dark crisis vignette overlay).
4. **Layer 3 — Geographic Borders & Animated Routes**: Crisp `4–5px` `#FFFFFF` international borders with soft glow; animated dashed maritime lines (`stroke-dashoffset`); glowing `#EE392C` alert borders; radar sweep overlays.
5. **Layer 4 — Map Micro-Labels & Location Pins**: Small district/city names (`রৌমারী`, `সেন্ট মার্টিন`, `কুড়িগ্রাম`, `সিলেট শহর`) with subtle pin rings or number markers (`১, ২, ৩, ৪, ৫`).
6. **Layer 5 — Ground Props & Photo Cutouts**: Excavators, trenches, sandbag bunkers, soldiers, villagers, cows, warships, oil rigs, measuring tape, chessboard, ballot boxes—each grounded with `propDrop` shadow.
7. **Layer 6 — Anthropomorphic Country Faces**: Eyes, country-tinted eyelids, eyebrows, and mouths anchored to each country's centroid (moves rigidly with map camera).
8. **Layer 7 — Foreground Overlay Objects**: Circular archival portraits (`medallionGoldRing`), tear-off desk calendar cards, highway signboards, red rubber stamps, real hand drawing with fountain pen.
9. **Layer 8 — Speech Bubbles & Kinetic Emphasis Headlines**: White black-outlined comic speech bubbles positioned above speaking faces/props, and selective 1–4 word kinetic Bangla headlines in the `y = 66%–77%` focal band.

---

## 6. Scene Templates (12 Complete Templates)

### Template 1: `HookBorderFaceOff` (Opening Hook — 0:00 to 0:06)
- **When to use**: Opening 3–6 seconds of a border standoff, territorial dispute, or breaking geopolitical mystery.
- **Layout**: Zoomed two-country vertical border splitting the frame near `x = 45%–55%` (left emerald green, right warm ochre). Country Face A at `(22%, 23%)` shocked/alarmed; Country Face B at `(78%, 23%)` smug/half-lidded. Ground props (bunker/excavator/soldiers) placed at `y = 42%–58%`. Punchy white/yellow hook question at `y = 70%`.
- **Timing**: Props stagger in at `0.0s`, `0.5s`, `1.2s`; faces react at `1.8s`; hook headline wipes in at `3.5s`.
- **Camera**: Starts at `scale 1.05` and glides smoothly to `1.12` (`ease-out`, `5.0s`).
- **Sound**: Low tension bed + `pop` on each prop + `whoosh` on headline reveal + comedic pause before twist.

### Template 2: `WideRegionalEstablish` (South Asia / Bay of Bengal Overview)
- **When to use**: Orienting the viewer geographically ("একসময় বাংলাদেশ-ভারত সীমান্তে...", "বাংলাদেশের দুই পাশে ভারত আর মিয়ানমার").
- **Layout**: Full-frame regional view showing Bangladesh centered (`y = 18%–45%`), India west/north, Myanmar east, Himalayas top (`0%–12%`), deep cobalt Bay of Bengal bottom (`46%–100%`). Two or three Country Faces (`width ~14%`) looking at each other. Country flags or crisp place labels optional.
- **Timing**: Hold `3.5s–6.0s` while zooming smoothly toward the target subregion.
- **Camera**: `scale 1.0 -> 1.45` (`1.6s`, `cubic-bezier(0.4, 0, 0.2, 1)`) targeting the next scene's coordinates.
- **Sound**: Soft `whoosh_map_zoom` on camera flight + upbeat pizzicato bed.

### Template 3: `ComedicDialogueExchange` (Speech-Bubble Country Banter)
- **When to use**: Translating diplomatic claims, excuses, or historical rivalries into sharp 1-line comedy ("একদম স্বাভাবিক!", "থামান!", "এই সাগর আমাদের!").
- **Layout**: Two facing Country Faces (or photo-cutout villagers vs soldiers) at `y = 28%–45%`. White black-outlined speech bubble (`width 28%–48%`) pops directly above the speaker with tail pointing down toward the face/group. Listener's eyes dart toward speaker and swap to skeptical/annoyed expression `0.25s` after bubble appears.
- **Timing**: Bubble pop-in `0.22s` spring overshoot (`0 -> 1.08 -> 1.0`), hold `1.8s–3.0s`, quick pop-out `0.15s`.
- **Camera**: Gentle slow push-in (`1.00 -> 1.04` over `3.5s`) centered on the dialogue pair.
- **Sound**: `bubble_pop` on appear + subtle vocal pitch shift or acted line + `eye_blink` tick.

### Template 4: `NumberedHotspotTour` (Sequential Map Points 1–5)
- **When to use**: Listing multiple border locations, camps, bases, or incidents along a line (`৫টা বিএসএফ ক্যাম্প`, `৯টি ড্রোন`).
- **Layout**: Vertical border curving down center. Numbered white/yellow markers (`১, ২, ৩, ৪, ৫`) or glowing green radar dots pop sequentially top-to-bottom along the border (`y = 20%` to `y = 65%`), accompanied by mini prop icons (trenches, dots, pings). Summary headline at `y = 72%`.
- **Timing**: Stagger markers every `0.28s–0.40s` synced to narrator rhythm.
- **Camera**: Slow pan downward following the sequence (`yOffset 0% -> -6%`, `3.0s`, `ease-in-out`).
- **Sound**: Ascending `pop_tick` / `ping` per marker; slightly deeper `pop_accent` on final count.

### Template 5: `MaritimeOrZoneClaim` (Animated Polygon & Dashed Boundary)
- **When to use**: Showing competing claims, EEZ maritime zones, buffer strips (`১৫০ গজ`), or disputed borders.
- **Layout**: Regional sea/border view. Thick gold/black dashed boundary lines (`stroke-dashoffset`) draw outward from coastlines over `1.0s–1.4s`. Once enclosed, semi-transparent polygon (`#DA63C7` pink for squeezed claim, `#0AB88E` mint for final victory, `#F7D72C` yellow for 150-yard buffer) fades in (`0.35s`) with giant year/stat numeral (`২০০৯`, `২০১২`, `১৫০ গজ`) centered at `y = 68%`.
- **Camera**: Steady wide frame with `1.00 -> 1.05` subtle drift.
- **Sound**: `pencil_draw` or `ui_slide` during dashed line draw + `chord_swell` or `thud` when polygon fills.

### Template 6: `SplitScreenForeignInset` (International Court / Third-Country Reference)
- **When to use**: Referencing a distant location (e.g., Hamburg ITLOS court in Germany, London, Delhi, UN) without leaving the main map context.
- **Layout**: Main regional map slides slightly left (`x = 0%–65%`). A sharp vertical white-bordered inset panel (`width 38%`, tilted `-2°` optional or crisp vertical edge) slides in from the right edge (`x = 62%–100%`) showing the foreign country highlighted in yellow/gold with its flag pin and city label (`হামবুর্গ / জার্মানি`).
- **Timing**: Slide-in `0.40s` (`ease-out`), hold `3.5s–5.0s`, slide-out `0.35s` (`ease-in`).
- **Camera**: Main map holds steady while inset gently scales `1.00 -> 1.06`.
- **Sound**: Crisp `paper_whoosh` on slide-in/out + `pin_drop` on flag.

### Template 7: `HistoricalFigureMedallion` (Archival Portrait + Action Prop)
- **When to use**: Introducing a key historical decision-maker (e.g., Sir Cyril Radcliffe, a prime minister, treaty signatory).
- **Layout**: Zoomed colored map background (slightly darkened `15%` for contrast). Circular sepia-B&W portrait (`diameter 46%` of frame width, `#F2C94C` `10px` gold border, heavy drop shadow) centered at `(50%, 38%)`. Signature prop (fountain pen, gavel, treaty scroll) animates in at `(78%, 60%)`. Bold white name headline at `y = 74%`.
- **Timing**: Medallion scales `0.75 -> 1.03 -> 1.0` (`0.35s`), name wipes in left-to-right (`0.35s`).
- **Camera**: Slow push-in `1.00 -> 1.05` over `4.0s`.
- **Sound**: `whoosh_deep` + `pen_scratch` or `camera_shutter` SFX + serious cello undertone.

### Template 8: `LiveBorderDrawingHand` (Physical Hand + Pen Drawing Red Line)
- **When to use**: Partition lines, arbitrary border cuts, or treaty redraws ("শেষ দাগটা টেনেছিল একজন").
- **Layout**: Zoomed province/border map (`green` vs `orange`). Photorealistic isolated right hand holding a black fountain pen enters from right edge and traces directly along the GeoJSON border path while a glowing `#EE392C` red line draws frame-synced directly beneath the pen nib.
- **Timing**: Hand enters `0.3s`, traces full path over `1.8s–3.0s` (`linear` or slight ease), exits `0.3s`.
- **Camera**: Follows the pen nib gently (`pan` tracking active path point).
- **Sound**: Continuous crisp `pen_on_paper_scratch` SFX synced to stroke progress.

### Template 9: `TearOffCalendarOrSignboard` (Date Jump & Name Change Reveal)
- **When to use**: Jumping to a specific historic date (`১৭ আগস্ট ১৯৪৭`, `ডিসেম্বর ২০২৬`) or showing an official place rename (`করিমগঞ্জ -> শ্রীভূমি`).
- **Layout**:
  - *Calendar variant*: Realistic off-white paper wall calendar (`width 24%`, top red/grey month bar, bold black Bangla date numeral) pinned at `(34%, 32%)`; top page curls/flips upward revealing the next date (`১৫ -> ১৭`), paired with yellow date text at `y = 73%`.
  - *Signboard variant*: Realistic metal white-and-black roadside signboard on a steel pole planted at `(50%, 46%)`. Red strikethrough slashes across the old name (`0.25s`), text fades/swaps to new name in crimson/black.
- **Camera**: Slow push-in `1.00 -> 1.06` (`3.0s`).
- **Sound**: `paper_flip` for calendar page; `marker_slash` + `ding` for signboard rename.

### Template 10: `CrisisDarkFlashback` (Historical Clash / War / Night Surveillance)
- **When to use**: Escalation beats, past border clashes (`২০০১ বড়াইবাড়ি`), or nighttime radar/drone sightings (`৯টি ড্রোন`).
- **Layout**: Map color shifts via `0.45s` cross-dissolve from vibrant green/ochre into dark desaturated sepia-slate (`#453B2E` / `#4D2C22`) or deep night blue (`#06274F`). Border glows bright alert red (`#EE392C`) with concentric expanding red ripple rings at the flashpoint (or rotating translucent neon-green `#2BFF6E` radar sweep with moon icon top-right). Giant gold year (`২০০১`) at `y = 72%`.
- **Camera**: Tighter zoom (`1.15 -> 1.22` over `3.5s`) creating claustrophobic tension.
- **Sound**: Music drops into low dark cello drone / heartbeat pulse + `radar_ping` or `low_boom_impact`.

### Template 11: `ConcentricDiagramOrFolkloreGag` (Visual Metaphor on Map)
- **When to use**: Explaining abstract concepts visually on the map (3-layer concentric enclave circles, pizza slice overlay on maritime wedge, brass pot spilling enclave dots, chessboard with 2 mini folklore characters + red `কিংবদন্তি` rubber stamp).
- **Layout**: Map serves as living tabletop. Bold flat/illustrated diagram prop centered at `(50%, 46%)` with crisp white outlines. Mini Country Faces (`width 6%–10%`) can sit inside each concentric ring! Red rubber stamp (`কিংবদন্তি` / `মিথ্যা` / `বাতিল`) slams down at `-8°` rotation with `1.6 -> 0.95 -> 1.0` scale-slam.
- **Camera**: Micro camera shake (`±4px`, `0.18s`) ONLY on heavy rubber-stamp impact; otherwise smooth zoom-in/out.
- **Sound**: `boing` / `whoosh_pop` for diagram layers; heavy `rubber_stamp_thud` + `comic_twang` for folklore debunk.

### Template 12: `BinaryDebateOutroCTA` (Closing Question & Shoutout CTA)
- **When to use**: Final `12–18 seconds` of every video.
- **Layout**:
  - *Split Debate Beat (last 18s -> 7s)*: Two contrasting props on opposite sides of the border (e.g., cow left vs soldiers right; or brass balance scale over disputed district), Country Faces looking curiously between them, floating subtle `?` marks drifting upward (`opacity 0.7`, `1.5s` float).
  - *CTA Beat (last 7s -> 0s)*: Clean kinetic emphasis phrases cycle at `y = 70%`: `কমেন্টে জানান` -> `সেরা প্রশ্ন` -> `শাউটআউট!` -> `[Brand/Channel Name]` (white/yellow alternating), while Country Faces give a friendly relaxed blink and slight smile.
- **Camera**: Gentle pull-back (`1.12 -> 1.00`, `3.0s`, `ease-out`) on the final beat for visual closure.
- **Sound**: Upbeat pizzicato theme resolves warmly to a final crisp plucked chord (`0.5s` clean decay, zero abrupt cutoff).

---

## 7. Camera Presets

All camera moves operate on the parent map-world container so **terrain, borders, props, and Country Faces move as one unified physical world** (headlines and speech bubbles stay screen-locked or anchor-tracked cleanly).

| Preset Name | Scale Start -> End | Position Delta | Duration | Easing | Trigger |
|---|---|---|---|---|---|
| `idleDriftPush` | `1.00 -> 1.06` | `0%` | `4.5s – 6.0s` | `linear` / `ease-out` | Every static explanation beat (prevents frozen frame) |
| `mapFlyZoomIn` | `1.00 -> 2.20` (up to `3.5x`) | Pan to target `(tx, ty)` | `1.2s – 1.8s` | `cubic-bezier(0.45, 0, 0.25, 1)` | Moving from national view to district/border flashpoint |
| `mapFlyZoomOut` | `2.20 -> 1.00` | Pan back to regional center | `1.3s – 1.8s` | `cubic-bezier(0.45, 0, 0.25, 1)` | Zooming out from local detail to big-picture consequence |
| `lateralBorderPan` | `1.15 -> 1.15` | `dy = -8%` to `-14%` | `2.5s – 4.0s` | `ease-in-out` | Touring numbered camps/hotspots along a border |
| `punchRevealZoom` | `1.00 -> 1.14` | Focus on reveal prop | `0.45s` | `cubic-bezier(0.22, 1, 0.36, 1)` | Surprise reveal or punchline prop |
| `stampMicroShake` | `1.00` | `±5px` damped oscillation | `0.18s` (5 frames) | Exponential decay | Heavy rubber stamp slam or conflict boom ONLY |

---

## 8. Animation Presets

| Preset Name | Target Element | Motion Profile | Duration | Overshoot / Stepping |
|---|---|---|---|---|
| `blurWipeHeadlineIn` | Primary Bangla key-phrase (`y=66–77%`) | Left-to-right clip-path sweep + `filter: blur(14px -> 0px)` + `opacity 0 -> 1` | `0.35s` (10–11 frames) | Smooth, zero overshoot |
| `blurWipeHeadlineOut` | Exiting Bangla key-phrase | Left-to-right dissolve + `blur(0px -> 10px)` + `opacity 1 -> 0` | `0.25s` (7–8 frames) | Smooth |
| `statPopIn` | Giant numbers/years (`২০০৯`, `১৬২`, `গরু!`) | `scale(0.65 -> 1.07 -> 1.0)` + `opacity 0 -> 1` | `0.28s` (8–9 frames) | `7%` spring overshoot (`damping: 12, stiffness: 220`) |
| `propBouncePop` | Cutout props (cow, excavator, soldiers, bunker) | `scale(0 -> 1.10 -> 1.0)` + `translateY(+18px -> 0)` | `0.26s` (8 frames) | `10%` crisp spring bounce |
| `propStackStagger` | Multi-item groups (3 soldiers, 5 markers) | `propBouncePop` per item | `0.10s – 0.15s` stagger | Crisp rhythmic sequence |
| `bubblePop` | Comic speech bubble | `scale(0.2 -> 1.08 -> 1.0)` anchored at tail tip | `0.22s` (7 frames) | `8%` spring overshoot |
| `countryEyeBlink` | Country Face eyelids | Country-colored eyelid covers sclera `0% -> 100% -> 0%` | `0.13s` (4 frames: 1 close, 2 shut, 1 open) | Stepped snappy blink every `3.0–4.5s` |
| `countryPupilDart` | Country Face pupils | Smooth `translate(dx, dy)` inside sclera radius | `0.18s` (5–6 frames) | `ease-out`, zero overshoot |
| `countryMoodSwap` | Eyebrows + eyelids + mouth | Instant 1-frame or 2-frame stepped state change | `0.06s` (2 frames) | Stepped pose swap (gives snappy cartoon charm) |
| `borderPathDraw` | Dashed maritime / red border SVG stroke | `stroke-dashoffset: length -> 0` | `0.90s – 1.60s` | `ease-in-out` |
| `radarSweepRotate` | Night surveillance radar cone | Continuous `rotate(0deg -> 360deg)` | `2.4s / rev` | `linear` infinite |
| `stampSlam` | Red approval/debunk rubber stamp | `scale(1.85 -> 0.94 -> 1.0)`, `opacity 0 -> 1`, `rotate(-8deg)` | `0.20s` (6 frames) | Hard landing + triggers `stampMicroShake` |
| `floatQuestionMarks` | Outro `?` particles | `translateY(0 -> -28px)` + `opacity 0 -> 0.85 -> 0` | `1.6s` | `ease-out`, staggered `0.3s` |

---

## 9. Transition Presets

| Preset Name | Type | Duration | Frequency | Paired SFX |
|---|---|---|---|---|
| `continuousMapFlight` | Camera pan + zoom across single continuous map canvas (NO cut!) | `1.1s – 1.8s` | Primary transition (`~70%` of scene changes) | Soft airy `whoosh_map` (`-12 dB`) |
| `moodTintCrossfade` | Smooth map color-grade dissolve (e.g., vibrant green/ochre -> dark crisis sepia) | `0.45s` | `1–2` times per video (conflict/flashback entry & exit) | Low `swell_drone` or `sub_drop` |
| `hardPropClearCut` | Instant or `0.15s` opacity fade clearing previous props while camera holds | `0.15s` | Frequent within a location beat | Soft `pop_out` or silent |
| `insetPanelSlide` | Vertical right-side foreign map inset sliding in/out over main map | `0.38s` | `0–1` times per video (external location) | Crisp `paper_slide_whoosh` |

---

## 10. Typography & Caption Rules

1. **NO Continuous Subtitles**: Never render a full word-by-word or line-by-line SRT subtitle stream. On-screen text is strictly **selective visual emphasis** (`~25%–40%` of narration duration).
2. **Word Budget**: `1 to 4` Bangla words maximum per headline (`যুদ্ধ লাগছে নাকি?`, `৫টা বিএসএফ ক্যাম্প`, `১৫০ গজ`, `সমান দূরত্ব`, `পিজ্জার স্লাইস!`, `১৭ আগস্ট ১৯৪৭`).
3. **Color Hierarchy**:
   - **White (`#FDFEFB`)**: Neutral factual beats, place names, questions (`কুড়িগ্রাম`, `কমেন্টে জানান`, `মাপ জানা যায়নি`).
   - **Golden Yellow (`#FCFC47` / `#FFE033`)**: Punchlines, shock reveals, years, stats, key concepts (`গরু!`, `২০০৯`, `১৬২`, `৫৭%`, `আসল তর্ক`, `শাউটআউট!`).
   - **Country-Matched Accent (`#2EE66B` green / `#FF9914` orange)**: Occasionally used when labeling that specific country's turn (`বাংলাদেশ!`, `আবার ভারত!`).
   - **Red (`#FF4B3E`)**: Rare warning/irony word (`একজন`, `বাতিল`).
4. **Placement**: Centered horizontally at `y = 66%–76%` (above the Shorts UI danger zone), never overlapping Country Faces.
5. **Speech Bubbles**: Strictly for short 1–6 word comedic/dialogue reactions (`থামান!`, `একদম স্বাভাবিক!`, `কিস্তি!`, `যাহ, আমার আরেকটা গ্রাম গেল!`). Black `#111111` bold text inside `#FDFDFC` pill/rounded-rect with `5px` `#111111` border and downward pointer tail.
6. **Bangla Font Rendering Rule**: Always use proper Unicode Bangla text with OpenType conjunct shaping (`Baloo Da 2` Bold/ExtraBold for display headlines; `Hind Siliguri` Bold for speech bubbles & place labels). Verify zero broken kar (`ি`, `ে`, `ো`) or broken juktakkhor before rendering.

---

## 11. Sound Map & Music Rules

### Music Architecture (2-Mood Dynamic Bed)
- **Mood A — Witty Investigative / Explainer (`~70%` of runtime)**: Playful pizzicato strings + light marimba/plucked acoustic bass + subtle brushed snare (`110–120 BPM`). Curious, lighthearted, never cheesy slapstick.
- **Mood B — Geopolitical Tension / Historical Gravity (`~30%` of runtime)**: Low sustained cello/contrabass pulse + sparse muted piano notes (`80–95 BPM` feel) during conflict flashbacks, unfair border cuts, or military standoff hooks.
- **Music Drop-Outs**: Cut music cleanly to silence for `0.35s–0.60s` right before a twist punchline (`... সেটা হলো — গরু!`, `... একটা পাটক্ষেত!`), then bring pizzicato back in on the beat after the reveal.

### SFX Trigger Map
| Event / Visual Trigger | Exact SFX Type | Mix Level vs VO |
|---|---|---|
| Prop pops onto map | Soft woody/bubble `pop` | `-10 dB` |
| Numbered markers `1, 2, 3, 4, 5` | Light pitched `bloop` / `tick` (ascending pitch) | `-11 dB` |
| Speech bubble opens | Crisp comic `bubble_pop` | `-9 dB` |
| Country Face shocked / wide-eye twist | Subtle `record_scratch_soft` or `plink_question` | `-8 dB` |
| Camera zooms/pans to new region | Soft airy `map_whoosh` (`0.4s`) | `-12 dB` |
| Giant year / crisis reveal (`২০০১`, `২০০৯`) | Muted cinematic `sub_thud` | `-8 dB` |
| Pen drawing red border line | Crisp `fountain_pen_scratch` loop | `-13 dB` |
| Calendar page flip | Tactile `paper_flip` | `-10 dB` |
| Red stamp slam (`কিংবদন্তি`) | Heavy `rubber_stamp_thud` | `-7 dB` |
| Night radar sweep | Soft `sonar_ping` every `1.5s` | `-14 dB` |
| Measuring tape extending | Light metallic `tape_zip` | `-11 dB` |

---

## 12. Pacing & Full Video Skeleton (`110s – 130s` Target)

- **Visual Change Rate**: New visual event (prop pop, face mood swap, headline wipe, marker, camera move, or bubble) every **`1.4s – 2.4s`** (`~25–35` micro-beats in the first 60 seconds). Never let the frame sit visually static for more than `2.5s`.
- **Narration Speed**: `135 – 155 WPM` in crisp conversational Bangla (`~260 – 330` words per `2:00` Short).

### Standard 6-Act Beat Skeleton
| Time | Act | Visual Pattern | Audio Behavior |
|---|---|---|---|
| `0:00 – 0:08` | **1. Instant Curiosity Hook** | `HookBorderFaceOff` or `ConcentricDiagram` — bold mystery or absurd contrast immediately visible at frame 0 | Tension/curious bed + fast prop pops |
| `0:08 – 0:15` | **2. Twist / Punchline Setup** | Comedic reveal (`গরু!`, `পাটক্ষেত!`, `পিজ্জার স্লাইস!`) + shocked Country Face | `0.4s` music silence -> punchline `pop` -> playful pizzicato enters |
| `0:15 – 0:40` | **3. Geographic & Current Context** | `WideRegionalEstablish` -> `mapFlyZoomIn` -> `NumberedHotspotTour` + `ComedicDialogueExchange` | Rhythmic `tick` pops + character speech bubble banter |
| `0:40 – 1:15` | **4. Historical Root / Rule / Mechanism** | `HistoricalFigureMedallion` / `MaritimeOrZoneClaim` / `TearOffCalendar` / `LiveBorderDrawingHand` | Pivot to deeper narrative strings; clear visual proof on map |
| `1:15 – 1:42` | **5. Climax / Crisis Flashback / Irony** | `CrisisDarkFlashback` (`২০০১`) or `SplitScreenForeignInset` (`হামবুর্গ`) -> resolution/paradox | Low cello pulse -> crisp resolution swell |
| `1:42 – 2:05` | **6. Open Question & Shoutout Outro** | `BinaryDebateOutroCTA` — split comparison props + `?` particles -> `কমেন্টে জানান` -> `সেরা প্রশ্ন` -> `শাউটআউট!` -> Brand tag | Warm pizzicato cadence + clean chord resolve |

---

## 13. Character Bible & Map Bible

### A. Character Bible — Anthropomorphic Country Faces (Primary)
- **Concept**: Zero body, zero limbs, zero enclosing circle/badge. The country's colored map territory IS the body; only a floating 2D cartoon face assembly sits on the terrain.
- **Proportions**:
  - Two identical vertical-oval eyes (`aspect ratio 1 : 1.18`), spaced apart by `~18%` of one eye's width.
  - Zoomed two-country mode: combined eye pair width = `~22%` of frame width (`238px` at 1080p); eye height = `~6.8%` of frame height (`130px`).
  - Regional 3-country mode: combined eye pair width = `~13%–16%` of frame width (`140–175px`).
- **Line Work**: Uniform crisp `#111111` solid black vector stroke, thickness = `0.30% – 0.35%` of frame height (`6–7px` at 1920p) on eye ovals; `0.40%` (`8px`) rounded-cap bars for eyebrows; `0.26%` (`5px`) rounded-cap curves for mouths.
- **Shading**: **Strictly flat 2D cel/vector fill** — ZERO gradients inside eyes, brows, or mouths. Only a subtle external soft drop shadow (`0 4px 8px rgba(0,0,0,0.32)`) lifts the face off the satellite map.
- **Eyelid Color Rule (CRITICAL SIGNATURE)**: Whenever a Country Face blinks or uses half-closed eyelids (smug, skeptical, annoyed, sleepy, sad), the eyelid fill MUST match that country's active map tint (`#2EE66B` green for Bangladesh, `#F78C1C` orange for India, `#B8A820` olive for Myanmar)—never skin-tone and never white!
- **Required Expression Set (8 Core Moods)**:
  1. `neutral_curious`: Full open white ovals, pupils centered/tracking target, level straight brows, small gentle smile arc.
  2. `smug_sideeye`: Top `40%` country-colored horizontal half-lids, pupils shifted toward neighbor, flat level brows, small cocky upturned smirk.
  3. `shocked_wide`: Eyes scaled `1.12x`, small pupils (`40%` eye width) centered, eyebrows angled upward-outward (`±16°` worried/stunned), open dark maroon O-mouth (`#7A1818` with `#C83232` tongue).
  4. `angry_stern`: Straight-angled V eyebrows (`±18°` inward-down), top `25%` angled country-colored lids, short tense frown arc.
  5. `worried_confused`: High inner-tilted brows (`-18° / +18°`), slightly wider pupils looking toward threat, tiny circular `o` or wavy worried mouth.
  6. `skeptical_deadpan`: Flat heavy `38%` half-lids, pupils pushed far left/right, flat straight brows, straight neutral horizontal mouth line.
  7. `sad_droopy`: Outer corners of country-colored lids drooping downward (`15°`), droopy brows, inverted small frown arc.
  8. `happy_proud`: Bright open eyes (or relaxed happy half-lids), pupils centered, slightly raised arched brows, warm wide smile arc.
- **Animation Method**: Modular rigged 2D sprite/SVG parts (sclera, pupils, country-tinted lids, independent left/right brows, mouth). Pupils glide smoothly (`0.18s`); blinks snap shut in `4 frames` (`0.13s`); mood changes step crisply (`2 frames`).

### B. Optional Cameo Mini-Characters (Rare Historical / Folklore Gags Only)
- Used ONLY for brief `4–6s` folklore anecdotes (e.g., historic king vs governor playing chess).
- **Proportions**: Chibi-cartoon `1 : 2.2` head-to-body ratio, plump friendly build, expressive cartoon eyes/mustache/costume, dark `#1A140F` outline (`0.18%` frame height = `3.5px`), soft 2-tone cel shading, full body standing directly on the map with a soft ground shadow oval.
- **Movement**: Static pose swap (2–3 poses) + gentle `±2°` tilt wobble (`0.4s`) when speaking inside a comic speech bubble.

### C. Map Bible
- **Map Type**: High-resolution **Color-Tinted Top-Down Satellite-Relief Map** (NOT flat solid pastel vectors, NOT hand-drawn parchment, NOT 3D tilted globe). Top-down orthographic/Mercator view (`0°` camera tilt — strictly 2D overhead!).
- **Geographic Data**: Must use accurate real-world coastlines and borders (`d3-geo` with `world-atlas` / Natural Earth 10m admin-0 & admin-1 boundaries + high-res satellite terrain imagery aligned to the exact Mercator/Equirectangular projection).
- **Color Palette & Frame Share**:
  - Focus country (`#2D8040` satellite emerald / `#019930` solid): `25%–45%` of frame.
  - Neighbor A (`#C2730F` satellite ochre / `#EF7801` solid): `25%–45%` of frame.
  - Neighbor B (`#917E03` satellite olive): `10%–20%` when in frame.
  - Ocean (`#004B99` deep cobalt to `#0079A2` coastal turquoise): `30%–55%` in maritime scenes.
  - Himalayas top strip (natural dark brown/white snow relief, un-tinted): `8%–14%` at top edge of wide regional shots.
- **Borders**:
  - International boundary: `4–5px` crisp `#FFFFFF` stroke + outer soft glow `drop-shadow(0 0 8px rgba(255,255,255,0.65))`.
  - Internal district highlight: Brighter saturated tint (`#2EE66B` or `#D4F03C`) with thin `2px` `#FFFFFF` outline.
  - Disputed/Crisis border: `5px` `#EE392C` glowing red stroke, optionally animating via `stroke-dashoffset`.
  - Maritime/Legal claim line: `8px` dashed `#FFB800` with `3px` `#1A1400` black casing, `dashArray: "22 14"`, animated draw-on over `1.0s–1.4s`.
- **Zoom Paths**: Smooth `1.2s–1.8s` ease-in-out continuous camera flights from wide regional view (`1.0x`) directly into district/border close-ups (`2.2x–3.5x`). Never hard-cut between two zoom levels of the same map.

---

## 14. THINGS THIS CHANNEL NEVER DOES (Strict NEVER List)

1. **NEVER render continuous word-by-word or line-by-line SRT subtitles** at the bottom of the screen.
2. **NEVER add progress bars, chapter tabs, timeline scrubbers, or numbered step pills** at top or bottom.
3. **NEVER place a corner watermark, channel logo bug, or persistent handle** over the video.
4. **NEVER wrap Country Faces inside circular frames, badges, shields, or card boxes**—faces sit raw on the map.
5. **NEVER draw legs, arms, or stick bodies onto countries** (only eyes, brows, eyelids, and mouth).
6. **NEVER add film grain, VHS noise, CRT scanlines, chromatic aberration, or heavy dark vignettes** onto standard map scenes.
7. **NEVER use glassmorphism cards, dark rounded info boxes, or frosted dashboard UI panels** for stats or titles.
8. **NEVER put emojis** inside on-screen Bangla headlines, map labels, or speech bubbles.
9. **NEVER cut away to stock video B-roll, talking-head presenters, or split-screen reaction cams**—stay 100% inside the map world.
10. **NEVER use 3D tilted globes, neon cyber HUD grids, or glowing sci-fi wireframes** as the map style.
11. **NEVER use hard white flash cuts, glitch transitions, or whip-pan motion blur** between scenes.
12. **NEVER use white or skin-colored eyelids on Country Faces**—eyelids must always match the country's own green/orange/olive map color.

---

## 15. Agent Workflow (HyperFrames Build — Follow Word for Word)

a) Priority: reference frames > this file > any other skill, template or default habit. Do not add grain, gradients, badges, cards or effects that the reference does not have.
b) If reference frames or assets are missing, ask for them before building.
c) Never draw characters or detailed illustrations with SVG, CSS or shapes. Use the image assets and only animate them.
d) For maps use real geographic data (d3-geo with world-atlas / Natural Earth, or a supplied map image). Never draw borders by hand.
e) Make a scene plan from the SRT: time | line | template | assets | camera | transition | sound.
f) STYLE TEST FIRST: render 3 still frames (via `npx hyperframes snapshot`), place each beside the closest reference frame, list every difference (character, color, layout, type, spacing), fix, repeat. Show me the comparison and wait for my approval before rendering the full video.
g) Run `npx hyperframes check --json`, render, inspect frames from every scene (`npx hyperframes snapshot --review`), fix, re-render. Check sync against the SRT.

---

## 16. Final Quality & Match Checklist

Before delivering any finished render, inspect frames from every scene and score each category `1–10` against the reference frames. **Any score below 8 MUST be fixed before delivery or honestly reported with exact causes.**

| Category | Verification Criteria | Target | Score (1–10) |
|---|---|---|---|
| **Character (Country Faces)** | Oval eye proportions (`1:1.18`), `6–7px` black outline, flat shading, country-color-matched eyelids, snappy blinks, no frame/badge around eyes | `>= 8` | `/10` |
| **Color & Map Look** | True satellite relief visible beneath vibrant green (`#2D8040`) / ochre (`#C2730F`) / cobalt sea (`#004B99`), glowing `4–5px` white border, zero grain/HUD clutter | `>= 8` | `/10` |
| **Layout & Safe Zones** | Headlines inside `y=66–76%`, faces in `y=18–38%`, props in `y=34–64%`, nothing blocked by YouTube Shorts bottom (`>80%`) or right (`>85%`) UI | `>= 8` | `/10` |
| **Typography & Bubbles** | Proper Unicode Bangla conjuncts (zero broken kar), `Baloo Da 2` / `Hind Siliguri` weight 800, 1–4 words max, zero continuous subtitles, crisp black-bordered white bubbles | `>= 8` | `/10` |
| **Camera** | Smooth `1.2–1.8s` continuous map flights, subtle `1.00->1.06` idle drift on holds, unified world transform (faces/props never slip off map coordinates) | `>= 8` | `/10` |
| **Motion & Pacing** | Left-to-right blur-wipe on headlines (`0.35s`), `8–10%` spring pop on props/bubbles, visual event every `1.5–2.4s`, exact SRT sync | `>= 8` | `/10` |
| **Sound & Mix** | Master `-14.5 LUFS` (`±0.3`), True Peak `<= -1.1 dBFS`, pizzicato/tension BGM ducked `-24 to -28 dB` under VO, crisp SFX on every pop/zoom/stamp, strategic pre-punchline silences | `>= 8` | `/10` |
