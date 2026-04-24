# Portfolio Forever — Elm Edition

A minimalist, editorial portfolio built with Elm 0.19.1. Precision typography, fluid design tokens, and zero runtime exceptions.

**Live:** [portfolio-forever.vercel.app](https://portfolio-forever.vercel.app)

![Homepage screenshot](screenshots/home.png)

---

## Table of Contents

- [Why](#why)
- [How It Works](#how-it-works)
- [Tech Stack](#tech-stack)
- [Install](#install)
- [Scripts](#scripts)
- [Project Structure](#project-structure)
- [Routes](#routes)
- [Design System](#design-system)
- [Admin](#admin)
- [Deploy](#deploy)
- [License](#license)

---

## Why

Most portfolios are either bloated template jobs or over-engineered SPAs. This one is different:

- **Editorial minimalism** — Every element earns its place. No decorative noise.
- **The medium is the message** — The portfolio itself demonstrates craft through precision, restraint, and intentional typography.
- **Fully static** — No backend, no database, no runtime dependencies. Just HTML/CSS/JS.
- **Type-safe** — Elm eliminates an entire class of frontend bugs at compile time.
- **Content as code** — All data lives in `Data.Content.elm`, version-controlled and reviewable.

Originally a SvelteKit project, rewritten in Elm to embrace functional purity and zero-runtime-exception guarantees.

---

## How It Works

### Elm Architecture

The app follows [The Elm Architecture](https://guide.elm-lang.org/architecture/):

- **Model** — Single source of truth for all state (route, theme, font, UI toggles)
- **Update** — Pure functions transform model in response to messages
- **View** — HTML generated from model state

```elm
-- The core loop
update : Msg -> Model -> ( Model, Cmd Msg )
view : Model -> Document Msg
```

### Routing

`Browser.application` handles SPA routing across 12 pages. The URL parser maps paths to a `Route` union type:

```elm
type Route
    = Home | Works | Talks | Likes | Blog | Gifts
    | CV | Process | Terminal | Media | Academia | Admin
```

### State Management

No Redux, no context providers. Just a record:

```elm
type alias Model =
    { route : Route
    , theme : Theme      -- 6 themes
    , font : Font        -- 9 fonts
    , matrix : Matrix    -- 4 intensity modes
    , navParadigm : NavParadigm
    , commandPaletteOpen : Bool
    , ...
    }
```

### CSS Architecture

All styling is declarative via CSS custom properties. Elm never touches styles imperatively:

- **6 themes** switched via `data-theme` attribute
- **9 fonts** switched via `data-font` attribute
- **Fluid typography** via `clamp()` (Utopia.fyi inspired)
- **Fluid spacing** on a modular scale
- **GPU-only animations** — only `transform` and `opacity` are animated

---

## Tech Stack

| Layer | Tool |
|-------|------|
| Language | Elm 0.19.1 |
| Build | Vite 5 |
| Package Manager | Bun |
| Elm Plugin | `vite-plugin-elm` |
| Styling | Vanilla CSS (custom properties) |
| Fonts | Google Fonts (Inter, JetBrains Mono, Crimson Pro, etc.) |
| Deploy | Vercel |

---

## Install

```bash
# 1. Clone
git clone https://github.com/stussysenik/elm-portfolio-forever.git
cd elm-portfolio-forever

# 2. Install deps (uses Bun)
bun install

# 3. Install Elm binary
bunx elm-tooling install

# 4. Start dev server
bun run dev
```

Open `http://localhost:5173`

---

## Scripts

| Script | What it does |
|--------|-------------|
| `bun run dev` | Start Vite dev server with HMR |
| `bun run build` | Production build → `dist/` |
| `bun run preview` | Preview production build locally |
| `bun run check` | Type-check Elm without emitting JS |
| `bun run elm:make` | Compile Elm → `elm.js` |

---

## Project Structure

```
.
├── src/
│   ├── Main.elm                 -- App entry, model, update, view
│   ├── Route.elm                -- URL parser and route types
│   ├── Theme.elm                -- Theme, font, matrix type definitions
│   ├── Data/
│   │   └── Content.elm          -- All site content (hardcoded data)
│   ├── Components/
│   │   ├── NavHybrid.elm        -- Header + accordion nav
│   │   ├── NavSidebar.elm       -- Desktop sidebar nav
│   │   ├── Footer.elm           -- Terminal status bar
│   │   └── CommandPalette.elm   -- Keyboard-driven command overlay
│   └── Pages/
│       ├── Home.elm
│       ├── Works.elm
│       ├── Talks.elm
│       ├── CV.elm
│       ├── Likes.elm
│       ├── Blog.elm
│       ├── Gifts.elm
│       ├── Process.elm
│       ├── Terminal.elm
│       ├── Media.elm
│       ├── Academia.elm
│       ├── Admin.elm            -- Content editor & design system explorer
│       └── NotFound.elm
├── style.css                    -- All styles (design tokens + components)
├── main.js                      -- Elm init, flags, ports
├── index.html                   -- HTML shell
├── elm.json                     -- Elm dependencies
├── vite.config.js               -- Vite config
└── openspec/
    ├── config.yaml              -- Design system spec
    └── proposal.md              -- Original rewrite proposal
```

---

## Routes

| Route | Page |
|-------|------|
| `/` | Home — Hero, previews |
| `/works` | Projects with category badges |
| `/talks` | Talks & interviews |
| `/cv` | Bio, skills, tools |
| `/process` | 4-step methodology |
| `/media` | Gallery grid |
| `/academia` | Research re:mix |
| `/terminal` | Fake CLI interface |
| `/likes` | Curated bookmarks |
| `/blog` | Coming soon |
| `/gifts` | Creative exchange |
| `/admin` | **Content editor** |

---

## Design System

### Themes

Switch with `T` key or footer buttons:

| Theme | Vibe |
|-------|------|
| Minimal | Default light, warm whites |
| B&W | Japanese craft, cream paper |
| Studio | Achromatic, Swiss precision |
| Terminal | Hacker dark, cyan accent |
| Darkroom | Reference dark, blue accent |
| Carbon | IBM, blue-on-white |

### Fonts

Switch with `F` key:

Inter, Crimson Pro, JetBrains Mono, Fira Code, Space Grotesk, Rubik, IBM Plex Mono, Times New Roman, Helvetica Neue

### Matrix Modes

Orthogonal intensity axis:

- Default — Normal styling
- Minimalist — Reduced chrome
- Brutalist — 0px radius, 2px borders, mono fonts
- Night Vision — Pure black, phosphor green

### Keyboard Shortcuts

| Key | Action |
|-----|--------|
| `T` | Cycle theme |
| `F` | Cycle font |
| `/` | Open command palette |
| `R` | Toggle reader mode |
| `Esc` | Close command palette |

---

## Admin

The `/admin` page provides a visual editor for all site content:

![Admin dashboard screenshot](screenshots/admin.png)

- **Dashboard** — Stats, quick actions, IA tree
- **Profile** — Edit name, bio, location, social links
- **Works / Talks / Skills / Media** — Bulk text editing with live previews
- **Design System** — Visual reference for all CSS tokens
- **Export** — Generate Elm module or JSON from edited content

> **Note:** Changes in the admin UI are ephemeral (not persisted to disk). Use the **Export** tab to generate code you can paste back into `src/Data/Content.elm`.

---

## Deploy

This project deploys automatically via Vercel on every push to `main`.

```bash
# Deploy manually
vercel --prod
```

**Current deployment:** [portfolio-forever.vercel.app](https://portfolio-forever.vercel.app)

---

## License

Personal. Not for reuse without permission.
