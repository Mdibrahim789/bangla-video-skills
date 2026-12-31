# Bangla Video Production Skills (HyperFrames-Native)

Reusable AI Agent Skills for producing high-retention **Bangla investigative documentaries (16:9)** and **Bangla geopolitics map explainers (9:16)** using **HyperFrames** (`HTML + SVG + GSAP paused timeline`), compatible with **Antigravity**, **Claude Code**, **OpenAI Codex**, and **Claude.ai**.

---

## Included Skills

| Skill Name | Format | Visual Style | Files Inside |
|---|---|---|---|
| `bangla-cinematic-desk-documentary` | **16:9** (`1920×1080 @ 24fps`, `6–15 min`) | Dark mahogany desk, corkboard + red string, newspaper highlighters, 3D tabletop miniature diorama, archival sepia footage, minimalist black chapter cards | `SKILL.md`, `references/asset-pack.md`, `references/claude-script-prompt.md` |
| `bangla-geopolitics-map-explainer` | **9:16** (`1080×1920 @ 30fps`, `1:45–2:15`) | Vibrant color-tinted satellite-relief map, glowing white borders, anthropomorphic Country Faces, mixed-media photo cutouts, kinetic Bangla headlines & comic speech bubbles | `SKILL.md`, `references/asset-pack.md`, `references/claude-script-prompt.md` |

---

## Quick Install (ইনস্টলেশন গাইড)

### Option 1: Universal 1-Line Install (`npx skills`) — Recommended
Works automatically across **Antigravity, Claude Code, Codex, Cursor, and Windsurf**:

```bash
npx skills add Mdibrahim789/bangla-video-skills
```

### Option 2: Clone & Run 1-Click Installer (Windows / macOS / Linux)

```bash
git clone https://github.com/Mdibrahim789/bangla-video-skills.git
cd bangla-video-skills
```

**Windows (PowerShell):**
```powershell
# Install into Antigravity + Claude Code + Codex all at once:
.\install.ps1

# Or install for a specific tool only:
.\install.ps1 -Agent antigravity
.\install.ps1 -Agent claude
.\install.ps1 -Agent codex
```

**macOS / Linux:**
```bash
chmod +x install.sh
./install.sh          # Installs for all agents (or pass: antigravity | claude | codex)
```

### Option 3: Manual Installation Paths
Copy each folder inside `skills/` (keeping `SKILL.md` inside its named folder) to:

| Tool | Global Path (All Projects) | Workspace Path (Single Project) |
|---|---|---|
| **Antigravity** | `~/.gemini/config/skills/<skill-name>/` or `~/.agents/skills/<skill-name>/` | `<project>/.agents/skills/<skill-name>/` |
| **Claude Code** | `~/.claude/skills/<skill-name>/` | `<project>/.claude/skills/<skill-name>/` |
| **OpenAI Codex** | `~/.codex/skills/<skill-name>/` or `~/.agents/skills/<skill-name>/` | `<project>/.agents/skills/<skill-name>/` |

### Option 4: Claude.ai (Web / Desktop Chat)
1. Zip the desired folder (e.g., `skills/bangla-cinematic-desk-documentary/`).
2. Go to **Settings → Capabilities → Skills → Upload skill** and upload the `.zip`, **OR**
3. Create a **Claude Project** and attach `SKILL.md`, `references/asset-pack.md`, and your reference screenshots to **Project Knowledge**.

---

## End-to-End Video Production Workflow (ভিডিও বানানোর ধাপ)

1. **Generate Script**: Open a separate chat with Web Search enabled, paste `references/claude-script-prompt.md`, pick 1 of the 10 researched ideas, and get an ElevenLabs-ready Bangla voiceover script.
2. **Create Voiceover + SRT**: Generate the narration audio in ElevenLabs and export the timed `.srt` file.
3. **Generate Visual Assets**: Open `references/asset-pack.md`, paste the `STYLE LOCK` paragraph + each needed prompt into your image generator along with your reference screenshots, and save clean transparent PNGs into `assets/images/`.
4. **Build & Render in HyperFrames**: Open **Antigravity / Claude Code / Codex** (with `hyperframes` installed) and provide your voiceover, `.srt`, reference screenshots, and generated assets, then prompt:
   > *"Use `bangla-cinematic-desk-documentary` and `hyperframes` to build a 3-frame Style Test first from this voiceover and SRT, then render the full video once I approve."*
5. **Style Test → Check → Preview → Render**:
   - The agent renders 3 still frames via `npx hyperframes snapshot` side-by-side against your reference frames and waits for your approval.
   - Runs `npx hyperframes check --json` and `npx hyperframes snapshot --review`.
   - Previews via `npx hyperframes preview` and exports final `.mp4` via `npx hyperframes render`.

---

## Prerequisites
- **Node.js 18+** & **FFmpeg / FFprobe** installed on PATH (for HyperFrames rendering)
- **HyperFrames** skills installed (`npx hyperframes doctor --json` to verify)
- Local Bangla fonts placed in your project's `assets/fonts/` (`Baloo Da 2`, `Hind Siliguri`, `Tiro Bangla`, `Space Grotesk`)

---

## Repository Structure

```text
bangla-video-skills/
├── README.md
├── install.ps1
├── install.sh
└── skills/
    ├── bangla-cinematic-desk-documentary/
    │   ├── SKILL.md
    │   └── references/
    │       ├── asset-pack.md
    │       └── claude-script-prompt.md
    └── bangla-geopolitics-map-explainer/
        ├── SKILL.md
        └── references/
            ├── asset-pack.md
            └── claude-script-prompt.md
```
