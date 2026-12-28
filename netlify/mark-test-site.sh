#!/usr/bin/env bash
# Marks a built site directory as the test site: tints the top bar, adds a
# "TEST" label (see [data-site="test"] in styles.css) and changes the tab title.
#
# Usage: mark-test-site.sh <site-dir>
set -euo pipefail

index="$1/index.html"

sed -i \
  -e 's|<html lang="en">|<html lang="en" data-site="test">|' \
  -e 's|<title>Mochi</title>|<title>Mochi (test)</title>|' \
  "$index"

grep -q 'data-site="test"' "$index" && grep -q '<title>Mochi (test)</title>' "$index"
