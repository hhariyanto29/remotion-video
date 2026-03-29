# Remotion Video Skill for OpenClaw

🎥 **Create videos programmatically with React** using Remotion framework through OpenClaw.

## 🚀 Quick Start

### 1. Create Your First Video Project
```bash
# Using OpenClaw skill
cd /root/.openclaw/workspace/remotion-video
./scripts/create-project.sh my-video-project

# Or manually
npx create-video@latest my-video-project
cd my-video-project
npm run dev
```

### 2. Render a Video
```bash
./scripts/render-video.sh /path/to/project HelloWorld output.mp4
```

## 📁 Skill Structure

```
remotion-video/
├── SKILL.md                    # Skill documentation
├── scripts/
│   ├── create-project.sh      # Create new Remotion projects
│   └── render-video.sh        # Render videos with parameters
├── docs/
│   ├── getting-started.md     # Beginner's guide
│   └── api-reference.md       # API documentation
├── examples/                  # Example projects
└── README.md                 # This file
```

## 🎯 Features

### ✅ **Project Management**
- Create new Remotion projects with one command
- Structured project organization
- OpenClaw integration ready

### ✅ **Video Rendering**
- Render videos with custom parameters
- Support for dynamic props
- Performance tracking and logging

### ✅ **Integration**
- Google Sheets data integration
- Cron job automation
- Social media format support
- OpenClaw memory logging

### ✅ **Documentation**
- Complete getting started guide
- Best practices and examples
- Troubleshooting guide

## 🔧 Prerequisites

- **Node.js** ≥16 or **Bun** 1.0.3
- **Git** for version control
- **OpenClaw** with exec tool access

## 📊 Use Cases

### 1. **Social Media Content**
- Instagram/TikTok videos
- YouTube shorts
- Facebook/Instagram stories

### 2. **Business Automation**
- Weekly report videos
- Data visualization videos
- Product demo videos
- Training/onboarding videos

### 3. **Personal Projects**
- Travel video compilations
- Event highlights
- Personal branding content

## 🛠️ Scripts Overview

### `create-project.sh`
```bash
./scripts/create-project.sh <project-name>
```
Creates a new Remotion project with OpenClaw integration.

### `render-video.sh`
```bash
./scripts/render-video.sh <project-path> <composition-id> <output-file> [props-json]
```
Renders a video with specified parameters and logs the process.

## 🔄 OpenClaw Integration

### Agent Coordination
- **Jane** - Main coordinator and skill management
- **Codi** - Coding assistance and troubleshooting
- **Kanba** - Task scheduling and project management

### Memory Integration
All video renders are logged to OpenClaw memory files for tracking and analysis.

### Google Workspace Integration
Pull data from Google Sheets to create data-driven videos.

## 📝 Examples

### Basic Hello World
```bash
./scripts/create-project.sh hello-world
cd /root/.openclaw/workspace/projects/hello-world
npm run dev
```

### Render with Custom Props
```bash
./scripts/render-video.sh /projects/data-video DataChart report.mp4 '{"title":"Q1 Report","data":[100,200,300]}'
```

### Automated Daily Report
```bash
# Cron job example
0 9 * * * cd /remotion-video && ./scripts/render-video.sh /projects/daily-report DailyReport /output/report-$(date +%Y%m%d).mp4
```

## 🚨 License Notice

Remotion has a special license and requires obtaining a company license in some cases. Read the [LICENSE](https://github.com/remotion-dev/remotion/blob/main/LICENSE.md) for details.

## 🔗 Resources

- **Official Documentation:** https://www.remotion.dev/docs
- **GitHub Repository:** https://github.com/remotion-dev/remotion
- **Discord Community:** https://remotion.dev/discord
- **OpenClaw Documentation:** https://docs.openclaw.ai

## 📈 Performance Tips

1. **Start Small:** Begin with low resolution for testing
2. **Cache Assets:** Reuse images and videos when possible
3. **Parallel Rendering:** Use multiple cores for faster renders
4. **Optimize Code:** Use React.memo for expensive components
5. **Monitor Memory:** Increase Node.js memory for large projects

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📞 Support

- **OpenClaw Issues:** Check OpenClaw documentation
- **Remotion Issues:** Visit Remotion Discord
- **Skill Issues:** Open GitHub issue

## 📄 License

This skill is MIT licensed. Remotion framework has its own license - see [Remotion License](https://github.com/remotion-dev/remotion/blob/main/LICENSE.md).

---

**Maintained by:** Jane (OpenClaw Assistant)  
**GitHub:** https://github.com/hhariyanto29/remotion-video  
**OpenClaw:** https://openclaw.ai  
**Last Updated:** 2026-03-29