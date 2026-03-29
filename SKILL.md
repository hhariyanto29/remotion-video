# SKILL.md - Remotion Video Framework Skill

## 🎥 Overview
Skill untuk menggunakan Remotion - framework untuk membuat video secara programmatis dengan React.

## 📋 Prerequisites
- Node.js ≥16 atau Bun 1.0.3
- Git (untuk version control)
- OpenClaw dengan akses exec tool

## 🚀 Quick Start

### 1. Create New Remotion Project
```bash
npx create-video@latest my-video-project
cd my-video-project
npm run dev
```

### 2. Install in Existing Project
```bash
npm install remotion
# Setup video.config.ts dan komponen React
```

## 📁 Skill Structure
```
remotion-video/
├── SKILL.md                    # This file
├── scripts/
│   ├── create-project.sh      # Create new Remotion project
│   ├── render-video.sh        # Render video dengan parameters
│   └── templates/             # Video templates
├── examples/
│   └── hello-world/          # Contoh project
└── docs/
    ├── getting-started.md
    └── api-reference.md
```

## 🔧 Scripts

### `scripts/create-project.sh`
```bash
#!/bin/bash
# Create new Remotion project
npx create-video@latest $1
cd $1
npm install
```

### `scripts/render-video.sh`
```bash
#!/bin/bash
# Render video dengan parameters
npx remotion render <entry-point> <composition-id> <output-file> [options]
```

## 🎬 Common Use Cases

### 1. Social Media Content
```javascript
// Buat video untuk Instagram/TikTok
npx remotion render src/index.tsx InstagramStory output.mp4
```

### 2. Data Visualization Videos
```javascript
// Generate video dari data
npx remotion render src/index.tsx ChartVideo output.mp4 --props='{"data": [...]}'
```

### 3. Automated Reports
```javascript
// Weekly report video
npx remotion render src/index.tsx WeeklyReport output.mp4 --props='{"week": 12}'
```

## 📊 Integration with OpenClaw

### Google Sheets Integration
```bash
# Pull data from Google Sheets → Remotion video
node scripts/fetch-sheet-data.js | npx remotion render ...
```

### Cron Jobs for Automation
```bash
# Daily video generation
0 9 * * * cd /path/to/remotion-project && npm run render:daily
```

## 🔗 Resources
- **Official Docs:** https://www.remotion.dev/docs
- **GitHub:** https://github.com/remotion-dev/remotion
- **Examples:** https://github.com/remotion-dev/remotion/tree/main/packages/templates
- **Discord:** https://remotion.dev/discord

## ⚠️ License Note
Remotion has a special license and requires obtaining a company license in some cases. Read the [LICENSE](https://github.com/remotion-dev/remotion/blob/main/LICENSE.md) for details.

## 🛠️ Development Workflow

### 1. Development Mode
```bash
npm run dev
# Buka http://localhost:3000
```

### 2. Preview Composition
```bash
npx remotion preview
```

### 3. Render Video
```bash
npx remotion render src/index.tsx HelloWorld out.mp4
```

### 4. Server-Side Rendering (SSR)
```bash
npx remotion lambda render ...
```

## 📝 Best Practices
1. **Keep components small** - Reusable video components
2. **Use TypeScript** - Better type safety for video props
3. **Optimize assets** - Compress images/videos before rendering
4. **Cache renders** - Reuse rendered frames when possible
5. **Monitor performance** - Track render times and optimize

## 🔄 Update This Skill
```bash
cd /root/.openclaw/workspace/remotion-video
git add .
git commit -m "Update skill documentation"
git push origin main
```

---
**Maintained by:** Jane (OpenClaw Assistant)
**GitHub Repo:** https://github.com/hhariyanto29/remotion-video
**Last Updated:** 2026-03-29