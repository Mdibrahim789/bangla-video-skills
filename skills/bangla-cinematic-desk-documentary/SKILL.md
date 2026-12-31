---
name: bangla-cinematic-desk-documentary
description: Use when given a voiceover and SRT to build a video in this style.
---

# Bangla Cinematic Tactile-Desk & Archival Collage Documentary — Production Skill (v2.0)

## 1. Style Summary & 5 Recognisable Traits

This production system creates prestige **16:9 widescreen (`1920×1080 @ 24fps`) Bangla investigative & biographical documentaries** built on **HyperFrames**. Instead of flat slides or cartoon explainers, the visual language alternates rhythmically between **two high-craft physical worlds**: (1) a warm-lit **Dark Mahogany Desk, Corkboard & Cinema Black** investigative studio, and (2) a crisp **Off-White Crumpled Archival Paper & Editorial Collage** canvas. Every sequence layers real historical photography, depth-masked typography tucked behind cutout portraits, spotlighted intelligence memos, 3-mode editorial maps (cream vector, ghost-overlay over footage, and 3D tabletop diorama), 16mm film-burn transitions, and orchestral sound design.

### The 5 Signature Traits
1. **Dual-Polarity Tactile Worlds (Dark Mahogany Studio ↔ Crisp Archival Paper)**: Moves purposefully between dark mahogany wood (`#361E11`), espresso corkboard (`#342214`), and cinema black (`#000000`) for suspense/gravity, and bright crumpled off-white/graph paper (`#ECECE9` / `#EAE6D7`) for intellectual clarity, document fan-outs, and author quote cards.
2. **Depth-Masked Giant Typography Behind Cutout Portraits**: Oversized bold uppercase English/Bangla names and titles (`ANTON` / `Montserrat Black` / `Hind Siliguri ExtraBold`) sit *behind* monochrome/sepia cutout historical figures (`z-index` layering) with bold drop silhouettes, national flag brush strokes, or halftone medical/archival backdrops.
3. **Physical Paper Evidence, Spotlight Memos, Red Pins & Rubber Stamps**: Cream documents, torn paper date strips (`1965`), newspaper clippings, typewriter macro close-ups, glowing rectangular document spotlights (`'Verzeiflungs' weapon.`), animated yellow/crimson marker highlighters, red pushpins + yarn webs, and hand-slammed crimson `REJECTED` / `CLASSIFIED` stamps.
4. **Poetic Centered Bangla Beat Lines & Minimalist Black Chapter Cards**: Never uses continuous bottom SRT subtitles. Instead, key emotional or narrative sentences appear centered dead-middle over dimmed monochrome archival footage (`35%` brightness)—often fading the background to pure `#000000` black so the white Bangla line hangs briefly in stillness—paired with wide-tracked minimalist chapter cards (`THE HARDEST TASK`).
5. **16mm Analog Film Texture, 3-Mode Editorial Maps & Theatrical Score**: Authentic `24fps` cinema pacing, warm amber/teal or crisp B&W film grades (via `npx hyperframes media-treatment`), Super-8 rounded frames, 16mm white film-burn & sprocket transitions, 3 map modes (parchment vector, glowing ghost-map over live footage, 3D matte tabletop diorama), calm authoritative Bangla narration (`115–135 WPM`), and wide-dynamic-range orchestral cello/piano/synth scoring (`LRA 4.5–14 LU`) with organic paper/typewriter/shutter foley.

---

## 2. Required Inputs

Collect all 5 inputs before building any sequence:
1. **Voiceover Audio (`.mp3` or `.wav`)**: Clean studio Bangla documentary narration (48 kHz, mastered to `-14.5 to -16.9 LUFS` with natural dynamic range).
2. **Timed Subtitle File (`.srt`)**: Exact timing used to sync scene beats, depth-masked reveals, document spotlights, highlighter sweeps, poetic center lines, and chapter cards (NEVER rendered as continuous bottom subtitles).
3. **This Skill File (`SKILL.md`)**: Authoritative technical spec for tokens, 18 scene templates, camera/animation/transition presets, and QA scoring.
4. **Reference Frames (`12–15` PNG/JPG stills)**: Ground-truth visual benchmark for lighting warmth, paper texture, portrait masking, and typographic contrast.
5. **Generated & Prepared Assets**: Mahogany desk, corkboard, off-white crumpled paper, graph paper, CRT TV, typewriter, stamp, and diorama props from `references/asset-pack.md`, public-domain archival clips/photos (pre-treated via `npx hyperframes media-treatment`), and real Natural Earth / `world-atlas` GeoJSON for maps.

---

## 3. Output Specification, HyperFrames Engine & Audio Mix Levels

### HyperFrames Composition Contract (Mandatory)
- **Engine**: Build exclusively with **HyperFrames** (`index.html` root composition + one scene per sub-composition under `compositions/scene-*.html` + `assets/` for images, archival clips, fonts, and audio). Read `/hyperframes`, `/hyperframes-core`, `/hyperframes-animation`, `/hyperframes-audio`, and `/media-use` before building.
- **Deterministic Paused Timeline**: Every scene constructs one paused GSAP timeline registered via `window.__timelines["<data-composition-id>"] = tl`. Zero `Date.now()`, unseeded `Math.random()`, `repeat: -1`, network fetches, or CSS `transform` on GSAP-animated elements.
- **Media Treatment Rule (CRITICAL)**: Apply warm sepia/teal archival grading, B&W conversion, 35mm film grain, blur, and vignette on `<video>` footage via **`npx hyperframes media-treatment`** (`/media-use`), NEVER raw CSS filters on `<video>` elements.
- **Editable Markup & Local Fonts**: Every timed element uses `class="clip"`, `data-start`, `data-duration`, and a stable `id`. Copy/colors/swappable media use `data-var-text`, `data-var-src`, `var(--id)`. Bundle local `.woff2`/`.ttf` fonts (`Hind Siliguri`, `Tiro Bangla`, `Montserrat`, `Space Grotesk`, `Newsreader`, `Courier Prime`) inside `assets/fonts/` via `@font-face`.
- **Audio Elements**: Every `<audio>` has a unique `id`; keep audio on archival `<video>` clips with `data-has-audio="true"` (otherwise `muted`). Mix score + VO + foley using `<hf-audio-group>` / HyperFrames automation envelopes, never `.play()`/`.pause()`.
- **Verification Loop**: Run `npx hyperframes check --json`, `npx hyperframes snapshot --review`, and `npx hyperframes preview` before final `npx hyperframes render`.

### Video Output Spec
| Parameter | Specification |
|---|---|
| Resolution | `1920 × 1080` (16:9 Full HD; optional `2.0:1` or `2.35:1` subtle cinema letterbox bars `60–130px` top/bottom for feature-doc prestige feel) |
| Frame Rate | `24 fps` (authentic theatrical cadence observed across 90%+ of reference films) |
| Codec / Container | H.264 (`.mp4`), `yuv420p`, High Profile, CRF `17–18` (`12–18 Mbps`) |
| Typical Duration | `7:00 – 16:00` (standard episode; scales cleanly to `25–45 min` deep documentaries) |
| Color Space | Rec.709 sRGB |

### Audio Mix Spec (Measured Across 10 Reference Documentaries)
| Track / Target | Measured Level | Notes |
|---|---|---|
| Final Master Integrated Loudness | `-14.5 to -16.9 LUFS` (sweet spot: **`-15.0 LUFS`**) | Wider cinematic headroom than Shorts |
| Loudness Range (LRA) | `4.5 – 14.0 LU` (sweet spot: **`8.5 LU`**) | Lets whispers feel intimate and orchestral climaxes hit hard |
| True Peak Ceiling | `-1.5 to -1.2 dBFS` | Clean brickwall limiter |
| Primary Voiceover (VO) | `-15.0 LUFS` (`0 dB` reference) | Deep warm baritone presence (`140–220 Hz` subtle body), crisp `3 kHz` clarity, high-pass `75 Hz` |
| Archival Broadcast / CRT Clips | `-18.0 to -20.0 LUFS` (`-3 to -5 dB` below VO) | Vintage broadcast band-pass (`300 Hz – 4.8 kHz`) inside CRT or speech excerpts |
| Orchestral / Synth Score (BGM) | `-22 to -26 dB` under VO; swells to `-11 dB` in cold opens, montages & act peaks | Cello drones, pulsing minimal piano, subtle clockwork strings, muted brass swells |
| Tactile Foley & Film SFX | `-12 to -7 dB` below VO peaks | Paper slide, typewriter clacks, pushpin click, highlighter sweep, stamp slam, 16mm shutter/burn, sub-boom |
| Dramatic Silences | `0.6s – 1.5s` complete score drop before major quotes, black cards, or chilling twists | Essential hallmark of prestige pacing |

---

## 4. Design Tokens (TypeScript / CSS Theme Object)

```ts
export const theme = {
  canvas: {
    width: 1920,
    height: 1080,
    fps: 24,
  },
  colors: {
    // Lane A: Dark Investigative Desk & Cinema Studio
    deskMahoganyDark: '#1E110A',       // Deep vignette wood perimeter
    deskMahoganyMid: '#361E11',        // Warm tungsten lit wood center
    deskMahoganyLight: '#5C351D',      // Highlight grain
    corkboardBase: '#342214',          // Textured dark cork pinboard
    chapterBlack: '#000000',           // Pure cinema black chapter/quote void
    charcoalPlaque: '#2B3136',         // Dark author nameplate bar on white paper

    // Lane B: Crisp Archival Paper & Drafting Canvas
    paperCrispOffWhite: '#ECEDEB',     // Bright crumpled archival paper canvas
    paperWarmCream: '#ECE5D5',         // Official treaty / manuscript sheet
    paperNewsprint: '#DFD7C4',         // Newspaper clipping & torn date strip
    paperGraphGrid: '#E6E2CE',         // Subtle squared drafting/editorial paper
    paperLightGreyConcept: '#D8DADB',  // Minimal concept-title backdrop
    tapeCream: '#E5D9BC',              // Masking tape strips (opacity 0.88)
    polaroidBorder: '#F2EDE2',         // Instant archival print border

    // Editorial Accents, Ink & Tension
    inkCharcoal: '#181614',            // Printed text & concept headings on paper
    pinCrimson: '#C82323',             // Red pushpins, ECG pulse, evidence yarn
    bloodCrimson: '#A61C1C',           // Crimson ink drips / assassination accent / stamp
    highlighterYellow: '#E6B82E',      // Translucent yellow marker sweep
    highlighterRed: '#B52323',         // Urgent red marker highlight
    goldAccent: '#E6B33E',             // Warm documentary accent & spotlight rim
    textCream: '#EDE5D2',              // Distressed off-white Bangla hero title
    textPureWhite: '#F7F5F0',          // Clean black-card & dimmed-footage Bangla text
    textMutedMeta: '#B8AFA0',          // Discreet source attribution & lower-third sub

    // 3-Mode Editorial Map Palette
    mapParchmentLand: '#F2ECE0',       // Mode A: Cream editorial vector land
    mapSlateWater: '#3A6680',          // Mode A: Muted slate-blue sea
    mapRibbonRed: '#A82020',           // Mode A: Sweeping crimson route arrow
    mapGhostCoastGold: '#F5E8C8',      // Mode B: Glowing thin coastline over footage
    mapGhostRouteRed: '#D92929',       // Mode B: Dotted sea/border path + target circles
    dioramaLandGreen: '#265938',       // Mode C: Matte clay-green focus country
    dioramaLandBrown: '#4A311E',       // Mode C: Matte terraced cardboard hills
    dioramaSnowCap: '#D4D6D4',         // Mode C: Stepped matte peak snow
    dioramaWaterCyan: '#0D788C',       // Mode C: Recessed translucent teal river
  },
  typography: {
    banglaHero: "'Hind Siliguri', 'Anek Bangla', sans-serif",
    banglaPoeticSerif: "'Tiro Bangla', 'Noto Serif Bengali', serif",
    englishDepthPoster: "'Anton', 'Montserrat', sans-serif",
    englishChapterSans: "'Space Grotesk', 'Montserrat', sans-serif",
    englishConceptBold: "'Montserrat', 'Inter', sans-serif",
    englishTypewriter: "'Courier Prime', 'Special Elite', monospace",
    englishDocSerif: "'Newsreader', 'Playfair Display', serif",
    sizesPx: {
      depthPosterBehindSubject: 176,   // 16.3% of 1080p (e.g., ROME, NOLAN, ASSASSINATED)
      banglaHeroDistressed: 112,       // 10.4% of 1080p (e.g., অসম্ভব, তিনটা চাবি)
      banglaDesk3DTitle: 74,           // 6.8% of 1080p (tilted on desk)
      conceptBoldTight: 64,            // 5.9% of 1080p (MIGRATION IDEALISM PARADOX)
      banglaPoeticCenter: 42,          // 3.9% of 1080p (1-3 lines over dimmed footage)
      englishChapterTracked: 44,       // 4.1% of 1080p (letter-spacing 0.22em)
      typewriterQuote: 30,             // 2.8% of 1080p
      lowerThirdName: 26,              // 2.4% of 1080p
      sourceAttribution: 20,           // 1.85% of 1080p
    },
  },
  effects: {
    filmGrainOpacity: 0.05,
    deskPaperShadow: '0 18px 36px rgba(0, 0, 0, 0.62), 0 4px 10px rgba(0, 0, 0, 0.45)',
    cutoutDropSilhouette: 'drop-shadow(-14px 8px 18px rgba(0, 0, 0, 0.65))',
    warmKeyLightRadial: 'radial-gradient(ellipse at 50% 42%, rgba(232,181,107,0.16) 0%, rgba(12,8,6,0.78) 100%)',
    archivalGradeSpec: 'Pre-treat <video> via `npx hyperframes media-treatment` (warm amber-teal or crisp B&W grade, 5% 35mm grain, soft vignette — never CSS filter on <video>)',
  },
} as const;
```

---

## 5. Layout, Safe Zones & Layer Order (% Coordinates)

All coordinates are percentages of `1920 × 1080` (`0%` = top/left, `100%` = bottom/right).

### Widescreen 16:9 Safe Zones
- **Title Safe Area**: `x = 8% – 92%, y = 10% – 90%`.
- **Top-Left Symbolic Model Tag**: `x = 4%, y = 5%` (`প্রতীকী মডেল`, `20px`, `opacity 0.72`).
- **Bottom-Left Archival Source Credit**: `x = 4%, y = 93%` (`পেট্রাপোল সীমান্ত, ডিসেম্বর ২০২৬ · ANI`, `20px`, `opacity 0.68`).
- **Lower-Third Editorial Bio Bar**: `x = 18% – 58%, y = 80% – 90%` (bold white uppercase Name + thin subtitle on subtle dark scrim).
- **Depth-Masked Portrait Stage**: Giant poster typography spans `x = 8% – 92%, y = 32% – 58%` behind centered/offset portrait cutout (`height 78%–95%`, anchored at bottom edge `y = 100%`).
- **3-Column Bangla Trait Spread**: Horizontally balanced across center line (`y = 50%`) at `x = 24%`, `x = 50%`, `x = 76%`.
- **3-Card Desk Summary / Document Fan-Out**: Evenly spaced at `x = 22%`, `x = 50%`, `x = 78%`, `y = 50%` (each card width `~23%`, height `~62%`).

### Strict Z-Index Layer Stack (Bottom to Top)
1. **Layer 0 — Primary World Surface**: Mahogany wood desk, dark corkboard, crisp off-white/graph paper canvas, pure `#000000` black void, editorial map, or pre-treated archival footage.
2. **Layer 1 — Mid-Backdrop Graphic Accents**: Halftone X-rays, brushed national flag streaks, UN/institution vector emblems, ECG crimson pulse lines, or giant **depth-masked background typography**.
3. **Layer 2 — Cast Shadows & Contact AO**: Soft grounded shadows beneath documents, Polaroids, cutout portraits, and miniature diorama blocks.
4. **Layer 3 — Hero Physical Evidence & Cutout Subjects**: Foreground cutout portraits (overlapping Layer 1 giant text!), archival documents, newspaper clippings, CRT TV, typewriter platen, 3D miniature diorama pieces.
5. **Layer 4 — Active Annotations & Kinetic Overlays**: Translucent yellow/red marker highlighters, red pushpins + yarn strings, glowing document spotlight masks, crimson ink drips, cracked glass, rubber stamps, torn date strips, 3D desk Bangla titles.
6. **Layer 5 — Cinema Lighting & Analog Film Layer**: Warm radial tungsten spotlight, subtle lens vignette, Super-8 rounded matte or 16mm side sprockets, white film-burn transitions, `5%` film grain.
7. **Layer 6 — Editorial Text & Attribution**: Centered poetic Bangla beat lines over dimmed footage, black chapter titles, lower-third bio bars, discreet top-left/bottom-left credits.

---

## 6. Scene Templates (18 Complete Master Templates)

### Template 1: `CRTStaticColdOpenDive` (Retro TV Hook Dive-In)
- **When to use**: Opening `0:00 – 0:15` with a famous archival interview, broadcast speech, or historic screen test.
- **Layout**: Dark vintage boxy CRT television centered (`width 46%`) in dim studio. Analog static clears into B&W archival clip playing inside curved glass (`data-has-audio="true"`).
- **Camera**: Continuous slow zoom straight into the TV screen (`scale 1.0 -> 2.1`, `6.0s`, `ease-in`) until the footage fills the entire frame and launches into the montage.
- **Sound**: `crt_static_burst` -> vintage band-passed archival voice -> rising cello drone.

### Template 2: `RhythmicArchivalHookMontage` (High-Energy Beat-Synced Opening)
- **When to use**: First `15–35s` introducing the subject's grandeur, stakes, or paradox.
- **Layout**: Pre-treated warm amber-teal or crisp B&W archival clips cutting on musical beats (`0.5s – 1.8s` per shot), interspersed with **Super-8 rounded film-matte frames**, **2-frame red-on-black stencil flashes**, and **3-column staggered Bangla traits** (`বাতিকগ্রস্ত` | `পাগল` | `প্রখর মেধাবী` at `y=50%`).
- **Camera**: Subtle `1.00 -> 1.07` push-in per clip; speed-ramp feel on transitions.
- **Sound**: Driving rhythmic strings/percussion + `film_burn_whoosh` + `sub_boom` on peak title.

### Template 3: `DepthMaskedPortraitHero` (Signature Subject Reveal — Text Behind Subject)
- **When to use**: Introducing a central historical figure, scientist, leader, or iconic city (`J. ROBERT OPPENHEIMER`, `FOLKE BERNADOTTE`, `YEHOSHUA COHEN`, `ROME`, `MICHELANGELO`).
- **Layout**: Off-white archival paper or moody dark backdrop -> optional brushed national flag / emblem / subtle halftone graphic -> **giant bold uppercase title (`176px`) centered horizontally** -> **foreground B&W/sepia cutout portrait (`height 82%–94%`) placed ON TOP with crisp offset drop silhouette** so head/shoulders overlap the center letters!
- **Timing**: Background graphic wipes in (`0.35s`), giant text scales/slides subtly (`0.40s`), cutout subject slides up (`+40px -> 0`, `0.50s` smooth friction ease).
- **Camera**: Gentle Z-space parallax (`background scale 1.00 -> 1.04`, `portrait scale 1.00 -> 1.09` over `4.0s`).
- **Sound**: Deep `cinematic_hit` + subtle `paper_slide` + swelling orchestral chord.

### Template 4: `CinemaBlackQuoteOrChapterCard` (Epigraph & Act Divider)
- **When to use**: Opening epigraph (`"NOW I AM BECOME DEATH..."`, `"THE RISE OF POWERFUL AI..."`) or major act break (`THE HARDEST TASK`, `SEPTEMBER, 1948`).
- **Layout**:
  - *Black Void Variant*: Pure `#000000` background; crisp tracked uppercase English (`44px`, `letter-spacing: 0.22em`) or quote centered at `(50%, 50%)` with subtle warm ember/dust drift.
  - *Vertical Paper-Tear Date Variant*: Pure `#000000` split vertically down center (`x=50%`) by a jagged white paper-tear crack with bold crimson month + white year (`SEPTEMBER, 1948`) dead-center.
- **Camera**: Slow push `1.00 -> 1.04` (`3.5s`).
- **Sound**: Complete music drop (`0.5s`) -> resonant `sub_boom` + sparse eerie piano note.

### Template 5: `PoeticDimmedFootageBanglaLine` (Emotional Narrative Beat)
- **When to use**: Emotional or philosophical turning points ("চিজ স্যান্ডউইচ, একটা আপেল, এক টুকরো কেক", "বুনতে লাগলেন ভবিষ্যৎ দুনিয়া কাঁপানো এক উপন্যাসের জাল", "আমি কাঁদতে কাঁদতে ক্লান্ত।").
- **Layout**: Archival monochrome/sepia footage dims smoothly to `35%` brightness (`0.4s` scrim fade). Centered crisp white Bangla text (`42px`, `Hind Siliguri` Bold or `Tiro Bangla`, max 1–3 short lines) reveals word-by-word or soft blur-fade at `(50%, 50%)`. Optional signature finish: footage fades completely to `#000000` leaving the white text hanging alone for `1.0s` before cutting.
- **Camera**: Slow push `1.00 -> 1.05`.
- **Sound**: Minimal solo piano or warm sustained cello pad; narrator drops slightly quieter and more intimate.

### Template 6: `WhitePaperAuthorQuoteCard` (Crumpled Paper + Portrait + Dark Plaque)
- **When to use**: Quoting a famous author, thinker, or critic (`D.H. LAWRENCE`, `George Orwell`).
- **Layout**: Full-bleed crisp crumpled off-white archival paper (`#ECEDEB`). Monochrome cutout portrait anchored right (`x = 70%–96%`, bottom-aligned). Centered-left sits a sleek dark charcoal horizontal nameplate bar (`#2B3136`, white tracked uppercase name + tiny role subtitle) with a refined thin serif quote animating cleanly above it. *(Alternative minimalist variant: light grey paper with vertical fold crease and centered typewriter quote where keywords are bold `#181614` and filler words muted grey `#777777`.)*
- **Camera**: Gentle push `1.00 -> 1.05` (`4.5s`).
- **Sound**: Soft `paper_rustle` + gentle piano arpeggio.

### Template 7: `TypewriterMacroAndStampRejection` (Manuscript + Red Rubber Stamp)
- **When to use**: Writing a book/treaty/manifesto, censorship, rejection, or declassification (`Animal Farm` rejected by `Faber & Faber`).
- **Layout**:
  - *Part A (Typewriter Macro)*: Vintage mechanical typewriter platen fills bottom `42%` of frame; cream paper sheet scrolls up as crisp monospace ink letters type across line-by-line (`0.05s/char`).
  - *Part B (Graph-Paper Stamp)*: Cream squared graph paper (`#E6E2CE`) with cutout author seated at typewriter on left (`x=5%–42%`) and stacked manuscript pages fanning out on right (`x=58%–88%`). A foreground hand silhouette slams a weathered crimson `REJECTED` / `CLASSIFIED` rubber stamp onto the top sheet (`scale 1.6 -> 1.0`, `0.18s`), then camera zooms tightly onto the publisher/institution emblem in center.
- **Camera**: Tight macro push during typing; `±4px` micro-shake (`4 frames`) on stamp impact.
- **Sound**: Crisp `typewriter_keys` + `carriage_ding` + heavy `rubber_stamp_thud`.

### Template 8: `MedicalOrCrisisPortraitOverlay` (ECG Pulse + Halftone Backdrop)
- **When to use**: Illness, psychological crisis, assassination, or systemic collapse (`TUBERCULOSIS`, `ASSASSINATED`).
- **Layout**: Centered B&W portrait cutout on light grey/paper canvas. Behind the head: subtle giant halftone texture (e.g., X-ray lungs or cracked glass) + wide-tracked crimson uppercase keyword (`T U B E R C U L O S I S`) + animated crimson ECG heartbeat line (`stroke-dashoffset`) drawing horizontally across center (`y = 50%`) — OR animated crimson ink brush drips pouring downward over `ASSASSINATED`!
- **Camera**: Subtle tense zoom `1.00 -> 1.08` (`3.5s`).
- **Sound**: Slow `heartbeat_monitor_beep` or taut cello tremolo + wet `brush_stroke` / `glass_crack` SFX.

### Template 9: `MahoganyDeskDocumentReveal` (Dark Wood + Torn Date Strip + 3D Bangla Title)
- **When to use**: Grounding an investigation in a landmark paper, treaty, or policy (`1965`, `১২ ডিসেম্বর ১৯৯৬`).
- **Layout**: Dark mahogany wood desk tilted in subtle 3D perspective (`rotateX(10deg)`). Official cream paper sheet enters right (`x=55%–90%`) with torn cream date strip (`1965`) pinned at top-left. Bold white/gold Bangla title lies flat on the left wooden desk plane (`x=12%–45%`), with optional blurred archival silhouette cutout gliding across foreground right.
- **Camera**: Smooth sweeping `desk3DSweep` (`6–9s`).
- **Sound**: `paper_slide_on_wood` + `tape_stick` + subtle fountain pen tap.

### Template 10: `SpotlightIntelligenceMemoScan` (Dimmed Document + Bright Clause Box)
- **When to use**: Citing a smoking-gun sentence from a declassified intelligence report, court order, or newspaper (`'Verzeiflungs' weapon.`, `Delhi mum`, `419 Customer Accounts`).
- **Layout**: Macro close-up of real typewritten memo or newsprint clipping angled slightly (`-3° to +4°`). Surrounding page smoothly darkens to `42%` brightness (`0.45s`) while a crisp illuminated horizontal spotlight box (or translucent yellow `#E6B82E` / crimson `#B52323` highlighter sweep) isolates the exact key phrase!
- **Camera**: Smooth slow zoom (`1.00 -> 1.18`, `4.5s`) tracking into the highlighted line.
- **Sound**: Crisp `marker_sweep` or `low_spotlight_hum` + subtle `paper_rustle`.

### Template 11: `CorkboardPinAndStringWeb` (Multi-Clue Investigative Board)
- **When to use**: Linking 4–6 news reports, dates, countries, or suspects into one visual network.
- **Layout**: Full-bleed dark corkboard (`#342214`). Central document/photo pinned with red pushpin (`#C82323`). Surrounding newspaper clippings, Polaroids, and mini maps pinned radially; animated taut red strings (`stroke-dashoffset`, `0.45s`) connect clues.
- **Camera**: Tight (`2.1x`) on clue 1 -> glides along red string to clue 2 & 3 -> pulls wide (`1.0x`) to reveal full conspiracy board.
- **Sound**: Sharp `pushpin_click` + taut `string_whoosh` + investigative clockwork tick.

### Template 12: `ParchmentEditorialVectorMap` (Map Mode A — Clean Cream Atlas)
- **When to use**: Clear geopolitical migration, trade, military, or diplomatic routes across multiple countries (`Libya -> Sudan -> Eritrea -> Mediterranean`).
- **Layout**: Full-bleed clean parchment-cream vector map (`#F2ECE0` land, `#3A6680` slate-blue sea, thin grey borders) built from real `d3-geo` Natural Earth data. Key countries labeled in crisp **black rectangular uppercase plaques (`LIBYA`)**; curved **crimson ribbon arrows (`#A82020`)** animate along paths; top-down cutout airplane flies directly across the lens (`1.2s` fast pass with subtle shadow); concentric crimson radar circles pulse along coastal launch points.
- **Camera**: Smooth 2D pan-and-zoom flight (`1.2s–2.0s` ease-in-out) following route direction.
- **Sound**: `jet_flyby_whoosh` + soft `radar_ping` + investigative strings.

### Template 13: `GhostMapOverArchivalFootage` (Map Mode B — Translucent Glowing Route Over Live Video)
- **When to use**: Connecting a geographic journey directly to the human reality on the ground/sea (`Sabratha -> Catania` across dark migrant boat footage).
- **Layout**: Pre-treated dark moody real footage fills frame (`brightness 0.65`). Layered directly on top: razor-thin glowing golden-cream GeoJSON coastlines (`#F5E8C8`, `2px`), translucent crimson pulsing origin & destination circles (`Sabratha`, `Catania`), and an animated dotted crimson route (`#D92929`) with crisp serif annotations (`Rescue Launch`, `Final Destination`).
- **Camera**: Slow push-in (`1.00 -> 1.25` over `6s`) locking onto destination circle while live footage continues moving underneath!
- **Sound**: Ambient ocean/engine rumble beneath somber cello score + subtle `sonar_tick`.

### Template 14: `Tabletop3DDioramaMap` (Map Mode C — Matte Miniature Relief Model)
- **When to use**: Physical rivers, barrages, dams, mountain corridors, or border chokepoints (`ফারাক্কা`, `৫৪টি অভিন্ন নদী`).
- **Layout**: Dark mahogany desk holding a matte architectural scale model: terraced brown/snow-capped cardboard hills (`#4A311E` / `#D4D6D4`), matte forest-green land (`#265938`), recessed cyan glass river channel (`#0D788C`), miniature white 3D barrage & pins popping up sequentially, white folded paper tent labels (`ফারাক্কা`, `পদ্মা`), and `প্রতীকী মডেল` tag top-left (`4%, 5%`).
- **Camera**: `35°–45°` tabletop tracking glide (`5–8s`).
- **Sound**: Soft wooden `block_tick` on miniature markers + ambient river breeze.

### Template 15: `TopDownWorkspaceBlueprint` (Overhead Researcher Desk + Taped Canvas)
- **When to use**: Explaining technical, scientific, financial, or strategic systems (`AlphaFold`, financial ledgers, treaty architecture).
- **Layout**: Pure `90°` overhead weathered dark wood desk framed around outer edges by notebooks, fountain pen, glasses, inkwell, and laptop. Center (`x=20%–80%, y=22%–84%`) holds a curled-corner dark drafting sheet taped down with 4 cream masking-tape strips where clean animated diagrams play.
- **Camera**: Starts wide (`1.0x`) -> smooth overhead crane dive (`1.0x -> 1.68x`, `2.2s`) into the taped center canvas.
- **Sound**: Subtle `desk_whoosh` + clean analytical synth pulse.

### Template 16: `WhitePaperDocumentFanAndConceptTitle` (Official Trio Fan-Out + Bold Concept)
- **When to use**: Legal policies, multiple official decrees, or coining a core analytical concept (`MIGRATION IDEALISM PARADOX`).
- **Layout**:
  - *Document Fan*: Crisp light grey-white paper (`#ECEDEB`). 3 realistic stamped legal documents drop stacked in center (`0.35s` stagger) and slide outward horizontally into a balanced 3-up row (`x=22%, 50%, 78%`).
  - *Concept Card*: Clean cut to textured `#D8DADB` paper with giant ultra-tight black geometric uppercase concept title (`MIGRATION IDEALISM PARADOX`, `64px`, `letter-spacing: -0.04em`) dead-center, followed optionally by a stop-motion radial photo collage (e.g., fanning currency notes).
- **Camera**: Crisp gentle drift `1.00 -> 1.04`.
- **Sound**: Crisp `paper_stack_shuffle` (3x) -> clean muted `thud` on concept title.

### Template 17: `TornPhotoCollageAndFloatingFlythrough` (Memory Wall & 3D Rack-Focus Cards)
- **When to use**: Summarizing decades of history or introducing 2–4 parallel methods/cases (`X-RAY CRYSTALLOGRAPHY`, `CRYO-ELECTRON MICROSCOPY`, political timeline wall).
- **Layout**:
  - *Memory Wall*: Starts tight (`2.4x`) on one archival photo -> pulls smoothly back (`5.5s`) revealing 8–12 overlapping torn-edge sepia photos pinned on a dark wall.
  - *3D Rack-Focus Flythrough*: Evidence photo plates angled `±8°` in Z-space glide past camera; outgoing card blurs (`blur 0 -> 14px`) as incoming card snaps sharp (`blur 12px -> 0px`).
- **Camera**: Smooth `5.5s` pull-back or `3.0s` Z-axis cinema dolly.
- **Sound**: Building string ostinato + `slr_shutter` clicks + velvety `low_whoosh`.

### Template 18: `ThreeCardTabletopSummaryAndOutro` (Closing Synthesis & Minimal Credits)
- **When to use**: Final `25–45 seconds` synthesizing the 3 core takeaways and closing gracefully.
- **Layout**: Three aged cream summary cards (`width 23%` each) slide smoothly side-by-side onto dark mahogany desk (`x=22%, 50%, 78%`) with bold charcoal Bangla headings. Dissolve (`0.9s`) into poetic callback shot (opening motif or miniature question card) -> distressed cream closing Bangla phrase -> fade to pure `#000000` (`1.2s`) -> quiet serif end credits (`#E5D9BC`).
- **Camera**: Dignified slow pull-back (`1.04 -> 1.00`, `5.0s`).
- **Sound**: Solo piano/cello resolving motif fading smoothly over `2.5s` reverb tail.

---

## 7. Camera Presets

| Preset Name | Scale / Z-Move | Rotation / Pan | Duration | Easing | Trigger |
|---|---|---|---|---|---|
| `cinematicSlowPush` | `1.00 -> 1.07` | `0°` | `4.5s – 8.0s` | `linear` / `ease-out` | Archival footage, chapter cards, portrait holds |
| `crtScreenDive` | `1.00 -> 2.15` | Center on TV screen | `5.0s – 6.5s` | `power2.in` | Entering story through vintage CRT opening |
| `depthParallaxDrift` | BG `1.00->1.04`, Subject `1.00->1.09` | Subtle `x ±2%` | `3.5s – 5.0s` | `power1.out` | Depth-masked portrait hero reveals |
| `desk3DSweep` | `1.05 -> 1.18` | `rotateX(10deg)`, `panX ±12%` | `6.0s – 9.0s` | `power2.inOut` | Mahogany desk documents & Bangla 3D titles |
| `corkboardClueHop` | `2.10 -> 1.60 -> 2.10` | Follow red yarn `(x1,y1)->(x2,y2)` | `1.4s – 2.0s` | `power3.inOut` | Jumping between pinned clues |
| `overheadDeskDive` | `1.00 -> 1.68` | Center on taped blueprint | `2.0s – 2.5s` | `power2.inOut` | Diving into top-down technical workspace |
| `rackFocusDolly` | `0.92 -> 1.06` | `panX -15%`, `blur(12->0px)` | `1.8s – 2.6s` | `power2.out` | 3D Z-space evidence card flythrough |
| `stampImpactShake` | `1.00` | `±4px` damped jitter | `0.16s` (4 frames) | Exponential decay | Red `REJECTED` stamp slam or glass crack ONLY |

---

## 8. Animation Presets (GSAP Paused Timeline — HyperFrames Safe)

| Preset Name | Target Element | GSAP Motion Profile | Duration | Feel |
|---|---|---|---|---|
| `paperSlideLand` | Document, clipping, or summary card | `y: +90 -> 0`, `rotation: ±4 -> final`, `autoAlpha: 0 -> 1` | `0.55s` (13 frames) | Smooth physical friction (`power3.out`), zero cartoon bounce |
| `portraitCutoutRise` | Depth-masked historical figure | `y: +45 -> 0`, `autoAlpha: 0 -> 1` over giant title | `0.50s` (12 frames) | Weighty `power3.out` |
| `highlighterSweep` | Yellow/crimson marker overlay | `scaleX: 0 -> 1`, `transformOrigin: "left center"` | `0.55s – 0.85s` | Organic hand-drawn `power2.out` |
| `memoSpotlightDim` | Surrounding document scrim | Outer mask `autoAlpha: 0 -> 0.58`, spotlight rect crisp | `0.45s` (11 frames) | Surgical investigative focus |
| `typewriterCharReveal` | Monospace quote line | Stepped `clipPath` / char stagger (`0.05s` per char) | `1.5s – 3.5s` | Crisp mechanical stepped cadence |
| `ecgOrStringDraw` | Red yarn, ECG pulse, or map route | SVG `strokeDashoffset: length -> 0` | `0.50s – 1.20s` | Taut `power2.inOut` |
| `stampSlam` | Crimson `REJECTED` / `CLASSIFIED` stamp | `scale: 1.75 -> 1.0`, `autoAlpha: 0 -> 1`, `rotation: -10` | `0.18s` (4 frames) | Hard mechanical landing + `stampImpactShake` |
| `poeticLineFade` | Centered white Bangla beat text | `autoAlpha: 0 -> 1`, subtle `y: +10 -> 0` | `0.45s` (11 frames) | Quiet, dignified `power2.out` |
| `documentFanOut` | 3 stacked legal sheets | Center stack -> `x: -34%, 0%, +34%` (`stagger: 0.12s`) | `0.60s` (14 frames) | Clean editorial spread (`power3.out`) |
| `calendarPageCurl` | Desk calendar sheet | 3D `rotationX: 0 -> -180` around top hinge | `0.38s` (9 frames) | Crisp tactile flip |

---

## 9. Transition Presets

| Preset Name | Type | Duration | Frequency | Paired SFX |
|---|---|---|---|---|
| `filmBurnFlash16mm` | Warm overexposed white/amber 16mm film-leader light leak flash (additive `screen` blend) | `0.35s – 0.50s` | Signature energetic transition (`~25%`) | `projector_burn_whoosh` + `shutter_click` |
| `warmCrossDissolve` | Smooth opacity crossfade (`0.6s–0.9s`) | `0.75s` | Primary calm transition (`~35%`) | Continuous ambient score |
| `dipToCinemaBlack` | Fade to `#000000` (`0.4s`), hold (`0.3s`), chapter/quote card or new act | `1.0s` | Every major act break (`4–8` times per video) | `sub_drop` or deliberate silence |
| `spatialDeskPan` | Camera glides continuously across desk/corkboard/map to next element (no cut) | `1.4s – 2.2s` | Inside desk & map sequences (`~25%`) | Soft `low_whoosh` + `paper_slide` |
| `foregroundSilhouetteWipe` | Out-of-focus foreground silhouette/airplane/card crosses lens concealing cut | `0.45s` | 3D collages & map flights (`~10%`) | `cinematic_whoosh_deep` |
| `beatMatchedHardCut` | Exact frame cut on music transient | `0.0s` | Cold-open montages (`~5%`) | Percussive orchestral hit or `film_splice` |

---

## 10. Typography & Caption Rules

1. **NO Continuous Subtitles**: Never place a continuous word-by-word or line-by-line SRT subtitle track along the bottom of the screen (sole exception: short translation strictly inside a vintage CRT TV screen).
2. **Five Distinct Typographic Voices**:
   - **Depth-Masked Hero Poster (English or Bangla)**: `Anton` / `Montserrat Black` (`176px`, white `#FFFFFF`, placed *behind* cutout portrait).
   - **Distressed Print-Ink Bangla Impact**: `Hind Siliguri` ExtraBold (`112px`, warm cream `#EDE5D2` with subtle ink-distress alpha mask over dimmed footage or 3D desk).
   - **Poetic Centered Bangla Beat Line**: `Hind Siliguri` Bold or `Tiro Bangla` (`42px`, crisp `#F7F5F0`, `1–3` short lines dead-center over `35%` dimmed monochrome footage).
   - **Minimalist Black Chapter & Concept Titles**: `Space Grotesk` (`44px`, tracked `0.22em` on `#000000`) OR tight bold `Montserrat` (`64px`, `-0.04em` tracking on `#D8DADB` paper).
   - **Editorial Lower-Third & Credits**: Clean uppercase `Montserrat` (`26px` name + `18px` role) at `(18%, 84%)`; discreet `20px` `#B8AFA0` source credit at `(4%, 93%)` and `প্রতীকী মডেল` at `(4%, 5%)`.
3. **Handwritten Bangla Accent (Occasional)**: For stark emotional negations on crumpled white paper (`না, শৈল্পিক, সাংস্কৃতিক কিংবা ঐতিহাসিক সম্পর্ক না।`), use an authentic brush/calligraphic Bangla font or pre-rendered ink PNG stroke revealing left-to-right.
4. **Unicode Integrity**: Always verify proper Bangla OpenType conjuncts (`যুক্তবর্ণ`) and vowel signs (`কার`) using local bundled fonts in `assets/fonts/`.

---

## 11. Sound Map & Music Rules

### Music Architecture (3-Mood Theatrical Score)
- **Act 1 / Mystery & Cold Open (`70–95 BPM`)**: Deep cello/synth drone -> builds into driving staccato orchestral strings during beat-synced opening montage -> drops completely to silence on main title question.
- **Investigation / Analysis (`85–105 BPM`)**: Pulsing muted cello, sparse minimal piano arpeggios, soft clockwork ticking percussion—cerebral, sleek, never comedic.
- **Emotional Peak / Tragedy / Outro (`60–80 BPM`)**: Solo warm violin/cello melody with spacious reverb, resolving gently on solo piano.

### Tactile Foley & Cinema SFX Map
| Visual Trigger | Exact SFX Type | Mix Level vs VO |
|---|---|---|
| 16mm white film-burn transition | `film_burn_whoosh` + crisp `projector_click` | `-9 dB` |
| Paper / document / summary card slides onto desk | Dry `paper_slide_on_wood` | `-12 dB` |
| 3 documents fan out on white paper | Rapid 3-beat `paper_shuffle` | `-11 dB` |
| Typewriter macro line types | Crisp `vintage_typewriter_clack` + `bell_ding` | `-11 dB` |
| Red `REJECTED` / `CLASSIFIED` stamp slams | Heavy dry `rubber_stamp_thud` | `-7 dB` |
| Red pushpin pins a clue / string draws | Metallic `pushpin_click` + `string_pull` | `-10 dB` |
| Highlighter sweeps across newspaper | Felt-tip `marker_sweep` | `-11 dB` |
| Depth-masked portrait / black chapter card | Deep theatrical `sub_boom` | `-8 dB` |
| Cutout airplane flies over parchment map | Filtered `jet_pass_whoosh` | `-11 dB` |
| Cracked glass / crimson assassination reveal | Sharp `glass_fracture` + low `stinger` | `-8 dB` |
| Vintage CRT TV static open | `crt_static_click` + brief hum | `-13 dB` |

---

## 12. Pacing & Full Video Skeleton (`8:00 – 18:00` Standard Episode)

- **Cold Open Pace (`0:00 – 0:45`)**: Dynamic cuts every `0.6s – 2.2s`, switching from CRT/epigraph stillness into an intense beat-synced audiovisual overture.
- **Main Documentary Pace**: `3.5s – 6.5s` average shot length; alternate dark cinema/desk acts with crisp off-white paper/map acts every `45–90 seconds` to reset visual freshness and prevent viewer fatigue!
- **Narration Speed**: `115 – 135 WPM` in rich, calm, unhurried Bangla (`~1,000 – 1,800` words per `10–14 min` episode).

### 5-Act Prestige Documentary Skeleton
| Phase | Share | Visual Pattern | Audio Behavior |
|---|---|---|---|
| **Act 1: Epigraph / CRT Hook & Montage** | `0% – 10%` | `CRTStaticColdOpenDive` or `CinemaBlackQuoteOrChapterCard` -> `RhythmicArchivalHookMontage` -> `DepthMaskedPortraitHero` | Rising orchestral overture -> dramatic drop to silence |
| **Act 2: Origin & Paper Trail** | `10% – 30%` | `MahoganyDeskDocumentReveal` -> `TypewriterMacroAndStampRejection` / `WhitePaperAuthorQuoteCard` -> `ParchmentEditorialVectorMap` | Tactile paper/typewriter foley + curious minimal piano |
| **Act 3: The Investigation & Human Reality** | `30% – 60%` | `CorkboardPinAndStringWeb` -> `SpotlightIntelligenceMemoScan` -> `GhostMapOverArchivalFootage` -> `TopDownWorkspaceBlueprint` -> `WhitePaperDocumentFanAndConceptTitle` | Clockwork investigative strings + crisp pin/marker/shutter foley |
| **Act 4: Crisis, Turning Point & Gravity** | `60% – 85%` | `CinemaBlackQuoteOrChapterCard` (`THE HARDEST TASK`) -> `MedicalOrCrisisPortraitOverlay` -> `Tabletop3DDioramaMap` -> `PoeticDimmedFootageBanglaLine` | Deep cello/brass gravity + strategic `1.0s` silences |
| **Act 5: Synthesis & Resonant Closing** | `85% – 100%` | `ThreeCardTabletopSummaryAndOutro` -> `TornPhotoCollageAndFloatingFlythrough` callback -> pure `#000000` + serif credits | Warm resolving piano/violin fading cleanly into silence |

---

## 13. Visual Subject Bible & 3-Mode Map Bible

### A. Subject & Portrait Treatment (Zero Cartoons!)
- **NEVER** uses cartoon characters, chibi figures, or Country Faces with eyes.
- Real historical/political/scientific subjects appear in **3 signature editorial treatments**:
  1. **High-Contrast Monochrome/Sepia Cutout Portraits**: Crisp masked head-and-shoulders or waist-up figures layered *over* giant poster typography with offset charcoal drop silhouette (`-14px 8px 18px rgba(0,0,0,0.65)`).
  2. **Framed Polaroids & Newspaper Prints**: Aged prints with subtle paper border or torn edge pinned on corkboard/desk.
  3. **Foreground Parallax Rear-Silhouettes**: Warm rim-lit archival researcher figures moving across foreground lens with shallow DoF blur.

### B. 3-Mode Editorial Map Bible (Real Geographic Data Only)
Always derive coastlines, borders, and rivers from real geographic datasets (`d3-geo` + Natural Earth 10m / `world-atlas` stored locally in `assets/geo/`). Never draw borders freehand.
1. **Mode A — Cream Parchment Editorial Vector Map**: Land `#F2ECE0`, sea `#3A6680`, subtle `#C8C0B0` borders, crisp black rectangular country labels (`LIBYA` in tracked white uppercase), curved crimson ribbon arrows (`#A82020`), top-down airplane cutout, concentric crimson radar dots.
2. **Mode B — Translucent Ghost-Map Over Live Footage**: Glowing thin golden-cream coastlines (`#F5E8C8`, `2px`), translucent crimson origin/destination circles (`rgba(217,41,41,0.45)` fill + `#FFFFFF` pin dot), animated dotted red trajectory (`#D92929`) overlaid directly atop dark pre-treated real footage.
3. **Mode C — Dark Engraved Desk Map & 3D Tabletop Miniature Diorama**: Matte cardboard/clay terraced hills (`#4A311E` + `#D4D6D4` snow), matte forest green (`#265938`), recessed cyan river channel (`#0D788C`), miniature white structures & folded paper tent labels viewed from `35°–45°` under warm spotlight.

---

## 14. THINGS THIS STYLE NEVER DOES (Strict NEVER List)

1. **NEVER use cartoon characters, chibi mascots, or anthropomorphic Country Faces with eyes/mouths.**
2. **NEVER render continuous word-by-word or line-by-line SRT subtitles** along the bottom of the screen (except brief translations strictly inside a vintage CRT TV bezel).
3. **NEVER use bright neon YouTube-Shorts colors, candy gradients, or bouncy `10%+` cartoon pop overshoots.**
4. **NEVER add comic speech bubbles, emojis, progress bars, chapter tabs, or frosted glassmorphism SaaS cards.**
5. **NEVER paste raw un-graded bright modern stock footage**—every clip must be pre-treated via `npx hyperframes media-treatment` into warm amber-teal or crisp B&W cinema grade with subtle grain.
6. **NEVER apply CSS `filter` directly to `<video>` elements** (violates HyperFrames contract; always use `media-treatment`).
7. **NEVER use comedic pizzicato music, cartoon boings, or playful slapstick SFX.**
8. **NEVER stay trapped in one flat visual look for 3+ minutes straight**—always alternate between dark studio/archival cinema and crisp off-white paper/map sequences.
9. **NEVER use hyperactive 0.8-second TikTok jump-cuts outside an intentional beat-synced cold open.**
10. **NEVER use clean sterile white PowerPoint charts or default browser fonts.**
11. **NEVER show a talking-head webcam presenter** interrupting the documentary world.
12. **NEVER cover a historical cutout subject's face with giant text**—giant poster typography always sits *behind* the cutout subject via clean `z-index` depth masking.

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

Inspect rendered stills from every act and score each category `1–10` against the reference frames. **Anything under 8 MUST be fixed or honestly reported.**

| Category | Verification Criteria | Target | Score (1–10) |
|---|---|---|---|
| **Portraits & Depth Masking** | Zero cartoons; crisp monochrome/sepia cutouts layered cleanly *over* giant poster typography with offset drop silhouette; authentic Polaroids/silhouettes | `>= 8` | `/10` |
| **Color & Dual Polarity** | Rich mahogany/corkboard/cinema-black acts balanced by crisp off-white crumpled/graph paper acts; warm amber-teal & B&W archival grade via `media-treatment`; subtle `5%` 35mm grain | `>= 8` | `/10` |
| **Layout & Composition** | Clean 16:9 safe zones, asymmetric desk balance, crisp 3-up document fan-outs, discreet top-left/bottom-left credits, zero HUD/card clutter | `>= 8` | `/10` |
| **Typography & Paper Craft** | Perfect Bangla Unicode conjuncts via local `assets/fonts/`, centered poetic dimmed-footage beat lines, realistic document spotlights & highlighters, zero continuous SRT captions | `>= 8` | `/10` |
| **Camera & 3-Mode Maps** | Authentic `24fps` cadence, smooth `5–8s` cinema pushes, believable Z-space parallax, real GeoJSON maps (parchment / ghost-overlay / 3D diorama) | `>= 8` | `/10` |
| **Motion & Transitions** | Physical friction paper landings (zero cartoon bounce), crisp 16mm white film-burns, typewriter/stamp/highlighter sync, exact SRT timing | `>= 8` | `/10` |
| **Sound & Mix** | Master `-14.5 to -16.9 LUFS`, wide theatrical LRA (`4.5–14 LU`), orchestral cello/piano score ducked smoothly under calm `115–135 WPM` VO, crisp tactile foley & strategic silences | `>= 8` | `/10` |
