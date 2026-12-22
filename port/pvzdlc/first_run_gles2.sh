#!/bin/bash
# Runs once. Forces ES 2.0-compatible behaviour and prepares low-RAM settings.
DIR="${1:-$(dirname "$0")}"
cd "$DIR" || exit 1
echo "[first-run] start $(date)"

[ -x bin/pvz ] || { echo "[first-run] missing bin/pvz"; exit 1; }
[ -d gamedata ] || { echo "[first-run] missing gamedata/"; exit 1; }

cat > config.env <<'EOF'
export MESA_GLES_VERSION_OVERRIDE=2.0
export MESA_GL_VERSION_OVERRIDE=2.1
export SDL_VIDEO_GL_DRIVER=libGLESv2.so
export SDL_RENDER_DRIVER=opengles2
export SDL_HINT_FRAMEBUFFER_ACCELERATION=1
export PVZ_FPS_CAP=30
export PVZ_TEXTURE_SCALE=0.5
EOF

# Test launch: if ES 3 build fails to start with the override, flag it.
timeout 8 env $(grep -v '^#' config.env | sed 's/^export //' | xargs) ./bin/pvz --version >/dev/null 2>&1
rc=$?
echo "[first-run] probe exit code $rc"
[ $rc -ge 124 ] && [ $rc -ne 124 ] && echo "[first-run] probe failed: rebuild on ES 2.0 engine (see workflow)"

if command -v python3 >/dev/null && [ -f tools/downscale_textures.py ]; then
  python3 tools/downscale_textures.py gamedata 0.5 || echo "[first-run] texture step skipped"
fi

touch .gles2_done
echo "[first-run] done"
