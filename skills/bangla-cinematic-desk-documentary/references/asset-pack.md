# Asset Pack — Bangla Cinematic Tactile-Desk & 3D Collage Documentary

> **IMPORTANT REMINDER FOR EVERY IMAGE GENERATION**
> Whenever you generate any asset below in your image generator:
> 1. **ALWAYS paste the STYLE LOCK paragraph** at the very start of every prompt.
> 2. **ALWAYS attach 2–3 reference screenshots** from our 16:9 documentary reference list as style references.
> 3. For recurring physical desk elements or silhouetted archival figures, **ALWAYS attach your approved master reference sheet** so wood warmth, matte lighting, paper texture, and film grade stay 100% consistent across the entire documentary.
> 4. Every isolated prop uses a **plain solid chroma background color that does NOT appear on the object** (pure chroma green `#00FF00` or pure magenta `#FF00FF`) with zero cast shadows on the background so you can key it cleanly into transparent PNG in `assets/images/` and composite directional shadows in HyperFrames.

---

## STYLE LOCK PARAGRAPH (Paste at the start of every prompt)

```text
STYLE LOCK: Prestige 16:9 cinematic investigative documentary aesthetic (1920x1080, 24fps film look). Tactile, physical, grounded realism with warm tungsten overhead studio lighting (#E8B56B) and deep rich mahogany/espresso shadows (#140B06). Materials feel hand-touched and authentic: aged cream cotton paper (#ECE5D5), weathered dark walnut and mahogany wood grain, textured dark brown corkboard, matte architectural clay/cardboard miniature models, brushed brass, vintage Bakelite, and warm desaturated 35mm archival monochrome photography. Subtle cinematic film grain, zero cartoon outlines, zero neon cyber colors, zero glossy 3D plastic CGI look, zero UI widgets, zero watermarks. For isolated props: centered full object completely inside frame with generous padding, nothing cropped, even soft warm-neutral directional studio lighting, on a pure solid flat unlit chroma background color with zero background shadows and no text unless specified as blank paper.
```

---

## SECTION 1: BUILT IN CODE (HyperFrames HTML / SVG / GSAP — Do NOT Generate as Images)

Build these programmatically inside HyperFrames sub-compositions (`compositions/*.html`) using HTML/SVG + GSAP paused timelines + local `d3-geo` TopoJSON (`assets/geo/`) so typography stays razor-sharp, Bangla Unicode renders flawlessly, and highlights/strings animate deterministically at 24fps:

| Element | HyperFrames Implementation | Module / Composition File |
|---|---|---|
| Real geographic coastlines & rivers (for tabletop map) | Local `d3-geo` + Natural Earth 10m TopoJSON (`assets/geo/`) layered as matte SVG fills + cast shadow `<g>` layers | `compositions/scene-diorama-map.html` |
| Animated yellow & crimson highlighter sweeps | SVG/HTML `scaleX(0 -> 1)` bar via GSAP (`transformOrigin: "left center"`) with organic SVG edge + `mix-blend-mode: multiply` | `compositions/fx-highlighter.html` |
| Corkboard red evidence strings | SVG `<path>` (`stroke="#C82323"`, `stroke-width="3"`, shadow) animated via GSAP `strokeDashoffset` | `compositions/fx-evidence-string.html` |
| Distressed print-ink Bangla display titles | HTML/CSS using local `@font-face` (`assets/fonts/HindSiliguri-Bold.woff2`) + subtle ink mask + GSAP 3D `rotationX`/`rotationZ` matching desk plane | `compositions/ui-desk-typography.html` |
| Pure black chapter & quote cards | `#000000` scene with local `Space Grotesk` (`0.22em` tracking) + GSAP opacity/blur resolve (`data-var-text` editable) | `compositions/scene-chapter-card.html` |
| Dynamic newspaper clipping & summary card typography | Real Unicode Bangla/English headlines placed over blank paper/clipping PNG templates using `data-var-text` | `compositions/scene-newspaper-evidence.html` |
| Calendar date numbers & red X cross-offs | Crisp crimson `#B82921` Bangla dates + GSAP-animated diagonal strike SVG over blank calendar pad PNG | `compositions/scene-calendar-grid.html` |
| Warm radial spotlight, vignette & 35mm grain | Pre-treated footage via `npx hyperframes media-treatment` + warm radial overlay div (or HyperFrames registry film-grain block) | `compositions/overlay-atmosphere.html` |
| Subtle top-left / bottom-left source credits | Clean `20px` `#B8AFA0` (`opacity 0.70`) `data-var-text` label (`প্রতীকী মডেল` / `স্থান, সাল · সোর্স`) | `compositions/ui-source-credit.html` |

---

## SECTION 2: STUDIO BACKGROUNDS & DESK SURFACES (Full-Bleed 16:9)

### 2.1 Dark Mahogany Wood Investigator Desk (Overhead)
- **File name**: `bg_desk_mahogany_clean.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Full-bleed 16:9 pure 90-degree top-down photograph of a rich dark antique mahogany wood desk surface (#361E11 center fading to #1A0E08 dark vignette edges). Fine realistic horizontal wood grain, subtle natural scratches and warm satin sheen under a soft centered overhead warm tungsten spotlight. Completely empty desk surface ready for placing papers and props, zero objects, zero text, edge-to-edge 16:9.
```

### 2.2 Engraved Antique Map Dark Wood Tabletop
- **File name**: `bg_desk_engraved_map.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Full-bleed 16:9 top-down cinematic photograph of a dark walnut wooden table surface with delicate vintage cartographic river lines, coastlines, and subtle antique topographic contour engravings lightly etched in muted warm bronze-tan (#6E5238) into the dark wood grain (#2A180D). Warm dim overhead key light, moody atmospheric vignette around edges, completely empty of objects, zero text labels, edge-to-edge 16:9.
```

### 2.3 Dark Textured Investigative Corkboard
- **File name**: `bg_corkboard_dark.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Full-bleed 16:9 straight-on macro studio photograph of a dark aged brown natural cork pinboard (#342214) with rich organic granular cork texture, moody warm center illumination falling off into deep dark espresso shadows at all four corners (#140C07). Completely clean empty surface ready for pinning clippings and red strings, zero pins, zero paper, zero text, edge-to-edge 16:9.
```

### 2.4 Top-Down Researcher Workspace Frame (With Empty Center for Blueprint)
- **File name**: `bg_workspace_desk_frame.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Full-bleed 16:9 pure 90-degree overhead flat-lay photograph of a weathered antique dark-brown wooden researcher's desk with warm dramatic studio lighting. Arranged neatly ONLY along the outer left, right, and corner margins are authentic investigative tools: stacked leather-bound notebooks and vintage open reference book at bottom-left, classic brass-and-black fountain pen and round wire-rim eyeglasses on mid-left, open dark matte-green modern laptop angled at top-right, small glass inkwell and spiral notepad at bottom-right. The entire central rectangular area (middle 60% of the frame) is completely clear dark wood so a taped diagram sheet can be placed there in post-production. Zero text on desk, cinematic shallow vignette, 16:9.
```

### 2.5 Moody Dark Studio Shelf Backdrop (For Vintage CRT TV)
- **File name**: `bg_studio_wall_dim.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Full-bleed 16:9 softly out-of-focus cinematic dark warm-taupe plaster studio wall and muted wooden credenza table surface lit by a single dim warm lamp from upper left, soft shadows, rich atmospheric film mood, completely empty center space ready to composite a vintage television, zero text, 16:9.
```

---

## SECTION 3: ARCHIVAL SILHOUETTE / EDITORIAL SUBJECT REFERENCE (Original Figure — Zero Cartoons)

Use when building 3D parallax foreground silhouettes (e.g., an investigator or scholar leaning over a historic document, matching the exact atmospheric foreground-cutout technique).

### 3.1 Original Archival Investigator Silhouette Sheet (Back, 3/4, Side Views)
- **File name**: `char_archival_investigator_sheet.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Editorial 1960s monochrome sepia-warm archival photographic reference sheet showing three authentic back-and-side silhouette views (back view leaning slightly forward as if reading a desk paper, 3/4 rear-shoulder view writing with a pen, and side profile view holding a folder) of one original fictional mid-century South Asian male academic researcher wearing a classic tailored tweed wool suit jacket, white collared shirt, and neat combed dark hair. Warm golden rim light along shoulders and hair edges, deep warm charcoal shadows, authentic 35mm vintage film grain, waist-up framing with nothing cropped at shoulders, evenly spaced in one horizontal row on a pure solid flat chroma green background (#00FF00), zero cast shadows, no text.
```

### 3.2 Foreground Cutout Pose: Researcher Inspecting Paper (Rear 3/4 View)
- **File name**: `char_investigator_reading.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Using the exact same original mid-century researcher from the attached reference sheet (tailored dark wool suit jacket, neat dark hair, warm 1960s sepia-tinted archival photo look), waist-up rear 3/4 view leaning gently forward to the left as if studying a document on a wooden desk, warm golden tungsten rim light catching the shoulder and hair edge. Authentic 35mm photographic texture, sharp cutout silhouette, isolated on a pure solid flat chroma green background (#00FF00), zero background shadow, no text.
```

### 3.3 Foreground Cutout Pose: Two Analysts Reviewing Evidence (Rear View)
- **File name**: `char_analysts_pair_rear.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Authentic 1960s warm sepia-toned archival photograph cutout of two original fictional male historians/analysts standing side by side viewed strictly from behind (waist-up), wearing vintage dark tailored suit jackets and crisp shirts, heads tilted slightly inward toward each other as if examining classified documents. Warm amber backlight rim on shoulders, deep moody shadows, authentic 35mm film grain, isolated on a pure solid flat chroma green background (#00FF00), zero background shadow, no text.
```

---

## SECTION 4: TACTILE PAPER, TAPE, PINS & EVIDENCE PROPS

### 4.1 Blank Cream Official Treaty / Research Paper Sheet
- **File name**: `prop_paper_official_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Top-down photorealistic studio cutout of a single slightly aged cream cotton archival document page (#ECE5D5) with subtle warm paper fiber texture, delicate thin double-line vintage decorative border near the edges, and completely blank interior ready for code-overlaid text. Crisp slightly deckled edges, flat 90-degree view, isolated on a pure solid flat chroma green background (#00FF00), zero cast shadow, no text.
```

### 4.2 Blank Aged Newspaper Clipping Cutout (Torn Bottom Edge)
- **File name**: `prop_newspaper_clipping_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Top-down photorealistic studio cutout of a rectangular vintage off-white newsprint paper clipping (#DFD7C4) with subtle horizontal fold crease, faint newsprint fiber grain, crisp straight cut top/left/right edges and an authentically hand-torn ragged bottom edge, completely blank surface ready for overlaid headlines. Flat 90-degree view, isolated on a pure solid flat chroma green background (#00FF00), zero shadow, no text.
```

### 4.3 Blank Torn Cream Paper Date Strip
- **File name**: `prop_torn_date_strip_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Top-down photorealistic studio cutout of a small horizontal hand-torn strip of thick rough-edged cream archival paper (#E6DCC8) with authentic fibrous ripped edges on left and right sides, completely blank surface ready for a year or date stamp. Crisp macro paper texture, isolated on a pure solid flat chroma green background (#00FF00), zero shadow, no text.
```

### 4.4 Blank Vintage Summary Index Card (Aged Edges)
- **File name**: `prop_summary_card_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Top-down photorealistic studio cutout of a vertical portrait-oriented thick vintage cream cardstock dossier card (#EAE0C9) with gently rounded slightly worn corners and subtle warm aged vignette darkening along the paper perimeter, completely blank face ready for bold Bangla summary text. Flat 90-degree view, isolated on a pure solid flat chroma green background (#00FF00), zero shadow, no text.
```

### 4.5 Blank Vintage Polaroid / Archival Photo Frame
- **File name**: `prop_polaroid_frame_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Top-down photorealistic studio cutout of a classic off-white vintage Polaroid instant photo print frame (#F2EDE2) with a wider bottom caption border and subtle paper aging texture, with the inner square photo window filled in pure solid chroma green (#00FF00) AND the outside background in pure solid chroma green (#00FF00) so any archival photo can be masked cleanly inside. Crisp edges, zero cast shadow, no text.
```

### 4.6 Cream Masking Tape Strip Set (4 Variations)
- **File name**: `prop_masking_tape_set.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Top-down photorealistic studio cutout of 4 separate slightly translucent cream paper masking tape strips (#E5D9BC) arranged horizontally with generous spacing, showing subtle crinkled paper texture and torn jagged ends, isolated on a pure solid flat chroma green background (#00FF00), zero cast shadows, no text.
```

### 4.7 Glossy Red Pushpin (Top-3/4 View)
- **File name**: `prop_red_pushpin.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Macro photorealistic studio cutout of a single classic glossy crimson-red plastic map thumbtack pushpin (#C82323) viewed from a crisp 3/4 overhead angle, subtle warm specular highlight on the rounded pin head and tiny steel pin tip visible beneath. Isolated on a pure solid flat chroma green background (#00FF00), zero cast shadow, no text.
```

### 4.8 Blank Tear-Off Desk Calendar Pad
- **File name**: `prop_desk_calendar_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Front straight-on photorealistic studio cutout of a classic South Asian white paper wall/desk tear-off daily calendar pad with crimped paper tear perforation strip at top, thin vintage black ornamental inner border box, and completely blank white center ready for code-overlaid red dates. Isolated on a pure solid flat chroma green background (#00FF00), zero cast shadow, no text.
```

### 4.9 Curled-Corner Dark Blueprint Canvas Sheet
- **File name**: `prop_blueprint_curled_frame.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Top-down photorealistic cutout of a wide rectangular dark charcoal-sepia matte technical drafting sheet (#1C1712) with subtle faint beige grid lines and all four corners slightly curled upward showing the cream paper underside, completely empty dark center ready for overlaid 3D diagrams or maps. Isolated on a pure solid flat chroma green background (#00FF00), zero shadow, no text.
```

---

## SECTION 5: HERO DESK OBJECTS, VINTAGE CRT & 3D TABLETOP DIORAMA PROPS

### 5.1 Heavy Brushed Brass Padlock & Skeleton Key
- **File name**: `prop_brass_padlock_key.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic cinematic studio cutout of a solid heavy vintage brushed-brass rectangular padlock with brushed steel shackle resting flat at a slight 3/4 elevated angle, paired separately beside a classic weathered metallic key (with generous separation between padlock and key). Warm tungsten specular highlights, rich tactile metal scratches, isolated on a pure solid flat chroma green background (#00FF00), zero cast shadow, no text.
```

### 5.2 Classic Black & Gold Fountain Pen (Desk Angle)
- **File name**: `prop_fountain_pen_luxury.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic studio cutout of a classic vintage glossy black resin fountain pen with intricate engraved gold nib and gold clip bands, angled diagonally at 35 degrees to rest naturally across a treaty document on a wooden desk. Warm studio highlight along barrel, isolated on a pure solid flat chroma green background (#00FF00), zero shadow, no text.
```

### 5.3 Dark Vintage CRT Television (Screen Masked Green)
- **File name**: `prop_vintage_crt_tv.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Front straight-on photorealistic studio cutout of a weathered 1980s dark charcoal-grey boxy CRT broadcast monitor television with subtle side control knobs and silver speaker grille along bottom edge, resting flat. The curved inner glass television screen is filled with pure solid flat chroma green (#00FF00), and the outer background is pure solid flat chroma green (#00FF00) so archival video clips can play cleanly inside the TV bezel. Warm dim studio lighting, zero text or brand logos.
```

### 5.4 Dark Diplomatic Passport / Classified Folder Cover (Blank)
- **File name**: `prop_passport_blank_dark.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Top-down 3/4 photorealistic studio cutout of a closed dark espresso-black textured leatherette official passport booklet with subtle golden foil corner embossing and completely blank cover center (ready for code-overlaid title and crimson stamp). Crisp book edge detail, isolated on a pure solid flat chroma green background (#00FF00), zero shadow, no text.
```

### 5.5 Matte 3D Tabletop Miniature Sluice Barrage / Dam Model
- **File name**: `prop_diorama_barrage_white.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic architectural scale-model studio cutout of a minimalist matte off-white 3D-printed/cardboard miniature river barrage bridge with 10 clean vertical sluice gate pillars, viewed from a 40-degree elevated isometric tabletop angle. Soft warm directional studio lighting with crisp clean edges, matte plaster/cardboard texture, isolated on a pure solid flat chroma green background (#00FF00), zero cast shadow, no text.
```

### 5.6 Matte 3D Tabletop Miniature Paper-Slot Stand Holder
- **File name**: `prop_diorama_slot_holder.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic architectural scale-model studio cutout of a minimalist matte off-white wooden/cardboard miniature U-shaped vertical display card holder frame with two slotted side posts, viewed from a 35-degree elevated front tabletop angle (designed to hold a white treaty card sliding in vertically). Warm matte studio finish, isolated on a pure solid flat chroma green background (#00FF00), zero shadow, no text.
```

### 5.7 Folded White Paper Tabletop Place-Name Tent Sign (Blank)
- **File name**: `prop_diorama_tent_label_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic macro studio cutout of a tiny minimalist folded thick off-white matte cardstock triangular tent sign (tabletop architectural label marker) viewed from a 35-degree elevated front angle, completely blank smooth front face ready for Bangla river or city names. Warm directional light, isolated on a pure solid flat chroma green background (#00FF00), zero cast shadow, no text.
```

### 5.8 Terraced Architectural Cardboard Mountain Relief Module
- **File name**: `prop_diorama_terraced_hills.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic architectural scale-model studio cutout of stepped/terraced contour-cut dark brown matte cardboard mountain peaks (#4A311E) topped with layered matte off-white snow caps (#D4D6D4), viewed from a 40-degree elevated tabletop angle. Crisp layered topographic step edges, warm studio spotlight, isolated on a pure solid flat chroma green background (#00FF00), zero background shadow, no text.
```
