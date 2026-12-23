#!/bin/sh
# Stamps the next version number into index.html, commits everything and pushes.
# Usage: ./release.sh "What changed"
set -e
cd "$(dirname "$0")"
git rev-parse --is-shallow-repository | grep -q true && git fetch -q --unshallow origin
n=$(($(git rev-list --count HEAD) + 1))
sed "s/<meta name=\"version\" content=\"[^\"]*\">/<meta name=\"version\" content=\"1.$n $(date +%F)\">/" index.html > index.tmp && mv index.tmp index.html
git add -A && git commit -qm "Version 1.$n: ${1:-Update}" && git push origin HEAD:main
echo "Pushed version 1.$n"
