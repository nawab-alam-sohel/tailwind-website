# 🚀 Development Guide - Hot Reload Setup

## 🔥 Live Development (Hot Reload)

### Method 1: Local Development (Recommended)
```bash
# Install dependencies
npm install

# Start development server with hot reload
npm run dev-server
```
✅ **Opens**: http://localhost:3000  
✅ **Features**: Auto-reload on file changes, Tailwind CSS watch mode

### Method 2: Docker Development
```bash
# Start development container
docker-compose -f docker-compose.dev.yml up --build dev
```
✅ **Opens**: http://localhost:3000  
✅ **Features**: Volume mounting, hot reload in container

### Method 3: VS Code Tasks (Easiest)
1. Press `Ctrl + Shift + P`
2. Type `Tasks: Run Task`
3. Select `Start Development Server`

## 🎯 What Happens:
- **HTML changes** → Instant browser reload
- **CSS changes** → Tailwind recompiles → Auto reload
- **New Tailwind classes** → Auto-detected and compiled

## 🛠️ VS Code Integration:

### Quick Start:
- `F5` → Launch Chrome with debugging
- `Ctrl + Shift + P` → "Tasks: Run Task" → "Start Development Server"

### File Watching:
- `index.html` changes → Live reload
- `scr/input.css` changes → CSS rebuild + reload
- `tailwind.config.js` changes → Full rebuild + reload

## 📁 Development URLs:
- **Development**: http://localhost:3000 (hot reload)
- **Production**: http://localhost:3001 (static)

## 🔧 Available Commands:
```bash
npm run dev-server    # Start development with hot reload
npm run dev           # Only watch CSS changes
npm run serve         # Only serve files (no CSS watch)
npm run build         # Build for production
```

## 💡 Pro Tips:
1. Keep `npm run dev-server` running while coding
2. Use VS Code's integrated terminal for best experience
3. Install "Live Server" VS Code extension for additional features
4. Use browser dev tools alongside VS Code debugging

## 🚨 Troubleshooting:
- Port 3000 busy? Change port in package.json serve script
- CSS not updating? Check if `dist/output.css` exists
- Browser not reloading? Clear cache (Ctrl + F5)