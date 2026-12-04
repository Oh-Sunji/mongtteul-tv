#!/bin/bash
set -e
cd "$(dirname "$0")/.."
bad=$(git ls-files -z | xargs -0 grep -nIE 'AKfycb[A-Za-z0-9_-]{10,}|spreadsheets/d/[A-Za-z0-9_-]{20,}|drive\.google\.com/(file/d|drive/folders)/[A-Za-z0-9_-]{20,}|[?&]k=[A-Za-z0-9]{12}|01[016789]-?[0-9]{3,4}-?[0-9]{4}|sk-[A-Za-z0-9]{10,}|AIza[A-Za-z0-9_-]{20,}|ghp_[A-Za-z0-9]{20,}|@gmail\.com' -- ':!scripts/check.sh' || true)
if [ -n "$bad" ]; then
  echo "공개 저장소에 들어가면 안 되는 값이 있습니다:"
  echo "$bad"
  exit 1
fi
echo "검사 통과"
