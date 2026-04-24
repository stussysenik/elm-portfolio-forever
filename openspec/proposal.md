# Proposal: Elm Portfolio Forever — Editorial Minimalist Rewrite

## Summary
Full rewrite of portfolio-forever from SvelteKit to Elm 0.19.1, preserving all content, routes, and design system while elevating the aesthetic toward minimalist luxury with editorial gravitas.

## Aesthetic Direction

**Core Philosophy:** *"The medium is the message"* — the portfolio itself demonstrates craft through precision, restraint, and intentional typography.

**Visual Language:**
- **Minimalist luxury**: Ample negative space, restrained color palette, every element earns its place
- **High contrast**: Deep blacks against warm whites, ink-dark text on bone backgrounds
- **Editorial**: Magazine-quality typography hierarchy, classical proportions
- **Professional**: No decorative noise, content-forward, grid-based alignment
- **Textured**: Subtle grain, paper-like surfaces, tactile borders rather than flat fills
- **Geometric**: Rigorous grid system, mathematical spacing ratios (golden ratio / 1.618)

**SDF Integration (Challenge):**
- Use Signed Distance Fields for the hero visual: a morphing geometric shape rendered via WebGL through Elm ports
- Multi-SDF space for the logo mark: smooth union of circle + rectangle creating a distinctive monogram
- Deterministic animation tied to global time — frame-perfect, resolution-independent

## Architecture

**Elm Application Pattern:**
- `Browser.application` for routing (12+ routes)
- Centralized `Model` with opaque types for Theme, Font, Matrix, NavParadigm
- Message-based state updates following The Elm Architecture
- Ports for: localStorage (theme/font persistence), scroll behavior, WebGL canvas, clock

**Route Structure:**
```
/           → Home (hero + sections)
/works      → Project grid with live embeds
/talks      → Speaking engagements list
/likes      → Curated bookmarks
/blog       → Short notes
/gifts      → Creative exchange
/cv         → Structured timeline
/process    → Methodology (ASCII art steps)
/terminal   → CLI-inspired interface
/media      → Media collection
/academia   → Research & re:mix
```

**Navigation System:**
- Default: Hybrid nav (fixed header, accordion dropdown, mobile-optimized)
- Alternative: Sidebar nav (220px fixed left on desktop)
- Footer: Terminal status bar floating at bottom with theme/font controls

**Theme Engine:**
- 6 themes as data attributes on `<html>`
- CSS custom properties for all tokens — Elm does not manage styles imperatively
- Theme transitions via CSS `transition` on `background-color` and `color`
- Matrix modes (minimalist, brutalist, night-vision) as orthogonal intensity axis

**Typography:**
- 9 switchable fonts via data attribute
- Fluid typography using `clamp()` — Elm generates no inline font sizes
- Editorial hierarchy: display → 2xl → xl → lg → base → sm → xs

## Implementation Plan

### Phase 1: Bones (Foundation)
1. Initialize Elm project with `Browser.application`
2. Build `Route.elm` — URL parsing for all 12 routes
3. Build `Theme.elm` — opaque types for Theme/Font/Matrix
4. Port all content data from TypeScript to `Data.Content.elm`
5. Create `index.html` + `main.js` + `style.css` entry points

### Phase 2: Navigation & Layout
1. Build NavHybrid component (default navigation)
2. Build NavSidebar component (desktop alternative)
3. Build terminal footer with theme/font switchers
4. Build command palette (keyboard-driven, vim-style sequences)
5. Implement layout switching via global state

### Phase 3: Pages
1. Home — Hero with SDF visual, section previews
2. Works — Grid of projects with category badges
3. Talks / CV / Likes / Blog / Gifts / Process / Terminal / Media / Academia
4. All pages share consistent section header pattern

### Phase 4: Polish
1. WIP banner with Prague clock
2. Reader mode toggle (`r` key)
3. Debug grid overlay (Ctrl+Shift+Alt+D)
4. Accessibility: focus-visible, reduced-motion, semantic HTML
5. SDF hero via WebGL + Elm ports

## Non-goals
- No Convex backend integration (static site only)
- No admin dashboard (out of scope)
- No real-time subscriptions
- No pixel engine / animated backgrounds (replaced by single SDF hero)
- No CubeShell 3D view (editorial minimalism rejects novelty for its own sake)

## Success Criteria
- [ ] `elm make` compiles with zero errors
- [ ] All 12 routes render with correct content
- [ ] Theme switcher cycles through 6 themes instantly
- [ ] Font switcher cycles through 9 fonts
- [ ] Navigation works on mobile (320px) and 6K desktop
- [ ] Keyboard shortcuts: `T` theme, `F` font, `/` command palette
- [ ] SDF hero renders via WebGL port
- [ ] WCAG AA contrast ratios on all themes
