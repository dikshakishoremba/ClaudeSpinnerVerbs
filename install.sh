#!/usr/bin/env bash
# Claude Spinner Verbs — Product Manager Edition
# Merges spinner-verbs.json into your Claude Code settings without touching anything else.
#
# Usage:
#   ./install.sh            -> installs globally (~/.claude/settings.json)
#   ./install.sh --project  -> installs for the current project (./.claude/settings.json)
#   ./install.sh --append   -> keeps Claude's default verbs and adds these on top

set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$HERE/spinner-verbs.json"
TARGET="$HOME/.claude/settings.json"
MODE=""

for arg in "$@"; do
  case "$arg" in
    --project) TARGET="$(pwd)/.claude/settings.json" ;;
    --append)  MODE="append" ;;
    *) echo "Unknown option: $arg"; exit 1 ;;
  esac
done

command -v python3 >/dev/null 2>&1 || { echo "python3 is required."; exit 1; }

mkdir -p "$(dirname "$TARGET")"
[ -f "$TARGET" ] || echo "{}" > "$TARGET"

BACKUP="$TARGET.backup.$(date +%Y%m%d%H%M%S)"
cp "$TARGET" "$BACKUP"

python3 - "$SOURCE" "$TARGET" "$MODE" <<'PY'
import json, sys
source, target, mode = sys.argv[1], sys.argv[2], sys.argv[3]
with open(source) as f:
    new = json.load(f)["spinnerVerbs"]
if mode:
    new["mode"] = mode
with open(target) as f:
    text = f.read().strip()
    settings = json.loads(text) if text else {}
settings["spinnerVerbs"] = new
with open(target, "w") as f:
    json.dump(settings, f, indent=2, ensure_ascii=False)
    f.write("\n")
print(f"Installed {len(new['verbs'])} spinner verbs (mode: {new['mode']}) into {target}")
PY

echo "Backup of your previous settings: $BACKUP"
echo "Start a new prompt in Claude Code and watch the spinner."
