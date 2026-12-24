#!/usr/bin/env bash
set -euo pipefail

# Verify required site files and media assets exist
[ -e ".nojekyll" ] || { echo "FAIL: missing .nojekyll"; exit 1; }
required=(
  "index.html"
  "assets/portrait.jpg"
  "assets/ads/dostar-where-motion.mp4"
  "assets/ads/dostar-where-motion.jpg"
  "assets/ads/dostar-receipt-motion.mp4"
  "assets/ads/dostar-receipt-motion.jpg"
  "assets/ads/dostar-two-motion.mp4"
  "assets/ads/dostar-two-motion.jpg"
  "assets/ads/dostar-meet-motion.mp4"
  "assets/ads/dostar-meet-motion.jpg"
)
for f in "${required[@]}"; do
  [ -s "$f" ] || { echo "FAIL: missing or empty $f"; exit 1; }
done

# Ensure no private/internal files are tracked
if find . -maxdepth 3 -iname "*private*" | grep -q .; then
  echo "FAIL: private file present in portfolio repo"
  exit 1
fi

# Verify EN/RU language query param handling is present
grep -q 'params.get("lang")' index.html || { echo "FAIL: missing ?lang= handler"; exit 1; }
grep -q 'en:' index.html && grep -q 'ru:' index.html || { echo "FAIL: missing EN/RU copy"; exit 1; }

echo "PASS: portfolio assets, privacy check, and EN/RU language routing verified."
