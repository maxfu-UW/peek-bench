#!/bin/bash
# CF-P11 re-run under the revised prompt -- 3 models x 3 repeats = 9 runs. QUEUED behind p18_v2.
set -u
export PATH="$HOME/.lmstudio/bin:$PATH"
B="${PEEKBENCH_ROOT:?set PEEKBENCH_ROOT to the project root}"
C="$B/campaign"; P="$B/group_truth_excel_file/P2-data-source-papers"
R="$C/results_p11_v2"; mkdir -p "$R"; LOG="$C/p11_v2.log"
exec >>"$LOG" 2>&1

# Filename resolved from the index, never hand-typed.
PDF=$(python3 - "$P" <<'PYEOF'
import json, sys
from pathlib import Path
PD = Path(sys.argv[1])
idx = {p["cf_paper_id"]: p for p in json.loads((PD / "SUPPLEMENTARY-INDEX.json").read_text())["papers"]}
f = idx["CF-P11"]["use_document"]
assert (PD / f).exists(), f"missing {f}"
print(f)
PYEOF
)
[ -n "$PDF" ] || { echo "FATAL: could not resolve CF-P11 pdf"; exit 1; }
echo "===== CF-P11 v2 queued $(date), waiting for CF-P18 v2 ====="
while pgrep -f "p18_v2.sh" >/dev/null; do sleep 30; done
while pgrep -f "extract10.py" >/dev/null; do sleep 20; done
lms unload --all >/dev/null 2>&1
echo "===== CF-P11 v2 (revised prompt) started $(date) ====="
echo "  pdf: $PDF"

MODELS=(
"gemma|gemma-3-27b-it|40960"
"mistral|mistral-small-3.1-24b-instruct-2503|32768"
"qwen|qwen3-vl-32b-instruct|65536"
)
for M in "${MODELS[@]}"; do
  IFS='|' read -r key mid ctx <<< "$M"
  todo=0; for r in 1 2 3; do [ -f "$R/CF-P11__${key}-r${r}.json" ] || todo=1; done
  [ "$todo" = 0 ] && { echo "[skip] $key complete"; continue; }
  echo "======== $key ctx=$ctx $(date +%H:%M:%S) ========"
  lms unload --all >/dev/null 2>&1
  lms load "$mid" --context-length "$ctx" --gpu max -y 2>&1 | tail -1
  for r in 1 2 3; do
    OUT="$R/CF-P11__${key}-r${r}.json"
    [ -f "$OUT" ] && { echo "  skip r$r"; continue; }
    echo "  --- CF-P11 repeat $r  $(date +%H:%M:%S) ---"
    python3 "$C/extract10.py" --cf-id CF-P11 --pdf "$P/$PDF" \
      --model "$mid" --max-tokens 16000 --out "$OUT" 2>&1 \
      | grep -E '^\[done\]|^\[abort\]|^\[recovered\]|^\[render\]|Error|Traceback|FATAL|No such'
  done
  lms unload --all >/dev/null 2>&1
done
echo "======== SCORING $(date +%H:%M:%S) ========"
python3 "$C/score10.py" --pred "$R"/*.json --out "$C/CF-P11-v2.xlsx" 2>&1 | tail -22
echo "===== finished $(date) ====="
