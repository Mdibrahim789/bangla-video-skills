# Asset Pack — Bangla Cinematic Tactile-Desk & Archival Collage Documentary (v2.0)

> **IMPORTANT REMINDER FOR EVERY IMAGE GENERATION**
> Whenever you generate any asset below in your image generator:
> 1. **ALWAYS paste the STYLE LOCK paragraph** at the very start of every prompt.
> 2. **ALWAYS attach 2–3 reference screenshots** from our 16:9 documentary reference list as style references.
> 3. For recurring archival figures or physical desk objects, **ALWAYS attach your approved master sheet** so paper warmth, lighting angle, and monochrome film contrast stay 100% consistent across the entire documentary.
> 4. Every isolated prop uses a **plain solid chroma background color that does NOT appear on the object** (`#00FF00` chroma green or `#FF00FF` magenta) with zero cast shadows on the background so you can key it cleanly to transparent PNG in `assets/images/` and composite directional shadows in HyperFrames.

---

## STYLE LOCK PARAGRAPH (Paste at the start of every prompt)

```text
STYLE LOCK: Prestige 16:9 cinematic investigative documentary aesthetic (1920x1080, 24fps film look). Tactile, physical, authentic editorial realism spanning two complementary surfaces: (A) warm tungsten-lit dark mahogany wood (#361E11), aged brown corkboard (#342214), and deep cinema shadows (#140B06); and (B) crisp crumpled off-white archival paper (#ECEDEB) and subtle vintage graph paper (#E6E2CE). Materials feel hand-touched and photographic: aged cotton manuscripts, vintage newsprint, matte architectural clay/cardboard miniature models, brushed brass, vintage Bakelite, and crisp 35mm monochrome/sepia archival photography. Subtle authentic film grain, zero cartoon outlines, zero neon cyber colors, zero glossy plastic CGI look, zero UI widgets, zero watermarks. For isolated props: full object centered with generous margin, nothing cropped, clean studio lighting, pure solid flat unlit chroma background color with zero background shadows and no text unless specified as blank paper.
```

---

## SECTION 1: BUILT IN CODE (HyperFrames HTML / SVG / GSAP — Do NOT Generate as Images)

Build these programmatically inside HyperFrames sub-compositions (`compositions/*.html`) using HTML/SVG + GSAP paused timelines + local `d3-geo` TopoJSON (`assets/geo/`) so typography stays razor-sharp, Bangla Unicode renders flawlessly, and animations remain 100% seek-safe at 24fps:

| Element | HyperFrames Implementation | Module / Composition File |
|---|---|---|
| 3-Mode Real Geographic Maps (Parchment Vector / Ghost-Overlay / Diorama) | Local `d3-geo` + Natural Earth 10m TopoJSON (`assets/geo/`) styled per mode (`#F2ECE0`/`#3A6680`, `#F5E8C8` glowing coast, or matte layered SVG diorama) | `compositions/scene-editorial-map.html` |
| Depth-Masked Giant Poster Typography | `<div class="poster-type">` (`Anton`/`Montserrat Black`, `176px`) placed at lower `z-index` directly behind transparent cutout portrait PNG | `compositions/scene-depth-portrait.html` |
| Animated Yellow & Crimson Highlighter Sweeps | SVG/HTML `scaleX(0 -> 1)` via GSAP (`transformOrigin: "left center"`) with `mix-blend-mode: multiply` | `compositions/fx-highlighter.html` |
| Glowing Intelligence Memo Spotlight | Full-frame dark scrim (`rgba(0,0,0,0.58)`) with crisp animated `clip-path` or SVG mask cutout illuminating target quote box | `compositions/fx-memo-spotlight.html` |
| Corkboard Red Strings, ECG Pulse & Map Route Arrows | SVG `<path>` (`#C82323` / `#A82020`) animated deterministically via GSAP `strokeDashoffset` | `compositions/fx-vector-paths.html` |
| Poetic Centered Bangla Beat Lines & 3-Column Trait Spread | HTML/CSS using local `@font-face` (`assets/fonts/HindSiliguri-Bold.woff2`, `TiroBangla-Regular.woff2`) with GSAP `autoAlpha` & subtle shadow | `compositions/ui-poetic-bangla.html` |
| Black Chapter Cards, Vertical Paper-Tear Date & Concept Titles | `#000000` or `#D8DADB` scenes with local `Space Grotesk` (`0.22em`) or tight bold `Montserrat` (`-0.04em`), editable via `data-var-text` | `compositions/scene-chapter-card.html` |
| Typewriter Character Reveal & Newspaper/Card Text | Local `Courier Prime` / `Newsreader` rendered onto blank paper/platen templates via stepped GSAP timeline | `compositions/scene-typewriter.html` |
| Lower-Third Bio Plaque & Discreet Source Credits | Clean dark charcoal plaque (`#2B3136`) + `20px` `#B8AFA0` attribution (`প্রতীকী মডেল`, `স্থান, সাল · সোর্স`) | `compositions/ui-editorial-meta.html` |
| Super-8 Rounded Matte & Warm Spotlight Vignette | CSS/SVG rounded aperture mask + radial tungsten gradient (footage grain/grade applied via `npx hyperframes media-treatment`) | `compositions/overlay-cinema-matte.html` |

---

## SECTION 2: STUDIO & PAPER BACKGROUNDS (Full-Bleed 16:9)

### 2.1 Dark Mahogany Wood Investigator Desk (Overhead)
- **File name**: `bg_desk_mahogany_clean.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Full-bleed 16:9 pure 90-degree top-down photograph of a rich dark antique mahogany wood desk surface (#361E11 center fading to #1A0E08 dark vignette edges). Fine realistic horizontal wood grain, subtle natural wear and warm satin sheen under a soft centered overhead warm tungsten spotlight. Completely empty desk surface, zero objects, zero text, edge-to-edge 16:9.
```

### 2.2 Crisp Crumpled Off-White Archival Paper Canvas (Light Polarity)
- **File name**: `bg_paper_archival_offwhite.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Full-bleed 16:9 flat top-down macro photograph of a clean off-white archival paper sheet (#ECEDEB) with subtle natural vertical paper fold crease, delicate organic paper fibers, tiny subtle vintage ink specks, and soft even studio lighting. Completely clean blank paper background ready for placing B&W cutout portraits, quotes, and fanning documents, zero text, edge-to-edge 16:9.
```

### 2.3 Vintage Cream Graph-Grid Drafting Paper Canvas
- **File name**: `bg_paper_graph_grid.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Full-bleed 16:9 flat top-down macro photograph of an aged warm cream archival square-grid graph paper sheet (#E6E2CE) with faint delicate pale grey-green ruled grid lines, subtle organic paper crinkle texture, and soft warm studio lighting. Completely blank ready for collages, stamps, and typography, zero text, edge-to-edge 16:9.
```

### 2.4 Engraved Antique Map Dark Wood Tabletop
- **File name**: `bg_desk_engraved_map.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Full-bleed 16:9 top-down cinematic photograph of a dark walnut wooden table surface with delicate vintage cartographic river lines, coastlines, and antique topographic contour engravings lightly etched in muted warm bronze-tan (#6E5238) into the dark wood grain (#2A180D). Warm dim overhead key light, atmospheric vignette, zero objects, zero text labels, edge-to-edge 16:9.
```

### 2.5 Dark Textured Investigative Corkboard
- **File name**: `bg_corkboard_dark.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Full-bleed 16:9 straight-on macro studio photograph of a dark aged brown natural cork pinboard (#342214) with rich organic granular cork texture, moody warm center illumination falling off into deep espresso shadows at all four corners (#140C07). Completely clean empty surface ready for pinning clippings and red strings, zero pins, zero text, edge-to-edge 16:9.
```

### 2.6 Top-Down Researcher Workspace Frame (Empty Center for Taped Blueprint)
- **File name**: `bg_workspace_desk_frame.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Full-bleed 16:9 pure 90-degree overhead flat-lay photograph of a weathered antique dark-brown wooden researcher's desk with warm dramatic studio lighting. Arranged neatly ONLY along the outer left, right, and corner margins are authentic investigative tools: stacked leather-bound notebooks and open reference book at bottom-left, classic fountain pen and round wire-rim eyeglasses on mid-left, open dark matte laptop angled at top-right, small glass inkwell and spiral notepad at bottom-right. The entire central rectangular area (middle 60% of the frame) is completely clear dark wood so a taped diagram sheet can be placed there in post-production. Zero text on desk, cinematic vignette, 16:9.
```

---

## SECTION 3: ARCHIVAL SILHOUETTE & CUTOUT SUBJECTS (Original Figures — Zero Cartoons)

### 3.1 Original Archival Investigator Silhouette Sheet (Back, 3/4, Side Views)
- **File name**: `char_archival_investigator_sheet.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Editorial 1960s monochrome sepia-warm archival photographic reference sheet showing three authentic back-and-side silhouette views (back view leaning slightly forward as if reading a desk paper, 3/4 rear-shoulder view writing with a pen, and side profile view holding a dossier) of one original fictional mid-century South Asian male academic researcher wearing a classic tailored dark tweed wool suit jacket, white collared shirt, and neat combed dark hair. Warm golden rim light along shoulders and hair edges, deep charcoal shadows, authentic 35mm vintage film grain, waist-up framing nothing cropped at shoulders, evenly spaced in one horizontal row on a pure solid flat chroma green background (#00FF00), zero cast shadows, no text.
```

### 3.2 Foreground Cutout Pose: Researcher Inspecting Paper (Rear 3/4 View)
- **File name**: `char_investigator_reading.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Using the exact same original mid-century researcher from the attached reference sheet (tailored dark wool suit jacket, neat dark hair, warm 1960s sepia-tinted archival photo look), waist-up rear 3/4 view leaning gently forward to the left as if studying a document on a wooden desk, warm golden tungsten rim light catching shoulder and hair edge. Authentic 35mm photographic texture, sharp cutout silhouette, isolated on a pure solid flat chroma green background (#00FF00), zero background shadow, no text.
```

### 3.3 Foreground Cutout Pose: Monochrome Author Typing at Vintage Typewriter
- **File name**: `char_author_typing_bw.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Authentic 1940s high-contrast black-and-white archival editorial photograph cutout of an original fictional mid-century male writer in a worn tweed blazer and collared shirt sitting in 3/4 profile facing right, focused intensely while typing on a classic heavy black mechanical typewriter. Crisp vintage newspaper halftone-film grain, sharp cutout silhouette, waist-up including full typewriter, isolated on a pure solid flat chroma green background (#00FF00), zero background shadow, no text.
```

### 3.4 Foreground Cutout: Silhouette Hand Slamming Rubber Stamp
- **File name**: `prop_hand_slam_stamp_bw.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] High-contrast monochrome 1950s archival photo-cutout of a closed human fist gripping the wooden handle of a vintage office rubber stamp coming straight down from the bottom-right foreground as if slamming a stamp onto paper. Crisp slightly soft foreground motion aesthetic, sharp edges, isolated on a pure solid flat chroma green background (#00FF00), zero background shadow, no text.
```

---

## SECTION 4: TACTILE PAPER, TYPEWRITER, STAMPS & FILM OVERLAYS

### 4.1 Vintage Mechanical Typewriter Platen Macro Frame (Bottom Foreground)
- **File name**: `prop_typewriter_platen_macro.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Front straight-on macro studio photograph of the top mechanical metal typebars, glossy black ribbon spools, and rubber roller carriage of a vintage 1940s black mechanical typewriter occupying ONLY the bottom 40% of a 16:9 frame, holding a blank off-white paper sheet extending cleanly upward (with the upper 60% paper area completely blank off-white #ECEDEB ready for code-animated monospace typing). High-contrast dramatic monochrome vintage film lighting, crisp mechanical steel reflections, zero text.
```

### 4.2 Blank Cream Official Treaty / Research Paper Sheet
- **File name**: `prop_paper_official_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Top-down photorealistic studio cutout of a single slightly aged cream cotton archival document page (#ECE5D5) with subtle warm paper fiber texture, delicate thin double-line vintage decorative border near edges, completely blank interior ready for code-overlaid text. Crisp deckled edges, flat 90-degree view, isolated on pure solid chroma green (#00FF00), zero cast shadow, no text.
```

### 4.3 Blank Aged Newspaper Clipping Cutout (Torn Bottom Edge)
- **File name**: `prop_newspaper_clipping_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Top-down photorealistic studio cutout of a rectangular vintage off-white newsprint paper clipping (#DFD7C4) with subtle horizontal fold crease, faint newsprint fiber grain, crisp straight cut top/left/right edges and an authentically hand-torn ragged bottom edge, completely blank surface ready for overlaid headlines. Flat 90-degree view, isolated on pure solid chroma green (#00FF00), zero shadow, no text.
```

### 4.4 Blank Torn Cream Paper Date Strip & Vertical Tear Crack
- **File name**: `prop_torn_date_strip_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Top-down photorealistic studio cutout of a small horizontal hand-torn strip of thick rough-edged cream archival paper (#E6DCC8) with authentic fibrous ripped edges on left and right sides, completely blank surface ready for a year or date stamp. Crisp macro paper texture, isolated on pure solid chroma green (#00FF00), zero shadow, no text.
```

### 4.5 Blank Vintage Summary Index Card & Polaroid Frame
- **File name**: `prop_summary_card_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Top-down photorealistic studio cutout of a vertical portrait-oriented thick vintage cream cardstock dossier card (#EAE0C9) with gently rounded worn corners and subtle warm aged perimeter shading, completely blank face ready for bold Bangla summary text. Flat 90-degree view, isolated on pure solid chroma green (#00FF00), zero shadow, no text.
```

- **File name**: `prop_polaroid_frame_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Top-down photorealistic studio cutout of a classic off-white vintage Polaroid instant photo print frame (#F2EDE2) with wider bottom caption border and subtle paper aging, with BOTH the inner square photo window AND outer background filled in pure solid chroma green (#00FF00) so any archival photo can be masked cleanly inside. Crisp edges, zero cast shadow, no text.
```

### 4.6 Cream Masking Tape Set & Glossy Red Pushpin
- **File name**: `prop_masking_tape_set.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Top-down photorealistic studio cutout of 4 separate slightly translucent cream paper masking tape strips (#E5D9BC) arranged horizontally with generous spacing, showing subtle crinkled paper texture and torn jagged ends, isolated on pure solid chroma green (#00FF00), zero cast shadows, no text.
```

- **File name**: `prop_red_pushpin.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Macro photorealistic studio cutout of a single classic glossy crimson-red plastic map thumbtack pushpin (#C82323) viewed from a crisp 3/4 overhead angle, subtle warm specular highlight on the rounded pin head and tiny steel pin tip beneath. Isolated on pure solid chroma green (#00FF00), zero cast shadow, no text.
```

### 4.7 Weathered Crimson Rubber Stamp Ink Frame (Blank Interior)
- **File name**: `prop_stamp_crimson_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Flat graphic distressed vintage crimson-red (#B82921) rectangular rubber-stamp double-border ink frame with authentic dry-ink grain speckles and weathered broken border edges, completely empty inside ready for overlaid words like REJECTED or CLASSIFIED, angled horizontally on a pure solid flat cyan background (#00FFFF), zero text.
```

### 4.8 Dramatic Overlay Plates (Film Burn, Crimson Ink Drip, Shattered Glass)
- **File name**: `fx_film_burn_16mm_white.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Authentic 16mm analog cinema film-burn light leak texture on pure pitch-black background (#000000) for screen-blend compositing: intense glowing warm-white and subtle amber-orange overexposed celluloid flare sweeping across the left and center edge with subtle sprocket-hole ghosting along the right margin. Organic film texture, zero text, 16:9.
```

- **File name**: `fx_crimson_ink_drips.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Four dramatic vertical thick crimson-red paint/ink brush streaks (#A61C1C) dripping downward from the top edge with raw organic textured dry-brush ends and subtle wet ink drips, isolated on a pure solid flat cyan background (#00FFFF) for dramatic assassination or tragedy reveal overlays, zero text, 16:9.
```

- **File name**: `fx_shattered_glass_overlay.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Crisp high-contrast radial shattered glass spiderweb crack lines in bright pure white (#FFFFFF) on a pure pitch-black background (#000000) for screen-blend betrayal or crisis overlays, delicate fine fracture lines radiating from an off-center impact point, clean sharp edges, zero text, 16:9.
```

### 4.9 Curled-Corner Dark Blueprint Sheet & Blank Tear-Off Desk Calendar
- **File name**: `prop_blueprint_curled_frame.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Top-down photorealistic cutout of a wide rectangular dark charcoal-sepia matte technical drafting sheet (#1C1712) with subtle faint beige grid lines and all four corners slightly curled upward showing cream paper underside, completely empty dark center ready for overlaid diagrams. Isolated on pure solid chroma green (#00FF00), zero shadow, no text.
```

- **File name**: `prop_desk_calendar_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Front straight-on photorealistic studio cutout of a classic white paper tear-off daily desk calendar pad with crimped tear perforation strip at top, thin black ornamental inner border box, completely blank center ready for code-overlaid red dates. Isolated on pure solid chroma green (#00FF00), zero shadow, no text.
```

---

## SECTION 5: HERO DESK OBJECTS, MAP FLYOVER PROPS, CRT TV & 3D DIORAMA MODELS

### 5.1 Top-Down Editorial Commercial Airplane Cutout (For Parchment Map Flights)
- **File name**: `prop_airplane_topdown.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Pure 90-degree top-down overhead photorealistic editorial cutout of a sleek silver-white twin-engine commercial jetliner pointing straight right, clean metallic sheen, sharp wings and tail silhouette, isolated on pure solid chroma green (#00FF00), zero cast shadow, no airline logos or text.
```

### 5.2 Heavy Brushed Brass Padlock & Skeleton Key
- **File name**: `prop_brass_padlock_key.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic cinematic studio cutout of a solid heavy vintage brushed-brass rectangular padlock with brushed steel shackle resting at a slight 3/4 elevated angle, paired separately beside a classic weathered metallic key with generous separation. Warm tungsten highlights, isolated on pure solid chroma green (#00FF00), zero shadow, no text.
```

### 5.3 Classic Black & Gold Fountain Pen
- **File name**: `prop_fountain_pen_luxury.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic studio cutout of a classic vintage glossy black resin fountain pen with engraved gold nib and gold clip bands, angled diagonally at 35 degrees to rest across a treaty document on a wooden desk. Warm studio highlight along barrel, isolated on pure solid chroma green (#00FF00), zero shadow, no text.
```

### 5.4 Dark Vintage CRT Television (Screen Masked Green)
- **File name**: `prop_vintage_crt_tv.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Front straight-on photorealistic studio cutout of a weathered 1980s dark charcoal-grey boxy CRT broadcast television monitor with side rotary knobs and silver speaker grille along bottom edge. BOTH the curved inner glass television screen AND the outer background are filled with pure solid flat chroma green (#00FF00) so archival video clips can play cleanly inside the TV bezel. Warm dim studio lighting, zero text or logos.
```

### 5.5 Matte 3D Tabletop Diorama Models (Barrage, Slot Holder, Tent Sign, Terraced Hills)
- **File name**: `prop_diorama_barrage_white.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic architectural scale-model studio cutout of a minimalist matte off-white 3D-printed/cardboard miniature river barrage bridge with 10 clean vertical sluice gate pillars, viewed from a 40-degree elevated isometric tabletop angle. Soft warm directional studio light, matte cardboard/plaster finish, isolated on pure solid chroma green (#00FF00), zero cast shadow, no text.
```

- **File name**: `prop_diorama_slot_holder.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic architectural scale-model studio cutout of a minimalist matte off-white wooden/cardboard miniature U-shaped vertical display card holder frame with two slotted side posts, viewed from a 35-degree elevated front tabletop angle. Warm matte studio finish, isolated on pure solid chroma green (#00FF00), zero shadow, no text.
```

- **File name**: `prop_diorama_tent_label_blank.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic macro studio cutout of a tiny minimalist folded thick off-white matte cardstock triangular tent sign (tabletop architectural label marker) viewed from a 35-degree elevated front angle, completely blank front face ready for Bangla river or city names. Warm directional light, isolated on pure solid chroma green (#00FF00), zero shadow, no text.
```

- **File name**: `prop_diorama_terraced_hills.png`
- **Prompt**:
```text
[PASTE STYLE LOCK] Photorealistic architectural scale-model studio cutout of stepped/terraced contour-cut dark brown matte cardboard mountain peaks (#4A311E) topped with layered matte off-white snow caps (#D4D6D4), viewed from a 40-degree elevated tabletop angle. Crisp layered topographic step edges, warm spotlight, isolated on pure solid chroma green (#00FF00), zero background shadow, no text.
```
