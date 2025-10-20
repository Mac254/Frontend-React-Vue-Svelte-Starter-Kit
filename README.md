# 🚀 Steve's Universal Framework Starter

A powerful, unified CLI tool to scaffold modern web projects with **Svelte**, **Vue**, or **React** in seconds. Includes pre-configured components, Tailwind CSS, GSAP animations, and best practices out of the box.

## Features

✨ **One Command, Three Frameworks**
- Create Svelte, Vue, or React projects with a single command
- Consistent project structure across all frameworks
- Zero configuration needed

📦 **Pre-configured Setup**
- Vite for lightning-fast development
- Tailwind CSS for utility-first styling
- GSAP for smooth animations
- PostCSS + Autoprefixer

🎯 **Demo Components Included**
- **Header**: Animated entrance with GSAP
- **Counter**: State management with scale animations
- **TodoList**: Full CRUD operations (Add, Edit, Delete, Toggle)

🎨 **Framework-Specific Colors**
- Svelte: Blue theme
- Vue: Green theme
- React: Purple theme

## Installation

### Option 1: Global Command (Recommended)

Save the script to `/usr/local/bin/steve-svelte`:

```bash
sudo nano /usr/local/bin/steve-svelte
# Paste the script content, then Ctrl+X to save
chmod +x /usr/local/bin/steve-svelte
```

Now use it from anywhere:
```bash
steve-svelte myapp svelte
```

### Option 2: Local Script

Save as `setup.sh` in your projects directory:

```bash
chmod +x setup.sh
./setup.sh myapp svelte
```

## Quick Start

### Create a New Project

```bash
# Svelte
steve-svelte myapp svelte

# Vue
steve-svelte myapp vue

# React
steve-svelte myapp react
```

### Start Development

```bash
cd myapp
pnpm dev
```

Open [http://localhost:5173](http://localhost:5173) in your browser.

## Project Structure

```
myapp/
├── public/                 # Static assets
├── src/
│   ├── components/        # Reusable components
│   │   ├── Header.{ext}
│   │   ├── Counter.{ext}
│   │   └── TodoList.{ext}
│   ├── pages/             # Page components
│   ├── lib/               # Utility functions
│   ├── main.{js/jsx}      # Entry point
│   └── App.{svelte/vue/jsx}
├── styles/
│   └── tailwind.css       # Tailwind styles
├── index.html             # HTML template
├── vite.config.js         # Vite configuration
├── tailwind.config.cjs    # Tailwind configuration
├── postcss.config.cjs     # PostCSS configuration
└── package.json           # Dependencies
```

## Available Scripts

```bash
# Development server
pnpm dev

# Build for production
pnpm build

# Preview production build
pnpm preview
```

## Path Aliases

Use convenient aliases for imports:

```javascript
// Instead of: import Header from '../../../components/Header'
import Header from '@components/Header'
import { utils } from '@lib/utils'
import Home from '@pages/Home'
```

Available aliases:
- `@components` → `./src/components`
- `@pages` → `./src/pages`
- `@lib` → `./src/lib`

## Included Dependencies

### Core
- **Svelte 4.0** / **Vue 3.4** / **React 18.2**
- **Vite 5.0** - Next generation build tool
- **Tailwind CSS 3.4** - Utility-first CSS framework

### Development
- **PostCSS 8.5** - CSS transformation tool
- **Autoprefixer 10.4** - Vendor prefix handler
- **GSAP 3.12** - Professional animation library

## Component Examples

### Counter Component

Each framework includes an interactive counter that demonstrates:
- State management
- Event handling
- GSAP animations (scale effect on increment)

### TodoList Component

Full-featured todo application showing:
- Add new items (with Enter key support)
- Toggle completion status
- Delete items
- Conditional styling

### Header Component

Animated header with:
- GSAP entrance animation (fade + slide)
- Responsive navigation area
- Framework-specific branding

## Tailwind CSS Usage

All projects come with Tailwind CSS pre-configured:

```html
<!-- Svelte -->
<div class="text-2xl font-bold text-blue-600">Hello</div>

<!-- Vue -->
<div class="text-2xl font-bold text-green-600">Hello</div>

<!-- React -->
<div className="text-2xl font-bold text-purple-600">Hello</div>
```

## GSAP Animations

GSAP is ready to use for smooth animations:

```javascript
// Svelte
import gsap from "gsap";
gsap.to(".element", { opacity: 0, duration: 1 });

// Vue
import gsap from "gsap";
gsap.from(".element", { y: 20, duration: 0.5 });

// React
import gsap from "gsap";
gsap.to(ref.current, { scale: 1.1, duration: 0.2 });
```

## Framework Comparison

| Feature | Svelte | Vue | React |
|---------|--------|-----|-------|
| Bundle Size | Smallest | Small | Medium |
| Learning Curve | Gentle | Easy | Moderate |
| Reactivity | Reactive | Reactive | Hooks |
| File Extension | `.svelte` | `.vue` | `.jsx` |
| Main Color | Blue | Green | Purple |

## Troubleshooting

### Command not found: steve-svelte
Make sure the script is executable and in your PATH:
```bash
which steve-svelte
chmod +x /usr/local/bin/steve-svelte
```

### pnpm not installed
Install pnpm globally:
```bash
npm install -g pnpm
```

### Port 5173 already in use
Vite will automatically use the next available port. Check the terminal output.

### Dependencies installation fails
Try clearing the cache:
```bash
pnpm store prune
pnpm install
```

## Development Tips

1. **Hot Module Replacement (HMR)**: Changes are reflected instantly without page reload
2. **Component Composition**: Break UI into small, reusable components
3. **Use Path Aliases**: Keep imports clean and maintainable
4. **GSAP Animations**: Add smooth transitions for better UX
5. **Tailwind Classes**: Combine classes for responsive, beautiful designs

## File Naming Conventions

- **Svelte components**: `Header.svelte`
- **Vue components**: `Header.vue`
- **React components**: `Header.jsx`

## Production Build

```bash
pnpm build
```

Creates an optimized build in the `dist/` folder. Deploy to any static hosting service.

## Next Steps

1. Explore the demo components in `src/components/`
2. Modify `src/App.{ext}` to create your layout
3. Add new components following the existing patterns
4. Check framework documentation:
   - [Svelte Docs](https://svelte.dev/docs)
   - [Vue Docs](https://vuejs.org/)
   - [React Docs](https://react.dev/)

## License

This starter template is free to use and modify.

## Support

For issues or questions about:
- **The starter**: Check the included components
- **Frameworks**: Visit official documentation
- **Tooling**: Visit Vite, Tailwind, or GSAP docs

---

Happy coding! 🎉 Start building amazing web applications with your framework of choice.