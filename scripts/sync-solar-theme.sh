#!/usr/bin/env bash
# Automatically updates a live-reloaded Antigravity CLI theme ("Canton Pearl Solar")
# according to your local clock:
#   05:30 - 08:29 -> Dawn
#   08:30 - 17:29 -> Day
#   17:30 - 19:59 -> Dusk
#   20:00 - 05:29 -> Night
#
# Usage:
#   ./scripts/sync-solar-theme.sh
# Or run every 30 minutes via cron:
#   */30 * * * * "$HOME/.gemini/config/plugins/canton-pearl-river/scripts/sync-solar-theme.sh"

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
CLI_THEMES_DIR="${HOME}/.gemini/antigravity-cli/themes"

HM=$((10#$(date +%H) * 60 + 10#$(date +%M)))
if (( HM >= 330 && HM < 510 )); then
  PHASE="dawn"
elif (( HM >= 510 && HM < 1050 )); then
  PHASE="day"
elif (( HM >= 1050 && HM < 1200 )); then
  PHASE="dusk"
else
  PHASE="night"
fi

SRC="${PLUGIN_ROOT}/cli-themes/canton-pearl-${PHASE}.json"
mkdir -p "$CLI_THEMES_DIR"
DEST="${CLI_THEMES_DIR}/canton-pearl-solar.json"

python3 - "$SRC" "$DEST" << 'PY'
import json, sys
with open(sys.argv[1], "r", encoding="utf-8") as f:
    data = json.load(f)
data["name"] = "Canton Pearl Solar"
with open(sys.argv[2], "w", encoding="utf-8") as f:
    json.dump(data, f, indent=2, ensure_ascii=False)
    f.write("\n")
PY

echo "Synced Antigravity CLI theme 'Canton Pearl Solar' -> ${PHASE} (${DEST})"
