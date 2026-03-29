#!/bin/bash
# create-project.sh - Create new Remotion project with OpenClaw integration

set -e

echo "🎥 Remotion Project Creator"
echo "==========================="

if [ -z "$1" ]; then
    echo "Usage: $0 <project-name>"
    echo "Example: $0 my-video-project"
    exit 1
fi

PROJECT_NAME="$1"
PROJECT_DIR="/root/.openclaw/workspace/projects/$PROJECT_NAME"

echo "📁 Creating project: $PROJECT_NAME"
echo "📍 Location: $PROJECT_DIR"

# Check if project already exists
if [ -d "$PROJECT_DIR" ]; then
    echo "❌ Project directory already exists: $PROJECT_DIR"
    exit 1
fi

# Create project directory
mkdir -p "$PROJECT_DIR"
cd "$PROJECT_DIR"

echo "🚀 Running: npx create-video@latest ."
npx create-video@latest .

echo "📦 Installing dependencies..."
npm install

echo "✅ Project created successfully!"
echo ""
echo "📋 Next steps:"
echo "1. cd $PROJECT_DIR"
echo "2. npm run dev"
echo "3. Open http://localhost:3000"
echo ""
echo "🎬 Available scripts:"
echo "  npm run dev        - Start development server"
echo "  npm run build      - Build for production"
echo "  npx remotion render - Render a video"
echo ""
echo "📝 Project info saved to: $PROJECT_DIR/README.md"

# Create OpenClaw integration note
cat > "$PROJECT_DIR/OPENCLAW_INTEGRATION.md" << EOF
# OpenClaw Integration

This Remotion project was created by OpenClaw skill "remotion-video".

## 🦞 Connected Agents
- **Jane** - Main coordinator
- **Codi** - Coding assistance
- **Kanba** - Task management

## 🔄 Automation Scripts
See \`/root/.openclaw/workspace/remotion-video/scripts/\` for:
- \`create-project.sh\` - Create new projects
- \`render-video.sh\` - Render videos with parameters

## 📊 Data Sources
Can integrate with:
- Google Sheets (via GWS skill)
- Trello (via Kanba skill)
- APIs and databases

## 🎯 Use Cases
1. Automated social media content
2. Data visualization videos
3. Weekly/monthly report videos
4. Product demo videos

## 🔧 Development
\`\`\`bash
cd $PROJECT_DIR
npm run dev
\`\`\`

**Created:** $(date)
**Skill:** remotion-video
**GitHub:** https://github.com/hhariyanto29/remotion-video
EOF

echo ""
echo "📄 OpenClaw integration documentation created: OPENCLAW_INTEGRATION.md"