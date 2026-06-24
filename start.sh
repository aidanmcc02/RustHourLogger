#!/bin/sh
set -e

CONFIG_DIR="/app/config"
mkdir -p "$CONFIG_DIR"
: "${IPC_PASSWORD:?Set IPC_PASSWORD in Railway variables}"

# Bind the web UI to all interfaces so Railway can route to it
if [ ! -f "$CONFIG_DIR/IPC.config" ]; then
  cat > "$CONFIG_DIR/IPC.config" <<'EOF'
{ "Kestrel": { "Endpoints": { "HTTP": { "Url": "http://*:1242" } } } }
EOF
fi

# Global config — written once; edit later in the UI if needed
if [ ! -f "$CONFIG_DIR/ASF.json" ]; then
  cat > "$CONFIG_DIR/ASF.json" <<EOF
{ "Headless": true, "IPC": true, "IPCPassword": "$IPC_PASSWORD" }
EOF
fi

exec ./ArchiSteamFarm.sh --no-restart --process-required --system-required
