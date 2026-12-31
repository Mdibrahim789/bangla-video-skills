---
name: bangla-cinematic-desk-documentary
description: Use when given a voiceover and SRT to build a video in this style.
---

# Bangla Cinematic Tactile-Desk & 3D Collage Documentary — Production Skill

## 1. Style Summary & 5 Recognisable Traits

This production system builds prestige **16:9 widescreen (1920×1080 @ 24fps) Bangla investigative documentaries** in the tactile dark-desk / 3D archival collage / editorial miniature style. Rather than flat motion-graphics slides or cartoon explainers, every scene feels shot by a cinema camera gliding over a dimly lit investigator's wooden desk, corkboard evidence wall, miniature tabletop relief model, or warm desaturated archival reel—combining physical paper craft, shallow depth-of-field parallax, textured print ink typography, and theatrical orchestral sound design.

### The 5 Signature Traits
1. **Warm-Lit Dark Mahogany Desk & Corkboard World**: Rich dark wood (`#2E1B0F` / `#3D2414`) and textured brown corkboard (`#342214`) lit by a warm amber overhead key light (`#E8B56B`) falling off into deep atmospheric shadows (`#0C0806`), with `4–6%` subtle 35mm film grain and gentle lens vignette.
2. **Physical Paper Evidence, Masking Tape, Red Pushpins & Animated Highlighters**: Cream/aged paper documents (`#ECE5D5`), torn paper date strips (`1965`, `১৭ ডিসেম্বর`), newspaper clippings, Polaroid archival photos, glossy red pushpins (`#C82323`), red evidence strings, and translucent yellow (`#E6B82E`) or crimson (`#B52323`) marker highlighters animating word-by-word across key quotes.
3. **3D Z-Space Camera Parallax & Shallow Depth-of-Field**: Smooth `24fps` 3D dolly/pan glides over layered Z-depth planes—blurred archival cutouts sliding in foreground, crisp mid-ground documents lying in 3D perspective on the desk, and softly defocused workspace props (notebooks, glasses, inkwell, vintage CRT monitor, brass padlock, fountain pen).
4. **Textured Print-Ink Bangla Display Typography & Minimalist Black Chapter Cards**: Heavy distressed off-white/cream Bangla typography (`#EDE5D2`) or warm gold accents (`#E6B33E`) placed directly on the desk in 3D perspective or centered over dimmed archival footage, contrasted against stark pure-black (`#000000`) chapter title cards with ultra-wide tracked clean sans headings (`THE HARDEST TASK`) and classic documentary quotes.
5. **Measured Authoritative Narration & Theatrical Tactile Soundscape**: Calm, weighty male Bangla documentary voiceover (`115–135 WPM`) over evolving orchestral cello/synth suspense beds (`65–95 BPM`), grounded by crisp physical foley (**paper rustle, tape tear, pushpin click, highlighter sweep, pen scratch, calendar flip, sub-bass riser & boom**).

---

## 2. Required Inputs

Collect all 5 inputs before building any sequence:
1. **Voiceover Audio (`.mp3` or `.wav`)**: Clean studio Bangla documentary narration (48 kHz, mastered to `-14.5 to -16.5 LUFS`).
2. **Timed Subtitle File (`.srt`)**: Exact phrase timestamps for syncing scene transitions, highlighter strokes, paper arrivals, chapter cards, and selective display typography (never rendered as continuous bottom subtitles).
3. **This Skill File (`SKILL.md`)**: Authoritative spec for color palette, 16:9 safe zones, 12 scene templates, camera/animation presets, and QA scoring.
4. **Reference Frames (`12` PNG/JPG stills)**: Ground-truth visual benchmark for lighting mood, wood/cork texture warmth, paper shadows, and font distress.
5. **Generated & Prepared Assets**: Wood desk & corkboard textures, paper/tape/pin/calendar/CRT/diorama props from `asset-pack.md`, archival public-domain photos/clips (color-graded warm sepia), and real GeoJSON/topographic data for tabletop map models.

---

## 3. Output Specification, HyperFrames Engine & Audio Mix Levels

### HyperFrames Composition Contract (Mandatory)
- **Engine**: Build with **HyperFrames** (`index.html` root composition + one scene per sub-composition under `compositions/scene-*.html` + `assets/` for images, archival clips, fonts, and audio). Read `/hyperframes`, `/hyperframes-core`, `/hyperframes-animation`, `/hyperframes-audio`, and `/media-use` before building.
- **Deterministic Paused Timeline**: Every scene builds one paused GSAP timeline registered via `window.__timelines["<data-composition-id>"] = tl`. Zero `Date.now()`, unseeded `Math.random()`, `repeat: -1`, network fetches, or CSS `transform` on GSAP-animated elements.
- **Media Treatment Rule (CRITICAL)**: Apply warm sepia archival grading, subtle 35mm film grain, and vignette on `<video>` footage via **`npx hyperframes media-treatment`** (`/media-use`), NEVER raw CSS filters on `<video>` elements.
- **Editable Markup & Local Fonts**: Every timed element uses `class="clip"`, `data-start`, `data-duration`, and a stable `id`. Bundle Bangla/English fonts (`Hind Siliguri`, `Tiro Bangla`, `Space Grotesk`, `Newsreader`) in `assets/fonts/` via `@font-face`.
- **Audio Elements**: Every `<audio>` has a unique `id`; keep sound on archival `<video>` clips with `data-has-audio="true"` (otherwise `muted`). Mix score + VO + foley using `<hf-audio-group>` / HyperFrames audio envelopes, never `.play()`/`.pause()`.
- **Verification Loop**: Run `npx hyperframes check --json`, `npx hyperframes snapshot --review`, and `npx hyperframes preview` before final `npx hyperframes render`.

### Video Output Spec
| Parameter | Specification |
|---|---|
| Resolution | `1920 × 1080` (16:9 Full HD; optional `2.0:1` cinematic letterbox framing with `60px` top/bottom black bars if matching Univisium feature-doc look) |
| Frame Rate | `24 fps` (cinematic film cadence — observed on feature documentary `24fps` and prestige long-form `24–25fps`) |
| Codec / Container | H.264 (`.mp4`), `yuv420p`, High Profile, CRF `17–18` (`12–18 Mbps`) |
| Typical Duration | `6:00 – 15:00` (standard long-form investigative episode; scales cleanly to `30–45 min` deep documentaries) |
| Color Space | Rec.709 sRGB with warm amber/dark-teal theatrical LUT curve |

### Audio Mix Spec (Measured Reference Range)
| Track / Target | Measured Level | Notes |
|---|---|---|
| Final Master Integrated Loudness | `-15.0 LUFS` (range `-14.2` to `-16.9 LUFS`) | Wider cinematic dynamic range than Shorts |
| Loudness Range (LRA) | `4.5 – 12.0 LU` | Allows quiet investigative whispers and dramatic orchestral peaks |
| True Peak Ceiling | `-1.2 dBFS` (`-3.1` to `-1.1 dBFS`) | Clean headroom, zero clipping |
| Primary Voiceover (VO) | `-15.0 LUFS` (`0 dB` reference) | Rich chest warmth (`140–220 Hz` gentle shelf), crisp intelligibility (`3 kHz`), high-pass `75 Hz` |
| Archival News / Interview Clips | `-18.0 to -20.0 LUFS` (`-3 to -5 dB` below VO) | Band-pass `300 Hz – 5 kHz` slight vintage/broadcast EQ when played inside CRT TV or montage |
| Orchestral / Synth Score (BGM) | `-22 to -26 dB` under VO; swells to `-12 dB` during chapter cards & cold-open montages | Evolving dark cello drones, pulsing minimal piano, muted brass swells |
| Tactile Foley & Transitions (SFX) | `-12 to -8 dB` below VO peaks | Organic physical foley (paper slide, tape rip, pin click, highlighter, shutter, sub-boom) |
| Dramatic Silences | `0.6s – 1.4s` complete music cut before chapter cards or chilling revelations | High impact; never fill every second with sound |

---

## 4. Design Tokens (TypeScript Theme Object)

```ts
export const theme = {
  canvas: {
    width: 1920,
    height: 1080,
    fps: 24,
  },
  colors: {
    // Desk, Corkboard & Studio Surfaces
    deskMahoganyDark: '#1E110A',     // Deep vignette wood perimeter
    deskMahoganyMid: '#361E11',      // Lit warm wood desk center
    deskMahoganyLight: '#5C351D',    // Warm tungsten highlight grain
    corkboardBase: '#342214',        // Textured dark investigative corkboard
    corkboardShadow: '#1D120A',      // Outer board vignette
    chapterBlack: '#000000',         // Pure cinema black for chapter/quote cards

    // Paper, Clippings & Archival Surfaces
    paperCream: '#ECE5D5',           // Official treaty / document sheet
    paperNewsprint: '#DFD7C4',       // Newspaper clipping & torn date strip
    paperAgedBrown: '#B59B76',       // Vintage folder / aged manifesto card
    tapeCream: '#E5D9BC',            // Masking tape strip (at 0.88 opacity)
    polaroidBorder: '#F2EDE2',       // Instant photo frame white

    // Accents, Pins, Highlighters & Ink
    inkCharcoal: '#1A1714',          // Printed text on paper documents
    pinCrimson: '#C82323',           // Glossy red pushpin & evidence string
    highlighterYellow: '#E6B82E',    // Translucent yellow marker (multiply/0.55)
    highlighterRed: '#B52323',       // Urgent red marker underline/highlight
    stampCrimson: '#B82921',         // Cancelled stamp / calendar date numeral
    goldAccent: '#E6B33E',           // Warm documentary Bangla highlight word
    textCream: '#EDE5D2',            // Primary distressed off-white Bangla title
    textPureWhite: '#F7F5F0',        // Clean black-card quote & chapter title
    textMutedMeta: '#B8AFA0',        // Bottom-left source credit / top-left tag

    // Tabletop 3D Diorama Map Palette
    dioramaLandGreen: '#265938',     // Matte clay-green focus country
    dioramaLandBrown: '#4A311E',     // Matte terraced cardboard hills/neighbor
    dioramaSnowCap: '#D4D6D4',       // Stepped matte Himalayan peak cap
    dioramaWaterCyan: '#0D788C',     // Recessed translucent teal/cyan river basin
    dioramaPropWhite: '#E6E3DC',     // Miniature 3D printed barrage/holder/signs

    // Archival Film Grade Overlay
    archivalSepiaTint: 'rgba(148, 114, 72, 0.24)',
    vignetteDark: 'rgba(8, 5, 3, 0.68)',
  },
  typography: {
    banglaDisplay: "'Hind Siliguri', 'Noto Serif Bengali', 'Anek Bangla', sans-serif",
    banglaEditorialSerif: "'Tiro Bangla', 'Noto Serif Bengali', serif",
    englishChapterSans: "'Space Grotesk', 'Michroma', 'Montserrat', sans-serif",
    englishDocSerif: "'Newsreader', 'Playfair Display', 'Times New Roman', serif",
    weights: {
      banglaHero: 800,
      banglaSub: 600,
      englishChapter: 500,
      metaCredit: 400,
    },
    sizesPx: {
      banglaHeroOnFootage: 112,      // 10.4% of 1080p (e.g., "অসম্ভব", "তিনটা চাবি")
      banglaDeskTitle: 74,           // 6.8% of 1080p (3D tilted desk headline)
      banglaSubline: 40,             // 3.7% of 1080p (supporting context line)
      englishChapterTitle: 44,       // 4.1% of 1080p (tracked 0.22em uppercase)
      englishQuote: 32,              // 3.0% of 1080p (centered on pure black)
      sourceAttribution: 20,         // 1.85% of 1080p (bottom-left / top-left tag)
    },
    textDistressOpacity: 0.92,
  },
  effects: {
    filmGrainOpacity: 0.05,          // Subtle 35mm cinema texture
    deskPaperShadow: '0 18px 36px rgba(0, 0, 0, 0.62), 0 4px 10px rgba(0, 0, 0, 0.45)',
    deskPropShadow: '0 24px 48px rgba(0, 0, 0, 0.72)',
    warmKeyLightRadial: 'radial-gradient(ellipse at 50% 42%, rgba(232,181,107,0.16) 0%, rgba(12,8,6,0.78) 100%)',
    archivalGradeSpec: 'Pre-treat footage via `npx hyperframes media-treatment` (warm sepia/amber desaturated grade, subtle 5% 35mm grain, dark vignette — never CSS filter on <video>)',
  },
} as const;
```

---

## 5. Layout, Safe Zones & Layer Order (% Coordinates)

All coordinates are percentages of the `1920 × 1080` widescreen canvas (`0%` = top/left edge, `100%` = bottom/right edge).

### Widescreen 16:9 Safe Zones
- **Title Safe Area**: `x = 8% – 92%, y = 10% – 90%`.
- **Top-Left Editorial Disclosure Tag**: `x = 4%, y = 5%` (`প্রতীকী মডেল` / `প্রতীকী দৃশ্য`, `20px`, `opacity 0.72`).
- **Bottom-Left Source Credit**: `x = 4%, y = 93%` (`পেট্রাপোল সীমান্ত, ডিসেম্বর ২০২৬ · ANI`, `20px`, `opacity 0.68`).
- **Desk Document Split Grid**:
  - Single feature document: centered `x = 52%–64%` with Bangla 3D perspective translation/headline on left `x = 12%–44%` (classic prestige documentary asymmetric balance).
  - Three-column summary cards (`তিন চাবি` / `তিন বিকল্প`): evenly spaced at `x = 22%`, `x = 50%`, `x = 78%`, `y = 50%`, each card width `~23%`, height `~64%`.
  - Top-down researcher desk frame: workspace clutter props occupy outer ring (`x < 20%`, `x > 80%`, `y < 18%`, `y > 85%`), leaving a clean central taped canvas (`x = 22%–78%, y = 20%–84%`).

### Strict Z-Index Layer Stack (Bottom to Top)
1. **Layer 0 — Studio Surface / Archival Footage**: Mahogany wood desk, dark corkboard, tabletop diorama map, pure `#000000` black void, or sepia-graded archival video clip.
2. **Layer 1 — Cast Ground Shadows & Contact AO**: Soft directional shadows anchored beneath every paper, Polaroid, miniature block, and desk object (`warm top-center light -> shadow falls subtly downward`).
3. **Layer 2 — Mid-Ground Physical Evidence & Models**: Research papers, newspaper clippings, Polaroid frames, calendar pads, red evidence strings, 3D miniature barrage/bars, CRT TV frame.
4. **Layer 3 — Surface Markings & Highlighters**: Translucent yellow/crimson highlighter sweeps, torn paper date strips (`1965`), red pushpins, masking tape pieces, 3D perspective Bangla text resting flat on the desk.
5. **Layer 4 — Foreground Parallax Cutouts & Props**: Silhouetted/archival foreground figures (`I.J. Good`, historians, soldiers), flying out-of-focus evidence cards passing near the lens, fountain pen or brass padlock.
6. **Layer 5 — Cinema Lighting & Atmosphere**: Warm overhead radial spotlight pool, gentle lens vignette, subtle floating warm dust particles (`opacity 0.15–0.25`), `5%` animated 35mm film grain overlay.
7. **Layer 6 — Editorial Display Titles & Source Credits**: Distressed cream Bangla impact titles over dimmed footage, black-card chapter headings, subtle top-left/bottom-left attribution text.

---

## 6. Scene Templates (12 Complete Templates)

### Template 1: `ColdOpenArchivalMontage` (0:00 – 0:25 Hook)
- **When to use**: Opening tension-building sequence introducing a real-world crisis, historical turning point, or mystery.
- **Layout**: Full-bleed warm desaturated archival footage (pre-treated via `npx hyperframes media-treatment`) cutting rhythmically every `1.5s–2.8s`, subtle bottom-left source tag (`x=4%, y=93%`). At peak hook phrase, footage dims `35%` via a dark overlay scrim and distressed cream Bangla headline (`112px`) appears dead-center (`x=50%, y=50%`) with upper/lower sub-lines (`আওয়ামী লীগ বলছে` / `২৮ ডিসেম্বর সকাল` / `দেশে ঢুকবেন...`).
- **Camera**: Slow continuous push-in `1.00 -> 1.08` per archival clip (`ease-out`).
- **Sound**: Atmospheric cello/drone swell + distant muted ambient news/street sound + sharp low `sub_boom` on title punch.

### Template 2: `CinemaBlackQuoteCard` (Epigraph / Chapter Interstitial)
- **When to use**: Opening philosophical/expert quote (`"THE RISE OF POWERFUL AI..." — STEPHEN HAWKING, 2016`) or major act break (`THE HARDEST TASK`, `CHAPTER 02`).
- **Layout**: Pure `#000000` background. Crisp white text centered at `(50%, 50%)`. For quotes: clean sans-serif uppercase with bold key phrases highlighted in full brightness (`opacity 1.0`) while surrounding words sit at `opacity 0.70`, attribution line below after `0.6s`. For chapter cards: ultra-wide letter-spacing (`0.24em`), subtle horizontal chromatic/blur resolve (`0.6s`).
- **Camera**: Imperceptible slow push `1.00 -> 1.04` over `4.0s`.
- **Sound**: Music drops to resonant ambient pad or brief silence + subtle `cinematic_hit` / `shimmer_whoosh`.

### Template 3: `MahoganyDeskDocumentReveal` (Archival Paper + Torn Date Tag + 3D Bangla Title)
- **When to use**: Anchoring a story to a specific historic document, treaty, research paper, or legal clause (`1965` paper, `১২ ডিসেম্বর ১৯৯৬` treaty).
- **Layout**: Dark mahogany wood desk tilted subtly (`rotateX(12deg) rotateZ(-4deg)`). Cream paper document slides/pans in on right (`x=55%–90%`) with a torn cream paper date badge (`1965`) pinned/taped at its top-left corner (`x=50%, y=24%`). As camera pans left, bold white/gold Bangla title lies flat in 3D desk perspective on the left (`x=12%–45%`). Optional dark archival cutout figure enters foreground right with shallow DoF blur.
- **Camera**: Slow sweeping 3D pan-and-dolly (`scale 1.0 -> 1.18`, smooth `panX` left-to-right over `6–9s`, `cubic-bezier(0.35, 0, 0.25, 1)`).
- **Sound**: Tactile `paper_slide` + `tape_stick` + subtle `fountain_pen_setdown` + investigative minimal piano bed.

### Template 4: `NewspaperHighlighterEvidence` (Press Clipping + Animated Marker Sweep)
- **When to use**: Proving facts with real headlines (`The Daily Star`, `প্রথম আলো`, `The Business Standard`, `ID Tech`).
- **Layout**: Crisp off-white newsprint clipping resting on mahogany desk or corkboard (`width 54%–68%`, centered slightly angled `-2° to +3°`). Translucent yellow (`#E6B82E`) or crimson (`#B52323`) highlighter bar sweeps left-to-right across the exact cited words (`0.65s`, `ease-out`). Optional Bangla summary headline lies below on the wood desk (`আপিল ও নতুন বিচার`).
- **Camera**: Smooth zoom-in (`1.00 -> 1.15` over `4.5s`) locking onto the highlighted clause.
- **Sound**: Crisp `marker_highlight_sweep` SFX synced exactly to bar growth + `paper_rustle` on entry.

### Template 5: `CorkboardPinAndStringWeb` (Multi-Clue Investigative Board)
- **When to use**: Connecting multiple countries, dates, news reports, bank hacks, or diplomatic statements into one system (`৫ দেশে হামলা`, `চুক্তি নবায়ন বিতর্ক`).
- **Layout**: Full-bleed dark corkboard (`#342214`). Central document/photo pinned with red pushpin (`x=50%, y=50%`). Surrounding 4–6 news clippings, mini map cutouts, and Polaroid photos pinned radially around it. Animated red yarn lines (`stroke-dashoffset`) draw outward from the center pin to each outer pin (`0.45s` per line).
- **Camera**: Starts tight (`scale 2.1`) on one clue -> smoothly flies along red string to the next clue -> pulls wide (`scale 1.0`) to reveal the entire conspiracy/connection web!
- **Sound**: Sharp `pushpin_click` + taut `string_whoosh` on every connection + ticking investigative percussion.

### Template 6: `TopDownWorkspaceBlueprint` (Overhead Researcher Desk + Taped Visual Canvas)
- **When to use**: Deep technical/scientific/geopolitical mechanism explanations (molecular model, strategic map blueprint, data architecture).
- **Layout**: Overhead `90°` wooden desk framed by tactile props on the edges (open anatomy/history notebooks bottom-left, wire-rim glasses & fountain pen left, open matte laptop top-right, inkwell & spiral notepad bottom-right). Center features a dark textured blueprint/diagram sheet (`x=20%–80%, y=22%–84%`) with curled corners held down by 4 cream masking-tape strips (`top, bottom, left, right`), inside which animated diagrams/maps play!
- **Camera**: Starts wide on desk (`1.0x`) -> smooth overhead crane push-in (`1.0x -> 1.65x`, `2.0s`) diving straight into the taped central visual!
- **Sound**: `desk_ambient_whoosh` + gentle `paper_tap` + subtle electronic/analytical synth arpeggio.

### Template 7: `Tabletop3DDioramaMap` (Miniature Terraced Relief & River/Border Model)
- **When to use**: Explaining physical geography, rivers, barrages, terrain corridors, or regional chokepoints without using flat cartoons.
- **Layout**: Matte miniature tabletop map resting on dark mahogany desk: stepped brown/snow-capped terrain blocks (`#4A311E` / `#D4D6D4`), matte forest-green country cutout (`#265938`), recessed translucent cyan river channels (`#0D788C`), miniature white 3D-printed structures (barrage, sluice gate, 54 river border markers popping up sequentially), and tiny white folded paper tent-cards (`ফারাক্কা`, `তিস্তা`, `কলকাতা`). Warm directional spotlight casts crisp long shadows across the model.
- **Camera**: Low-angle `35°–45°` tabletop tracking glide (`dolly + slight orbit feel` via 2.5D parallax layers over `5–8s`).
- **Sound**: Soft `wood_block_pop` as miniature markers appear + ambient water/wind bed + warm gold Bangla caption (`অভিন্ন নদী ৫৪টি`) resting in 3D perspective.

### Template 8: `TornPhotoCollageWall` (Zoom-Out Historical Memory Wall)
- **When to use**: Summarizing decades of history, a political career, or cascading events (`হাসিনা কি ফিরবেন?` collage wall).
- **Layout**: Starts full-frame on one desaturated archival photo (`scale 2.4`). Camera smoothly pulls back (`2.4 -> 1.0` over `5.5s`) revealing 8–12 torn-edge sepia/B&W historical photographs pinned in an overlapping dark studio wall around the center photo, with subtle depth separation and dim edge lighting.
- **Camera**: Continuous steady pull-back (`ease-out`, `5.5s`).
- **Sound**: Building orchestral string ostinato + subtle `camera_shutter` clicks as outer photos enter focus.

### Template 9: `VintageCRTBroadcastFrame` (Archival Speech / Tribunal Clip in Retro TV)
- **When to use**: Playing a real historical speech, news broadcast, or courtroom verdict (`ট্রাইব্যুনালের রায়`) while keeping the video cohesive with the dark studio aesthetic.
- **Layout**: Matte dark-grey vintage square CRT television sitting centered (`width 44%`, `x=50%, y=48%`) on a muted studio shelf flanked by a matte ceramic vase and vertical row of archival books. Video clip plays inside the curved CRT glass screen with subtle scanline reflection and white Bangla subtitle translation ONLY inside the TV screen, plus bottom-left source attribution.
- **Camera**: Slow push-in toward TV screen (`1.00 -> 1.16`, `5.0s`).
- **Sound**: `tv_static_click` on cut-in + slightly band-passed archival voice audio.

### Template 10: `CalendarAndTimelineFlip` (Rapid Year / Date Countdown or Matrix)
- **When to use**: Showing passage of decades (`২০২৬ -> ১৯৯৬`), countdowns (`১৬, ১৭ ডিসেম্বর`), or daily timelines (`17 Nov -> 16 Dec` crossed-out calendar wall grid).
- **Layout**:
  - *Flip variant*: Physical off-white tear-off desk calendar (`width 28%`) on dark wood; pages curl and flip smoothly revealing Bangla years/dates in crimson `#B82921`.
  - *Grid variant*: Grid of mini daily calendar cards pinned on dark corkboard; crimson diagonal X-strokes cross off days sequentially (`0.08s` stagger) until landing on the target date.
- **Camera**: Tight macro frame (`scale 1.05 -> 1.14`, `3.5s`).
- **Sound**: Crisp rhythmic `page_flip` or `red_pencil_cross` SFX synced to each card.

### Template 11: `FloatingEvidenceFlythrough` (3D Depth-of-Field Card Drift)
- **When to use**: Rapidly introducing 2–4 scientific/legal methods or parallel historical cases (`X-RAY CRYSTALLOGRAPHY`, `CRYO-ELECTRON MICROSCOPY`, past precedents).
- **Layout**: Dark moody grunge/sepia backdrop (`#1C140E`). Frameless dark-edged photo/evidence plates float in 3D space at slight `±8°` Y-axis angles with clean floating uppercase label tags beside them. As the camera glides laterally (`panX` / `dollyZ`), the outgoing card blurs into foreground bokeh (`blur 0 -> 14px`) while the incoming card snaps into razor-sharp focus (`blur 12px -> 0px`).
- **Camera**: Smooth lateral/Z-axis cinema dolly (`2.8s–4.0s` per evidence card).
- **Sound**: Low velvety `air_whoosh` on each rack-focus transition + subtle electronic tick.

### Template 12: `ThreeCardTabletopSummaryAndOutro` (Closing Synthesis & Thematic Final Image)
- **When to use**: Final `25–40 seconds` wrapping up the core thesis ("তিনটা চাবি", "তিনটা পথ", "নদীর হিসাব কি আবার কাগজে উঠবে?") and transitioning to minimal documentary end credits.
- **Layout**:
  - *3-Card Thesis Laydown*: Three aged cream cards (`width 23%` each) slide smoothly side-by-side onto the dark mahogany desk (`x=22%, 50%, 78%`) showing the 3 core takeaways in bold charcoal ink (`আজাদের মামলা`, `লিখিত নিশ্চয়তা`, `ভ্রমণের কাগজ`).
  - *Poetic Closing Shot*: Cross-dissolve (`0.9s`) back to the opening motif (archival border soldiers walking away, or miniature paper sliding into wooden holder reading final question `নদীর হিসাব কি আবার কাগজে উঠবে?`), followed by distressed cream Bangla closing phrase (`তিনটা চাবি`) -> fade to pure black (`1.2s`) -> optional understated serif team credit roll (`#E5D9BC` on `#000000`).
- **Camera**: Slow dignified pull-back or stillness (`1.04 -> 1.00`, `5.0s`).
- **Sound**: Warm resolving cello/piano motif sustaining cleanly into `2.0s` reverb tail fade-out (never an abrupt pop!).

---

## 7. Camera Presets

| Preset Name | Scale / Z-Move | Rotation / Pan | Duration | Easing | Trigger |
|---|---|---|---|---|---|
| `cinematicSlowPush` | `1.00 -> 1.08` | `0°` | `5.0s – 8.0s` | `linear` / `ease-out` | Archival footage, chapter cards, quiet reflection |
| `desk3DSweep` | `1.05 -> 1.18` | `rotateX(10deg)`, `panX ±12%` | `6.0s – 9.0s` | `cubic-bezier(0.35, 0, 0.25, 1)` | Reading documents & Bangla 3D desk titles |
| `corkboardClueHop` | `2.10 -> 1.65 -> 2.10` | Fly along red string `(x1,y1) -> (x2,y2)` | `1.4s – 2.0s` | `cubic-bezier(0.65, 0, 0.35, 1)` | Jumping between pinned clues on corkboard |
| `corkboardRevealPull` | `2.00 -> 1.00` | Center board | `2.2s – 3.0s` | `ease-out` | Revealing full network / photo collage wall |
| `overheadDeskDive` | `1.00 -> 1.68` | Centered on taped blueprint | `2.0s – 2.5s` | `cubic-bezier(0.42, 0, 0.2, 1)` | Entering technical/map workspace canvas |
| `rackFocusDolly` | `0.92 -> 1.06` | `panX -15%`, `blur(12px -> 0px)` | `1.6s – 2.4s` | `ease-out` | 3D Z-space evidence card flythrough |

---

## 8. Animation Presets

| Preset Name | Target Element | Motion Profile | Duration | Overshoot / Feel |
|---|---|---|---|---|
| `paperSlideLand` | Document, clipping, or summary card | `translateY(+90px -> 0)` + `rotate(±4deg -> final)` + `opacity 0 -> 1` | `0.55s` (13 frames) | Smooth physical friction deceleration (`cubic-bezier(0.16, 1, 0.3, 1)`), zero cartoon bounce |
| `highlighterSweep` | Yellow/crimson marker overlay | `scaleX(0 -> 1)` from left origin (`transformOrigin: left`) with rough brush edge mask | `0.55s – 0.85s` | Steady hand-drawn `ease-out` |
| `redStringDraw` | Corkboard yarn SVG path | `stroke-dashoffset: length -> 0` | `0.45s – 0.70s` | Snappy taut pull (`ease-in-out`) |
| `distressInkFadeIn` | Distressed Bangla title on footage/desk | `opacity 0 -> 1` + subtle `letterSpacing` settle + `blur(6px -> 0px)` | `0.50s` (12 frames) | Dignified, zero bounce |
| `chapterTypeGlitchResolve` | Minimalist English/Bangla chapter title | Brief `0.25s` subtle opacity flicker / horizontal micro-shift -> crisp lock | `0.65s` (16 frames) | Clean prestige thriller feel |
| `pushpinDrop` | Red glossy pushpin | `scale(1.45 -> 1.0)` + `translateY(-16px -> 0)` + shadow tightens | `0.22s` (5 frames) | Crisp mechanical click |
| `calendarPageCurl` | Desk calendar sheet | 3D `rotateX(0deg -> -180deg)` around top perforation hinge | `0.38s` (9 frames) | Crisp tactile flip |
| `dioramaMarkerRise` | Miniature 3D border/river pins on map | `scaleY(0 -> 1)` from bottom base (`stagger 0.06s`) | `0.25s` per pin | Clean architectural pop |

---

## 9. Transition Presets

| Preset Name | Type | Duration | Frequency | Paired SFX |
|---|---|---|---|---|
| `warmCrossDissolve` | Smooth opacity crossfade (`0.6s–0.9s`) | `0.75s` | Primary transition (`~45%`) | Soft atmospheric breath / score continuity |
| `dipToCinemaBlack` | Fade out to `#000000` (`0.4s`), hold (`0.3s`), chapter card or new act | `1.0s` | Every major act break (`4–7` times per video) | Resonant `sub_drop` or clean music pause |
| `spatialDeskPan` | Camera glides continuously across desk/corkboard to next document (no cut) | `1.4s – 2.2s` | Frequent inside investigative sections (`~35%`) | Soft low `air_whoosh` + `paper_slide` |
| `foregroundWipePass` | Out-of-focus foreground silhouette/card sweeps across lens concealing cut | `0.45s` | Used in 3D Z-space collages (`~15%`) | Crisp `cinematic_whoosh_deep` |
| `hardArchivalCut` | Clean frame-accurate cut on beat during cold-open montage | `0.0s` (instant) | Cold open & tension montages | Muted `film_splice` or orchestral percussive hit |

---

## 10. Typography & Caption Rules

1. **NO Continuous Subtitles**: Never render continuous SRT subtitles on screen (the sole exception is an archival foreign-language clip playing inside a vintage CRT TV frame).
2. **Editorial Restraint**: Use text ONLY for chapter titles, key dates (`১২ ডিসেম্বর ১৯৯৬`, `1965`), document translations, 3-card summaries, and rare high-impact 1–4 word Bangla emphasis beats (`অসম্ভব`, `তিনটা চাবি`, `৫৪টি`).
3. **Bangla Font Pairing**:
   - **Impact / Distressed Headlines**: `Hind Siliguri` Bold/ExtraBold (or `Anek Bangla` ExtraBold) with a subtle paper/ink distress alpha mask (`opacity 0.90–0.95`) so it looks printed rather than digitally pasted.
   - **Document / Editorial Subtitles & Labels**: `Tiro Bangla` or `Noto Serif Bengali` for formal legal/historical weight.
4. **English Prestige Accents (Optional)**: On international tech/history topics, clean uppercase `Space Grotesk` / `Montserrat` tracked wide (`0.22em`) for black chapter cards (`THE HARDEST TASK`) and `Newsreader` / `Playfair Display` for replicated newspaper clippings.
5. **Attribution Etiquette**: Always credit archival clips and symbolic models discreetly in `20px` muted cream (`#B8AFA0`, `opacity 0.70`): `প্রতীকী মডেল` top-left (`4%, 5%`) for 3D recreations; `স্থান, মাস সাল · সোর্স` bottom-left (`4%, 93%`) for news footage.

---

## 11. Sound Map & Music Rules

### Music Architecture (3-Layer Theatrical Score)
- **Act 1 / Mystery Hook (`65–80 BPM`)**: Deep low synth/cello drone + sparse haunting high piano notes + subtle ticking pulse.
- **Investigation / Desk & Corkboard Analysis (`85–100 BPM`)**: Plucking muted strings, rhythmic soft marimba/percussive clockwork pulse, curious and cerebral (zero cartoon comedy!).
- **Climax / Geopolitical or Existential Gravity (`75–90 BPM`)**: Swelling full string section, low brass/sub-bass undertones, resolving into reflective minimal piano on the outro.

### Tactile Foley & Cinema SFX Map
| Visual Trigger | Exact SFX Type | Mix Level vs VO |
|---|---|---|
| Paper / newspaper / summary card slides onto desk | Dry physical `paper_slide_on_wood` | `-12 dB` |
| Torn paper date strip (`1965`) or tape sticks | Crisp `masking_tape_tear` / `paper_tap` | `-11 dB` |
| Red pushpin pins a clue | Sharp metallic/cork `pushpin_click` | `-10 dB` |
| Highlighter sweeps across headline | Tactile felt-tip `marker_sweep` | `-11 dB` |
| Calendar page flips (`১৬ -> ১৭`) | Crisp `desk_calendar_flip` | `-10 dB` |
| Chapter card appears on black | Deep cinematic `sub_boom` + airy tail | `-8 dB` |
| 3D camera glides past foreground cutout | Soft velvety `low_whoosh` (`< 2 kHz` filtered) | `-12 dB` |
| Vintage CRT TV turns on | Brief `crt_static_click` + subtle hum | `-14 dB` |
| Archival photo collage snap | Vintage mechanical `slr_shutter` | `-11 dB` |
| Miniature 3D diorama pins appear | Soft wooden `block_tick` | `-13 dB` |

---

## 12. Pacing & Full Video Skeleton (`6:00 – 15:00` Standard Episode)

- **Average Shot Length**: `3.5s – 6.5s` during investigation/explanation (`1.5s – 2.8s` during the opening 25-second cold-open montage).
- **Narration Speed**: `115 – 135 WPM` in rich, calm, unhurried Bangla (`~750 – 1,000` words per `7-minute` episode; `~1,800 – 2,200` words per `15-minute` deep dive).

### 5-Act Prestige Documentary Skeleton
| Phase | Share | Visual Pattern | Audio Behavior |
|---|---|---|---|
| **Act 1: Cold Open & Central Question** | `0% – 10%` | `ColdOpenArchivalMontage` -> `TornPhotoCollageWall` -> `CinemaBlackQuoteCard` or Physical Desk Title (`হাসিনা কি ফিরবেন?`) | Rising orchestral tension -> sudden drop to silence on core question |
| **Act 2: Origin & Historical Paper Trail** | `10% – 30%` | `MahoganyDeskDocumentReveal` (`1965` / `১৯৯৬` treaty) -> `Tabletop3DDioramaMap` -> `CalendarAndTimelineFlip` | Tactile paper/pen foley + curious investigative pulse |
| **Act 3: The Evidence Web & Mechanism** | `30% – 60%` | `CorkboardPinAndStringWeb` -> `NewspaperHighlighterEvidence` -> `TopDownWorkspaceBlueprint` -> `FloatingEvidenceFlythrough` | Rhythmic pin clicks, highlighter sweeps, building analytical tension |
| **Act 4: The Turning Point / Crisis** | `60% – 85%` | `CinemaBlackQuoteCard` (`THE HARDEST TASK`) -> `VintageCRTBroadcastFrame` -> deeper stakes & counter-arguments | Low cello gravity, muted brass swells, deliberate dramatic pauses |
| **Act 5: Synthesis & Resonant Closing** | `85% – 100%` | `ThreeCardTabletopSummaryAndOutro` -> poetic visual callback -> fade to black + clean minimalist credits | Warm resolving piano/cello motif fading gently to silence |

---

## 13. Visual Asset Bible (Desk World, Archival Cutouts & Tabletop Map Bible)

### A. Character & Human Subject Treatment (Zero Cartoons!)
- This style **NEVER** uses cartoon characters or Country Faces.
- Real historical/political figures and scientists appear ONLY in **two authentic editorial forms**:
  1. **Framed Archival Photographs / Polaroids**: Warm sepia-tinted or crisp monochrome (`#1A1714` / `#ECE5D5`) prints with white Polaroid margins or torn paper edges pinned on the wood desk/corkboard.
  2. **Silhouetted / Cutout Parallax Figures**: Authentic historical B&W/sepia cutout figures (back-view or 3/4 view, e.g., researchers leaning over a paper) graded dark amber-brown (`brightness 0.78, sepia 0.35`) with warm rim light and shallow foreground depth-of-field blur.

### B. Tabletop Map & Diorama Bible
- **Map Type**: Two complementary physical map modes (never flat neon vectors, never cartoon eyes):
  1. **Antique Engraved Desk Map Surface**: Dark mahogany-stained engraved map etched directly into the wooden tabletop underneath documents and treaty papers (`#2A190E` wood + `#6E5238` subtle engraved rivers/borders).
  2. **Matte 3D Tabletop Miniature Diorama**: Physical architectural-model aesthetic—terraced cardboard/clay hills (`#4A311E`) with matte off-white snow caps (`#D4D6D4`), flat matte green land plate (`#265938`), recessed glossy cyan river channels (`#0D788C`), and 3D-printed white miniature props (barrages, dams, border posts, folded paper tent labels).
- **Geographic Accuracy**: Always derive land silhouettes, river paths, and borders from real geographic data (`d3-geo` + Natural Earth / `world-atlas` or real DEM elevation contours)—never freehand borders.
- **Lighting & Tilt**: Viewed from a realistic `35°–50°` elevated tabletop perspective with warm key light (`#E8B56B`) casting long grounded shadows (`opacity 0.55`) across the terrain.

---

## 14. THINGS THIS STYLE NEVER DOES (Strict NEVER List)

1. **NEVER use cartoon characters, chibi figures, or anthropomorphic Country Faces with eyes/mouths.**
2. **NEVER render continuous word-by-word or line-by-line SRT subtitles** across the bottom of the screen (except brief translations strictly inside a vintage CRT TV screen).
3. **NEVER use bright saturated neon colors, candy gradients, or playful YouTube-Shorts pop visuals.**
4. **NEVER add comic speech bubbles, bouncy `15%+` cartoon overshoots, or comical boing/rimshot SFX.**
5. **NEVER use glassmorphism frosted-blur SaaS cards, pill badges, progress bars, or chapter tabs.**
6. **NEVER place emojis** anywhere in titles, newspaper clippings, cards, or credits.
7. **NEVER use clean white studio backgrounds or flat PowerPoint infographic slides.**
8. **NEVER use cheesy whip-zoom glitch transitions, RGB split flashes, or hyperactive 0.8-second TikTok jump-cuts.**
9. **NEVER paste raw un-graded bright modern stock clips** without applying the warm desaturated sepia-amber film LUT and subtle grain.
10. **NEVER place bright loud pop/trap music or comedic pizzicato tracks** under serious investigative narration.
11. **NEVER show a talking-head webcam presenter** cutting away from the cinematic desk/archival visual world.
12. **NEVER leave digital text looking clinically sharp and flat over archival footage**—always ground it with warm off-white tone (`#EDE5D2`), subtle ink distress or 3D table perspective, and soft ambient shadow.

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
| **Character / Archival Subjects** | Zero cartoons; archival photos/Polaroids properly sepia-graded with realistic paper borders & shadows; foreground cutouts cleanly lit with warm rim and DoF blur | `>= 8` | `/10` |
| **Color & Atmosphere** | Rich dark mahogany/corkboard tones (`#2E1B0F`/`#342214`), warm tungsten overhead spotlight, deep shadows, cohesive sepia archival grade, subtle `5%` film grain | `>= 8` | `/10` |
| **Layout & Composition** | Asymmetric editorial desk framing, clean 16:9 safe zones, crisp 3-card balance, discreet top-left/bottom-left attribution tags, uncluttered black chapter cards | `>= 8` | `/10` |
| **Typography & Paper Craft** | Proper Unicode Bangla conjuncts, distressed cream ink titles (`#EDE5D2`), 3D desk perspective alignment, realistic newspaper/highlighter layering, zero continuous SRT captions | `>= 8` | `/10` |
| **Camera & 3D Depth** | Authentic `24fps` motion cadence, smooth `5–8s` cinema push/sweeps, believable Z-space parallax & rack focus, zero jitter or stiff linear jerks | `>= 8` | `/10` |
| **Motion & Pacing** | Physical paper friction deceleration (no cartoon bounce), smooth highlighter sweeps, red string draws, `3.5–6.5s` dignified documentary pacing, exact SRT sync | `>= 8` | `/10` |
| **Sound & Mix** | Master `-14.5 to -16.5 LUFS`, wide natural LRA (`4.5–12 LU`), rich cello/synth score ducked smoothly under calm `115–135 WPM` VO, crisp physical paper/pin/marker foley | `>= 8` | `/10` |
