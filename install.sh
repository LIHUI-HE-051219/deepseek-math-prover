#!/usr/bin/env bash
# Install DeepSeek Math Prover (skill + agent preset) into $DSH_HOME
set -euo pipefail

DSH_HOME="${DSH_HOME:-$HOME/.dsh}"
ROOT="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$DSH_HOME/skills" "$DSH_HOME/.agent-presets"

cp -R "$ROOT/skills/."           "$DSH_HOME/skills/"
cp -R "$ROOT/agent-presets/."    "$DSH_HOME/.agent-presets/"

echo
echo "Installed to: $DSH_HOME"
echo "  - skill:   $DSH_HOME/skills/math-proof-protocol"
echo "  - preset:  $DSH_HOME/.agent-presets/math-pro"
echo
echo "Next: start DeepSeek Harness, create a session, and pick the 'math-pro' preset."
