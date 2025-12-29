#!/data/data/com.termux/files/usr/bin/env bash

# Build / Install Script for Battery Daemon (Termux)

# Ensure required packages
pkg update -y
pkg install -y jq termux-api

# Paths
SCRIPT_SRC="src/battery"
SCRIPT_DEST="$PREFIX/bin/battery"
TMP_DIR="$PREFIX/tmp"

# Remove old installation if exists
if [ -f "$SCRIPT_DEST" ]; then
    echo "[!] Removing old battery daemon..."
    rm -f "$SCRIPT_DEST"
fi

# Ensure tmp directory exists
mkdir -p "$TMP_DIR"

# Make the battery script executable
chmod +x "$SCRIPT_SRC"

# Copy to $PREFIX/bin for global usage
cp "$SCRIPT_SRC" "$SCRIPT_DEST"

echo "[✓] Build complete!"
echo "You can now run:"
echo "  battery start    - start the daemon"
echo "  battery stop     - stop the daemon"
echo "  battery status   - check if running"
echo "  battery logs     - view logs"
