#!/bin/bash
# render-video.sh - Render Remotion video with OpenClaw integration

set -e

echo "🎬 Remotion Video Renderer"
echo "=========================="

if [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ]; then
    echo "Usage: $0 <project-path> <composition-id> <output-file> [props-json]"
    echo ""
    echo "Arguments:"
    echo "  <project-path>    Path to Remotion project (e.g., /projects/my-video)"
    echo "  <composition-id>  Composition ID to render (e.g., HelloWorld)"
    echo "  <output-file>     Output video file (e.g., output.mp4)"
    echo "  [props-json]      Optional JSON props (e.g., '{\"title\":\"My Video\"}')"
    echo ""
    echo "Examples:"
    echo "  $0 /projects/my-video HelloWorld hello.mp4"
    echo "  $0 /projects/my-video DataChart report.mp4 '{\"data\":[1,2,3]}'"
    exit 1
fi

PROJECT_PATH="$1"
COMPOSITION_ID="$2"
OUTPUT_FILE="$3"
PROPS_JSON="${4:-'{}'}"

echo "📁 Project: $PROJECT_PATH"
echo "🎞️ Composition: $COMPOSITION_ID"
echo "📼 Output: $OUTPUT_FILE"
echo "📊 Props: $PROPS_JSON"

# Check if project exists
if [ ! -d "$PROJECT_PATH" ]; then
    echo "❌ Project directory not found: $PROJECT_PATH"
    exit 1
fi

cd "$PROJECT_PATH"

# Check if Remotion is installed
if [ ! -f "package.json" ]; then
    echo "❌ Not a valid Remotion project (no package.json)"
    exit 1
fi

# Check for src/index.tsx or src/index.js
if [ ! -f "src/index.tsx" ] && [ ! -f "src/index.js" ]; then
    echo "❌ No entry point found (src/index.tsx or src/index.js)"
    exit 1
fi

ENTRY_POINT="src/index.tsx"
if [ ! -f "$ENTRY_POINT" ]; then
    ENTRY_POINT="src/index.js"
fi

echo "🚀 Starting video render..."
echo "Command: npx remotion render $ENTRY_POINT $COMPOSITION_ID $OUTPUT_FILE --props='$PROPS_JSON'"

# Start rendering
START_TIME=$(date +%s)
npx remotion render "$ENTRY_POINT" "$COMPOSITION_ID" "$OUTPUT_FILE" --props="$PROPS_JSON"
END_TIME=$(date +%s)

RENDER_TIME=$((END_TIME - START_TIME))

echo ""
echo "✅ Video rendered successfully!"
echo "📊 Render time: ${RENDER_TIME} seconds"
echo "📁 Output file: $(pwd)/$OUTPUT_FILE"
echo "📏 File size: $(du -h "$OUTPUT_FILE" | cut -f1)"

# Create render log
RENDER_LOG="render-$(date +%Y%m%d-%H%M%S).log"
cat > "$RENDER_LOG" << EOF
# Remotion Render Log
Date: $(date)
Project: $PROJECT_PATH
Composition: $COMPOSITION_ID
Output: $OUTPUT_FILE
Props: $PROPS_JSON
Render time: ${RENDER_TIME} seconds
File size: $(du -h "$OUTPUT_FILE" | cut -f1)
Entry point: $ENTRY_POINT

## OpenClaw Context
Skill: remotion-video
User: Heri (hhariyanto29)
Time: $(date +%Y-%m-%d\ %H:%M:%S\ %Z)

## Next Steps
1. Review video: $OUTPUT_FILE
2. Upload to cloud storage if needed
3. Schedule next render with cron
4. Integrate with data sources

EOF

echo ""
echo "📝 Render log saved: $RENDER_LOG"

# Integration with OpenClaw memory
if [ -d "/root/.openclaw/workspace/memory" ]; then
    MEMORY_FILE="/root/.openclaw/workspace/memory/$(date +%Y-%m-%d).md"
    if [ -f "$MEMORY_FILE" ]; then
        echo "" >> "$MEMORY_FILE"
        echo "## 🎬 Remotion Video Render - $(date +%H:%M)" >> "$MEMORY_FILE"
        echo "- **Project:** $PROJECT_PATH" >> "$MEMORY_FILE"
        echo "- **Composition:** $COMPOSITION_ID" >> "$MEMORY_FILE"
        echo "- **Output:** $OUTPUT_FILE (${RENDER_TIME}s)" >> "$MEMORY_FILE"
        echo "- **Log:** $RENDER_LOG" >> "$MEMORY_FILE"
        echo "✅ Video render logged to memory"
    fi
fi

echo ""
echo "🎉 Render complete! Video ready at: $OUTPUT_FILE"