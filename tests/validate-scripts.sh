#!/usr/bin/env bash
set -euo pipefail
MANIFESTS_DIR="$(cd "$(dirname "$0")/../manifests" && pwd)"
PASS=0; FAIL=0
for f in "$MANIFESTS_DIR"/*.yaml; do
  if python3 -c "import yaml,sys; list(yaml.safe_load_all(open(sys.argv[1])))" "$f" 2>/dev/null; then
    echo "  v $(basename "$f")"; PASS=$((PASS+1))
  else
    echo "  x $(basename "$f")"; FAIL=$((FAIL+1))
  fi
done
echo; echo "Manifests: $PASS passed, $FAIL failed"
[ "$FAIL" -eq 0 ]
