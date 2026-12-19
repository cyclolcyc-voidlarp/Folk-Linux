#!/usr/bin/env bash
set -euo pipefail

com=${1:-}
file=${2:-}
folks="$HOME/Pictures/folks"
repo="https://raw.githubusercontent.com/cyclolcyc-voidlarp/Folk-Linux/main/folks"

[[ "$file" == *.jpg ]] || file="$file.jpg"

case "$com" in
install)
  mkdir -p "$folks"
  curl -fL -o "$folks/$file" "$repo/$file"
  ;;
remove)
  rm -f "$folks/$file"
  echo "$file was successfully removed!"
  ;;
list)
  ls $folks
  ;;
help)
  echo "usage: folkpm {install|remove|list} <filename>" >&2
  exit 1
  ;;
esac
