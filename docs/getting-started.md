# Getting Started with Remotion

## 🎯 What is Remotion?
Remotion is a framework for creating videos programmatically using React.

## 📋 Prerequisites

### System Requirements
- **Node.js** ≥16 or **Bun** 1.0.3
- **npm** or **yarn** or **pnpm**
- **Git** (for version control)

### Verify Installation
```bash
node --version  # Should show ≥16
npm --version   # Any recent version
```

## 🚀 Quick Start Guide

### 1. Create Your First Project
```bash
# Using the OpenClaw skill script
./scripts/create-project.sh my-first-video

# Or manually
npx create-video@latest my-first-video
cd my-first-video
npm install
```

### 2. Start Development Server
```bash
npm run dev
# Open http://localhost:3000
```

### 3. Explore the Demo
- Open `src/HelloWorld.tsx` - Example composition
- Modify the text and colors
- See changes live in the browser

### 4. Render Your First Video
```bash
# Using the OpenClaw skill script
./scripts/render-video.sh /path/to/project HelloWorld output.mp4

# Or manually
npx remotion render src/index.tsx HelloWorld my-video.mp4
```

## 📁 Project Structure

```
my-first-video/
├── src/
│   ├── index.tsx              # Entry point
│   ├── HelloWorld.tsx         # Example composition
│   └── Root.tsx               # Root component
├── public/                    # Static assets
├── remotion.config.ts         # Remotion configuration
├── package.json              # Dependencies
└── tsconfig.json             # TypeScript config
```

## 🎬 Core Concepts

### 1. Compositions
A composition is a video component with fixed dimensions and duration.

```typescript
export const MyComposition: React.FC = () => {
  return (
    <AbsoluteFill style={{ backgroundColor: 'white' }}>
      <h1>Hello World!</h1>
    </AbsoluteFill>
  );
};

export const MyCompositionConfig = {
  durationInFrames: 300,  // 10 seconds at 30fps
  fps: 30,
  width: 1920,
  height: 1080,
  id: "MyComposition",
};
```

### 2. Timeline & Playback
- **Frames:** Individual images in a video
- **FPS:** Frames per second (default: 30)
- **Duration:** Total frames = durationInFrames

### 3. Props & Dynamic Content
```typescript
type VideoProps = {
  title: string;
  data: number[];
};

export const DataVideo: React.FC<VideoProps> = ({ title, data }) => {
  // Use props to create dynamic content
  return (
    <AbsoluteFill>
      <h1>{title}</h1>
      {/* Render data visualization */}
    </AbsoluteFill>
  );
};
```

## 🔧 Development Workflow

### 1. Development Mode
```bash
npm run dev
# Hot reload enabled
# Preview at http://localhost:3000
```

### 2. Preview Specific Composition
```bash
npx remotion preview src/index.tsx --props='{"title":"Test"}'
```

### 3. Render with Different Qualities
```bash
# Standard quality
npx remotion render src/index.tsx MyComposition output.mp4

# High quality (slower)
npx remotion render src/index.tsx MyComposition output.mp4 --quality=100

# Specific frame range
npx remotion render src/index.tsx MyComposition output.mp4 --frame=150
```

## 📊 Integration Examples

### 1. Google Sheets Data
```bash
# Fetch data and render video
node scripts/fetch-data.js | \
  npx remotion render src/index.tsx DataVideo output.mp4 --props=$(cat -)
```

### 2. Automated Reports
```bash
# Cron job for daily reports
0 9 * * * cd /projects/daily-report && ./scripts/render-video.sh . DailyReport report-$(date +%Y%m%d).mp4
```

### 3. Social Media Content
```bash
# Instagram story dimensions (1080x1920)
npx remotion render src/index.tsx InstagramStory story.mp4 \
  --width=1080 --height=1920
```

## 🐛 Common Issues & Solutions

### 1. "Command not found: npx"
```bash
# Update npm
npm install -g npm

# Or use local installation
./node_modules/.bin/remotion render ...
```

### 2. Slow Rendering
- Reduce video resolution
- Lower quality setting (--quality=80)
- Use fewer effects/animations
- Enable parallel rendering

### 3. Memory Issues
```bash
# Increase Node.js memory limit
NODE_OPTIONS="--max-old-space-size=4096" npx remotion render ...
```

### 4. TypeScript Errors
```bash
# Check TypeScript configuration
npx tsc --noEmit

# Or skip type checking during render
npx remotion render ... --disable-type-checking
```

## 🚀 Next Steps

### 1. Explore Templates
```bash
npx create-video@latest --template=blank
npx create-video@latest --template=javascript
npx create-video@latest --template=tailwind
```

### 2. Learn Advanced Features
- **Sequences:** Combine multiple compositions
- **Audio:** Add soundtracks and effects
- **Transitions:** Smooth scene changes
- **Effects:** Filters, overlays, animations

### 3. Join Community
- **Discord:** https://remotion.dev/discord
- **GitHub:** https://github.com/remotion-dev/remotion
- **Documentation:** https://www.remotion.dev/docs

## 📝 Best Practices

1. **Start Simple:** Begin with HelloWorld template
2. **Use TypeScript:** Better autocomplete and error checking
3. **Component Reuse:** Create reusable video components
4. **Asset Optimization:** Compress images/videos before use
5. **Version Control:** Commit frequently, use meaningful messages

## 🔗 Additional Resources
- [Official Documentation](https://www.remotion.dev/docs)
- [Example Projects](https://github.com/remotion-dev/remotion/tree/main/packages/templates)
- [API Reference](https://www.remotion.dev/api)
- [License Information](https://github.com/remotion-dev/remotion/blob/main/LICENSE.md)

---
*This guide is part of the OpenClaw Remotion Video Skill*
*GitHub: https://github.com/hhariyanto29/remotion-video*