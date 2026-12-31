# Asset Pack — Bangla Geopolitics Country-Face Map Explainer

> **IMPORTANT REMINDER FOR EVERY IMAGE GENERATION**
> Whenever you generate any asset below in your image generator (Midjourney, Nano Banana / Imagen, GPT Image, Flux, etc.):
> 1. **ALWAYS paste the STYLE LOCK paragraph** at the very start of the prompt.
> 2. **ALWAYS attach 2–3 reference screenshots** from our reference list as style references.
> 3. For any character pose or facial part, **ALWAYS attach your approved master sheet (`char_folklore_sheet.png` or `face_country_sheet.png`)** so proportions, stroke weight, and colors stay 100% identical across every file.
> 4. Every prompt specifies a **plain solid chroma background color that does NOT appear on the subject** (so you can key/remove the background cleanly to transparent PNG and place it in `assets/images/` for HyperFrames).

---

## STYLE LOCK PARAGRAPH (Paste at the start of every prompt)

```text
STYLE LOCK: Clean mixed-media geopolitical map explainer asset style for vertical 1080x1920 videos. Two distinct visual lanes: (A) For cartoon Country Faces and optional mini folklore characters: bold crisp 2D flat vector/cel-shaded illustration with uniform thick jet-black outlines (#111111), bright clean flat colors, zero painterly texture, zero film grain, zero gradients inside eyes or faces, high contrast for mobile screens; (B) For geopolitical props and objects: ultra-clean, crisp, realistic editorial photo-cutout look with even diffused studio daylight, sharp edges, zero background clutter, slight top-down or slight 3/4 isometric perspective to sit naturally on a flat overhead satellite map. Pure solid flat unlit background color with zero shadows cast onto the background, zero text, zero watermark, zero UI elements, full object/character completely inside frame with generous padding and nothing cropped.
```

---

## SECTION 1: BUILT IN CODE (HyperFrames HTML / SVG / GSAP — Do NOT Generate as Images)

Build these directly inside HyperFrames sub-compositions (`compositions/*.html`) using HTML/SVG + GSAP paused timelines + local `d3-geo` TopoJSON (`assets/geo/`) so they stay razor-sharp at any zoom level and mathematically accurate:

| Element | HyperFrames Implementation | Module / Composition File |
|---|---|---|
| Real country & district borders | Pre-bundled `d3-geo` (`geoMercator`) + Natural Earth 10m TopoJSON (`assets/geo/`) rendered as `<svg><path>` (`4–5px` `#FFFFFF` stroke + glow) | `compositions/layer-geo-borders.html` |
| Country color-tint overlays | SVG GeoJSON `<path>` fills (`#2D8040`, `#C2730F`, `#917E03`, `#019930`, `#EF7801`) with `mix-blend-mode: color` / `multiply` | `compositions/layer-country-tints.html` |
| Disputed / EEZ / Buffer zone polygons | GeoJSON/coordinate SVG `<polygon>` (`#DA63C7` pink, `#0AB88E` mint gradient, `#F7D72C` at 45% opacity) animated via GSAP `autoAlpha` | `compositions/layer-zone-overlays.html` |
| Animated dashed maritime & red alert borders | SVG `<path>` with `stroke-dasharray="22 14"`, black casing, GSAP-tweened `strokeDashoffset` | `compositions/fx-border-stroke.html` |
| Concentric enclave rings & hotspot pings | Layered SVG `<circle>` with crisp white outlines and GSAP-timed ripple scale/opacity (finite duration, no `repeat: -1`) | `compositions/fx-enclave-rings.html` |
| Comic speech bubble shells | Parametric SVG rounded-rect (`rx=36`, `fill="#FDFDFC"`, `stroke="#111111"`, `stroke-width="5"`) + `data-var-text` editable Bangla text | `compositions/ui-speech-bubble.html` |
| Kinetic Bangla emphasis headlines | HTML/CSS text using local `@font-face` (`assets/fonts/BalooDa2-ExtraBold.woff2`), GSAP left-to-right `clipPath` + blur wipe | `compositions/ui-emphasis-headline.html` |
| Rotating green surveillance radar sweep | SVG conic/radial gradient wedge (`#2BFF6E`) rotated smoothly over clip duration with GSAP `rotation` | `compositions/fx-radar-sweep.html` |
| Floating `?` particles & numbered border dots | Static HTML/SVG Bangla numerals (`১, ২, ৩, ৪, ৫`) and deterministic GSAP-tweened `?` elements | `compositions/ui-map-markers.html` |
| Roadway rename strikethrough animation | GSAP-tweened crimson `#EE392C` SVG slash `strokeDashoffset` over signboard text | `compositions/fx-signboard-strike.html` |

---

## SECTION 2: COUNTRY-FACE RIG ASSETS (Primary Characters)

These disembodied cartoon face assemblies sit directly on the colored map terrain. Use **pure solid magenta `#FF00FF`** background (a color never used on the eyes, outlines, or eyelids) for clean chroma removal.

### 2.1 Master Country-Face Expression Sheet
- **File name**: `face_country_master_sheet.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Clean 2D flat vector cartoon expression sheet showing 8 distinct pairs of expressive floating eyes, eyebrows, and mouths (NO head circle, NO face outline, NO body) arranged neatly in a 4x2 grid on a pure solid flat magenta background (#FF00FF). Each face consists ONLY of two large vertical-oval pure white eyes (#FAFAFA) with thick uniform jet-black outlines (#111111), large round black pupils with one small crisp white circular highlight dot, floating thick rounded-bar black eyebrows, and a minimal mouth directly below. The 8 expressions are: (1) Curious neutral with gentle smile, (2) Smug side-eye with emerald green (#2EE66B) flat half-closed upper eyelids and cocky smirk, (3) Shocked wide eyes with small pupils and open dark maroon O-mouth (#7A1818) with red tongue, (4) Angry stern V-shaped brows and short frown, (5) Worried pleading tilted brows and small oval mouth, (6) Skeptical deadpan with orange (#F78C1C) flat half-closed upper eyelids looking sideways, (7) Sad droopy outer eyelids and small downturned mouth, (8) Happy relaxed smiling eyes. Strictly flat 2D colors, zero gradients, zero shadows on background, no text labels, nothing cropped.
```

### 2.2 Modular Rigged Face Parts (For Smooth HyperFrames GSAP Blinking & Pupil Tracking)

#### Separate Eye Whites (Sclera Pair)
- **File name**: `rig_eyes_sclera.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] One isolated pair of large vertical-oval cartoon eye whites (aspect ratio 1:1.18) spaced slightly apart, pure white fill (#FAFAFA) with uniform thick jet-black vector outline (#111111), completely empty inside (NO pupils, NO eyelids, NO brows, NO mouth), centered with generous margin on a pure solid flat magenta background (#FF00FF). Flat 2D vector style, crisp edges, zero shadows, no text.
```

#### Separate Pupils with Specular Catchlight
- **File name**: `rig_eyes_pupils.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] One isolated pair of glossy circular cartoon eye pupils, pure jet-black circles (#111111) each containing a single crisp pure white circular specular catchlight dot in the upper-left corner, spaced to match the eye sclera pair, centered on a pure solid flat magenta background (#FF00FF). Flat 2D vector style, zero gradients, zero shadows, no text.
```

#### Separate Eyelids — Green Country Variant (Half-Lids & Closed Blink)
- **File name**: `rig_eyelids_green_set.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Clean 2D flat vector sprite row of 3 cartoon eyelid pairs tinted bright emerald green (#2EE66B) with thick jet-black outlines (#111111): left pair is flat half-closed horizontal smug eyelids, middle pair is angled angry eyelids, right pair is fully closed curved blink eyelids. No eyeballs, no pupils, no head, arranged horizontally with generous spacing on a pure solid flat magenta background (#FF00FF). Strictly flat vector colors, zero shadows, no text.
```

#### Separate Eyelids — Orange Country Variant (Half-Lids & Closed Blink)
- **File name**: `rig_eyelids_orange_set.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Clean 2D flat vector sprite row of 3 cartoon eyelid pairs tinted bright saffron orange (#F78C1C) with thick jet-black outlines (#111111): left pair is flat half-closed horizontal smug eyelids, middle pair is droopy sad eyelids, right pair is fully closed curved blink eyelids. No eyeballs, no pupils, no head, arranged horizontally with generous spacing on a pure solid flat magenta background (#FF00FF). Strictly flat vector colors, zero shadows, no text.
```

#### Separate Eyebrows & Mouth Shapes Sprite Sheet
- **File name**: `rig_brows_mouths_sheet.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Clean 2D flat vector sprite sheet on a pure solid flat magenta background (#FF00FF) containing two neat rows. Top row: 4 pairs of thick rounded-cap jet-black cartoon eyebrows (#111111) — level neutral, angry inward V-tilt, worried outward tilt, and arched surprised. Bottom row: 5 isolated cartoon mouths — thin curved happy smile line, cocky side smirk, short flat annoyed frown, tiny worried O-mouth, and wide shocked dark maroon open oval mouth (#7A1818) with red tongue (#C83232) and thick black outline. Zero eyes, zero heads, flat colors, zero shadows, no text.
```

---

## SECTION 3: OPTIONAL ORIGINAL FOLKLORE / HISTORICAL MINI-CHARACTER (For Anecdote Gags)

Use ONLY when a script includes a brief folklore/historical story gag (e.g., an old local zamindar, diplomat, or historical figure on the map). This is a **100% original character** (never copying any existing mascot) drawn in the channel's exact 2D illustrated mini-character cameo style, on a plain solid **bright cyan `#00FFFF`** background (not present on the character).

### 3.1 Original Character Turnaround Sheet (Front, Side, 3/4 Views)
- **File name**: `char_historian_turnaround.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Character reference turnaround sheet showing front view, 3/4 view, and side profile view of one original South Asian historical cartographer/scholar mini-character in 2D cel-shaded cartoon style. Proportions: 1:2.2 chibi head-to-body ratio, warm light-brown skin (#D8A074), neat curled dark grey mustache, small round wire-rim glasses, wearing a warm cream traditional cotton punjabi tunic (#F2E6D0) with a deep burgundy woven shawl (#7D2027) draped over one shoulder, dhoti trousers, and brown leather sandals. Uniform dark espresso-black ink outlines (#1A140F), clean 2-tone flat cel shading, friendly expressive big dark eyes. Full body head to toe, nothing cropped, standing evenly spaced in a single row on a pure solid flat cyan background (#00FFFF), zero cast shadows, no text labels.
```

### 3.2 Individual Character Poses & Expressions (Same Character — Attach `char_historian_turnaround.png`)

#### Pose 1: Neutral Explaining / Pointing
- **File name**: `char_historian_explain.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Using the exact same original South Asian scholar character from the attached character sheet (cream punjabi, burgundy shawl, round glasses, curled mustache, 1:2.2 chibi proportions), full body 3/4 view, smiling warmly while raising one hand with index finger pointing upward as if explaining an interesting map fact. Uniform dark outlines, flat 2-tone cel shading, full body nothing cropped, centered on a pure solid flat cyan background (#00FFFF), zero ground shadow, no text.
```

#### Pose 2: Shocked / Hands on Head (Comedic Loss or Blunder)
- **File name**: `char_historian_shocked.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Using the exact same original South Asian scholar character from the attached character sheet (cream punjabi, burgundy shawl, round glasses, curled mustache, 1:2.2 chibi proportions), full body front view, eyes wide in comedic panic, open surprised mouth, both hands clutching the sides of his head in disbelief. Uniform dark outlines, flat 2-tone cel shading, full body nothing cropped, centered on a pure solid flat cyan background (#00FFFF), zero ground shadow, no text.
```

#### Pose 3: Confident Laughing / Victorious
- **File name**: `char_historian_laughing.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Using the exact same original South Asian scholar character from the attached character sheet (cream punjabi, burgundy shawl, round glasses, curled mustache, 1:2.2 chibi proportions), full body 3/4 view, chest puffed out proudly, laughing heartily with eyes scrunched happily, one hand on hip and the other holding up a small rolled parchment scroll. Uniform dark outlines, flat 2-tone cel shading, full body nothing cropped, centered on a pure solid flat cyan background (#00FFFF), zero ground shadow, no text.
```

#### Pose 4: Skeptical / Inspecting with Magnifying Glass
- **File name**: `char_historian_inspect.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Using the exact same original South Asian scholar character from the attached character sheet (cream punjabi, burgundy shawl, round glasses, curled mustache, 1:2.2 chibi proportions), full body 3/4 view, leaning slightly forward with one eyebrow raised suspiciously while holding a brass magnifying glass up near his eye. Uniform dark outlines, flat 2-tone cel shading, full body nothing cropped, centered on a pure solid flat cyan background (#00FFFF), zero ground shadow, no text.
```

---

## SECTION 4: MAP BACKGROUNDS & TERRAIN TEXTURES

### 4.1 High-Res Overhead Satellite Terrain Texture (South Asia Neutral Base)
- **File name**: `bg_satellite_relief_base.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] High-resolution pure top-down orthographic 90-degree overhead satellite terrain map texture of fertile river delta plains, winding braided alluvial rivers, small rural patchwork agricultural fields, and rugged mountain foothills along the top edge. Crisp natural earth colors, high topographic micro-detail, completely borderless with NO political border lines, NO country names, NO text, NO roads overlay, NO clouds, even daylight illumination, filling the entire 9:16 vertical canvas edge-to-edge.
```

### 4.2 Deep Ocean Bathymetry Texture (Bay of Bengal Style)
- **File name**: `bg_ocean_bathymetry.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] High-resolution top-down orthographic ocean bathymetry relief texture transitioning smoothly from shallow coastal turquoise (#0079A2) along the upper edge to rich deep cobalt ocean blue (#004B99) across the lower 75% of the frame, showing subtle underwater continental shelf ridges and seafloor contours. Clean editorial satellite map look, zero labels, zero grid lines, zero text, filling 9:16 vertical frame edge-to-edge.
```

### 4.3 Farmland Zoomed Satellite Texture (150-Yard Border Close-Up)
- **File name**: `bg_farmland_close_satellite.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Ultra-sharp pure 90-degree top-down aerial satellite photograph of dense South Asian rural paddy farmland patchwork fields, tiny irrigation canals, dirt footpaths, and scattered clusters of green trees. Neutral natural exposure ready for green/ochre color tinting, zero clouds, zero text, zero borders, filling 9:16 vertical frame edge-to-edge.
```

---

## SECTION 5: MIXED-MEDIA PROPS & PHOTO CUTOUTS

All props use **pure solid bright chroma green `#00FF00`** (or **pure solid magenta `#FF00FF`** when the prop itself contains green foliage/uniforms!) with zero background shadows, full object visible, nothing cropped, no text.

### 5.1 Border & Security Props

#### Sandbag Defensive Bunker
- **File name**: `prop_sandbag_bunker.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of a semicircular stacked burlap tan sandbag defensive military bunker waist-high, crisp realistic woven burlap texture, viewed from a slight 3/4 high angle to sit naturally on a map. Even diffused daylight, sharp cutout silhouette, full object completely inside frame, isolated on a pure solid flat magenta background (#FF00FF), zero cast shadow, no text.
```

#### Yellow Heavy Excavator (Digger)
- **File name**: `prop_excavator.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of a modern yellow construction crawler excavator with black steel tracks and extended digging bucket arm facing left, viewed from a crisp 3/4 side-elevated angle. Clean studio daylight, sharp edges, full machine completely inside frame, isolated on a pure solid flat magenta background (#FF00FF), zero cast shadow, no text.
```

#### Dug Dirt Trench Strip (Curved Vertical Segment)
- **File name**: `prop_dirt_trench.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic top-down aerial photo-cutout of a long freshly excavated dark-brown muddy earth trench/ditch with piled loose soil ridges along both rims, slightly curved vertically. Sharp terrain detail, clean isolated edges, full trench inside frame, on a pure solid flat cyan background (#00FFFF), zero text.
```

#### Generic Border Patrol Squad (Woodland Camo — 3 Soldiers)
- **File name**: `prop_patrol_woodland_3.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of three South Asian border security soldiers standing side by side at attention facing forward, wearing green-brown woodland camouflage uniforms, helmets, tactical boots, holding standard rifles calmly across chest, neutral alert posture, NO real military insignia or recognizable real faces. Sharp edges, full body head to boots, centered on a pure solid flat magenta background (#FF00FF), zero ground shadow, no text.
```

#### Generic Neighbor Border Patrol Squad (Desert/Tan Camo — 3 Soldiers)
- **File name**: `prop_patrol_desert_3.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of three South Asian border guards standing side by side facing forward, wearing sandy tan-and-brown desert camouflage uniforms and field caps, holding rifles calmly across chest, NO real military badges or recognizable faces. Sharp edges, full body head to boots, centered on a pure solid flat magenta background (#FF00FF), zero ground shadow, no text.
```

#### Rural Border Villagers Group (4 People in Lungi)
- **File name**: `prop_villagers_group.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of four everyday rural Bangladeshi village men standing together side by side facing forward, wearing casual button shirts and colorful plaid cotton lungis, one man raising an open hand in a polite "stop/wait" gesture, natural authentic expressions. Sharp edges, full body head to feet, centered on a pure solid flat magenta background (#FF00FF), zero ground shadow, no text.
```

### 5.2 Geopolitics, Maritime & Treaty Props

#### Hand Holding Classic Fountain Pen (For Live Border Drawing)
- **File name**: `prop_hand_fountain_pen.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of a human right hand with crisp white dress-shirt cuff emerging from the right edge, gripping a classic glossy black-and-gold fountain pen angled downward-left as if drawing a line on a map, nib clearly visible at bottom-left tip. Even clean daylight, razor-sharp edges, isolated on a pure solid flat chroma green background (#00FF00), zero cast shadow, no text.
```

#### Isolated Classic Fountain Pen (Horizontal)
- **File name**: `prop_fountain_pen.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic studio photo-cutout of a single classic luxury black resin and gold-nib fountain pen angled slightly diagonally pointing left, crisp highlights, full pen visible, isolated on a pure solid flat chroma green background (#00FF00), zero cast shadow, no text.
```

#### Naval Patrol Warship (3/4 Elevated View)
- **File name**: `prop_naval_warship.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of a modern steel-grey naval frigate warship facing right, slight high-angle 3/4 view to sit cleanly on a blue ocean map, crisp hull and radar mast detail, no flags or hull numbers, isolated on a pure solid flat magenta background (#FF00FF), zero water splash or shadow, no text.
```

#### Offshore Oil & Gas Drilling Rig
- **File name**: `prop_oil_rig.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of an offshore steel ocean oil and gas drilling platform rig with tall lattice derrick tower and helipad, crisp 3/4 elevated view, full structure visible, isolated on a pure solid flat magenta background (#FF00FF), zero water or shadow, no text.
```

#### Fishing Trawler Boat (Small)
- **File name**: `prop_fishing_boat.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of a traditional wooden coastal South Asian fishing trawler boat in weathered blue-and-brown wood, crisp side-elevated view, full boat visible, isolated on a pure solid flat magenta background (#FF00FF), zero water or shadow, no text.
```

#### Wooden Historical Ballot Box
- **File name**: `prop_ballot_box.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of a vintage dark weathered wooden square election ballot box with a narrow paper slot on top and a small brass clasp lock on the front, slight 3/4 elevated view, sharp edges, isolated on a pure solid flat chroma green background (#00FF00), zero cast shadow, no text.
```

#### Vintage Brass Balance Scales (Justice / Fairness)
- **File name**: `prop_justice_scales.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of a classic antique brass two-pan balance scale of justice, perfectly balanced, crisp metallic highlights, front view, full object inside frame, isolated on a pure solid flat magenta background (#FF00FF), zero cast shadow, no text.
```

#### Yellow Retractable Measuring Tape
- **File name**: `prop_measuring_tape.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of a bright yellow-and-black construction tape measure casing facing right with its metallic yellow ruler blade extended horizontally to the right (blank tick marks, no numbers), top-down view, isolated on a pure solid flat magenta background (#FF00FF), zero shadow, no text.
```

#### Blank Tear-Off Paper Wall Calendar Page
- **File name**: `prop_calendar_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of a single vintage off-white paper tear-off daily desk calendar pad with a thin torn perforated paper strip along the top edge and completely blank paper face (ready for code-overlaid Bangla month and date), slight curled bottom corner, front flat view, isolated on a pure solid flat chroma green background (#00FF00), zero cast shadow, no text.
```

#### Blank Metal Highway Signboard on Pole
- **File name**: `prop_highway_sign_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of a rectangular white enameled metal roadside town-name signboard with thin black inner border frame mounted vertically on a weathered cylindrical grey steel post, completely blank white sign surface (ready for code-overlaid Bangla place name), front view, isolated on a pure solid flat chroma green background (#00FF00), zero shadow, no text.
```

#### Tied Brown Legal Case File Folder (Court / Treaty Document)
- **File name**: `prop_case_file.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of a vintage South Asian tan-brown cardboard legal dossier case file folder tied shut with a red cloth ribbon string, slight top-down 3/4 view, crisp paper edges, isolated on a pure solid flat chroma green background (#00FF00), zero cast shadow, no text.
```

### 5.3 Comedic & Visual-Metaphor Props

#### Rural Brown Cow (For Border Humor / Rural Props)
- **File name**: `prop_brown_cow.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of a single friendly brown-and-tan South Asian desi cow standing calmly in side-3/4 profile looking slightly toward the camera, sharp edges, full body head to hooves, isolated on a pure solid flat magenta background (#FF00FF), zero ground shadow, no text.
```

#### Wooden Chessboard with Carved Pieces (Top-Down)
- **File name**: `prop_chessboard.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Clean 2D illustrated editorial prop of a vintage dark-brown and cream wooden chessboard viewed from a crisp 75-degree high top-down angle with 4 carved wooden chess pieces standing on the squares, thick neat dark outline, warm cel-shaded wood finish, isolated on a pure solid flat magenta background (#FF00FF), zero cast shadow, no text.
```

#### Traditional Clay/Brass Cooking Pot (For "Khichuri" / Chaos Metaphor)
- **File name**: `prop_brass_pot.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Clean 2D illustrated editorial prop of a round gleaming golden-brass traditional South Asian handi cooking pot tilted sideways at a 45-degree pouring angle, warm cel shading with crisp dark outline, isolated on a pure solid flat magenta background (#FF00FF), zero cast shadow, no text.
```

#### Vintage Wooden Rubber Stamp Handle (For Debunk / Official Approval)
- **File name**: `prop_rubber_stamp_handle.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Clean 2D editorial illustration of a classic dark-wood and red-rubber office hand stamp viewed from a slight 3/4 angle, clean crisp silhouette, isolated on a pure solid flat chroma green background (#00FF00), zero cast shadow, no text.
```

#### Crisp Pizza Slice (For Wedge / Territory Share Metaphor)
- **File name**: `prop_pizza_slice.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic editorial photo-cutout of a single crisp triangular pepperoni-and-cheese pizza slice pointing straight downward, top-down 90-degree overhead view, appetizing vivid color, razor-sharp edges, isolated on a pure solid flat cyan background (#00FFFF), zero cast shadow, no text.
```

#### Bright Blue-Gold Natural Gas Flame Icon
- **File name**: `prop_gas_flame.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic crisp isolated natural gas burner flame with glowing cobalt-blue inner core and bright golden-orange outer tip, clean glowing silhouette, isolated on a pure solid flat magenta background (#FF00FF), no background smoke, no text.
```

#### Circular Gold-Rimmed Historical Portrait Frame (Empty Ring Template)
- **File name**: `prop_portrait_gold_ring.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Clean minimalist flat vector circular portrait medallion frame with a solid warm metallic gold ring border (#F2C94C), completely empty pure solid flat magenta (#FF00FF) inside and outside the ring (for masking archival B&W photos in HyperFrames), sharp circular geometry, zero ornamental clutter, no text.
```
