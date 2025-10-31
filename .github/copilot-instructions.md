# Copilot Instructions

## Project Overview
This is a **Tailwind CSS static website project** with Docker containerization. The project follows a minimalist setup for rapid HTML prototyping with utility-first CSS styling.

## Architecture & File Structure
- **`index.html`** - Main HTML file with Tailwind classes applied directly
- **`scr/input.css`** - Tailwind source file (note: directory is `scr/` not `src/`)
- **`tailwind.config.js`** - Tailwind configuration targeting `*.html` files in root
- **`postcss.config.js`** - PostCSS setup with Tailwind and Autoprefixer
- **`Dockerfile`** - Multi-stage build that compiles CSS and serves with `serve`

## Development Patterns

### CSS Architecture
- **Direct Tailwind classes in HTML** - No custom CSS components, uses utility classes exclusively
- **CSS compilation path**: `scr/input.css` → `dist/output.css` (via Tailwind CLI)
- **Content scanning**: Tailwind scans `"./*.html"` in root directory only

### Build Process
The project uses **Tailwind CLI** (not npm scripts) for CSS compilation:
```bash
npx tailwindcss -i ./scr/input.css -o ./dist/output.css
```

### Docker Workflow
- **Base**: `node:22-alpine` for lightweight builds
- **Dependencies**: Installs Tailwind, PostCSS, Autoprefixer via npm
- **Serving**: Uses `serve` package to host static files
- **Build**: CSS compilation happens during Docker build, not runtime

## Key Conventions

### HTML Structure
- Uses **semantic sections** (like `services` ID) with descriptive IDs
- **Responsive-first**: `grid-cols-1 sm:grid-cols-2 lg:grid-cols-3` pattern
- **Hover states**: Consistent `hover:shadow-lg transition-shadow duration-300`
- **Color scheme**: Gray-based with accent colors (blue, green, yellow)

### Tailwind Customization
- **Minimal config** - Uses default Tailwind theme without extensions
- **No custom plugins** or component definitions
- **Content paths** are root-level HTML files only

## Critical Notes
- **Directory typo**: Source CSS is in `scr/` (not `src/`)
- **No build scripts** in package.json - relies on Tailwind CLI
- **Static hosting** - Designed for simple HTTP serving, not dynamic content
- **Single HTML file** approach - Add new pages as separate `.html` files in root

## Working with This Codebase
1. **Adding content**: Modify `index.html` directly with Tailwind classes
2. **Styling changes**: Edit classes in HTML or add custom CSS to `scr/input.css`
3. **New pages**: Create additional `.html` files in root (auto-detected by Tailwind)
4. **Local development**: Use Docker or run Tailwind CLI + any static server
5. **Deployment**: Build Docker image or compile CSS and serve `index.html`

## CI/CD Pipeline
- **GitHub Actions**: Automatic build, test, and deploy on push to main
- **Docker Hub**: Auto-push images with latest and commit SHA tags
- **Health Checks**: Container health monitoring included
- **Environment**: Production deployment via docker-compose