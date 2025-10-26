#!/bin/bash
set -e

STEAMCMD_DIR="/home/steam/steamcmd"
RUST_DIR="/home/steam/rust"

echo ">>> Updating Rust Dedicated Server via SteamCMD..."
"$STEAMCMD_DIR/steamcmd.sh" +login anonymous +force_install_dir "$RUST_DIR" +app_update 258550 validate +quit

echo ">>> Starting Rust Dedicated Server..."
cd "$RUST_DIR"

exec ./RustDedicated \
  -batchmode \
  -nographics \
  -server.ip 0.0.0.0 \
  -server.port 28015 \
  -server.queryport 28016 \
  -rcon.ip 0.0.0.0 \
  -rcon.port 28017 \
  -rcon.password "${RUST_RCON_PASSWORD:-changeme}" \
  -server.maxplayers "${RUST_MAX_PLAYERS:-50}" \
  -server.hostname "${RUST_SERVER_NAME:-My Arch Rust Server}" \
  -server.identity "${RUST_SERVER_IDENTITY:-my_server_identity}" \
  -server.seed "${RUST_WORLD_SEED:-12345}" \
  -server.worldsize "${RUST_WORLD_SIZE:-3500}" \
  -server.saveinterval 300 \
  -server.description "${RUST_DESCRIPTION:-A Rust server running on Arch Docker}" \
  -logfile "$RUST_DIR/output.log"
