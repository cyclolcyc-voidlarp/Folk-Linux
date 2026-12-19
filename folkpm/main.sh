#!/usr/bin/env bash
set -euo pipefail

com=${1:-}
file=${2:-}
folks="$HOME/Pictures/folks"
repo="https://raw.githubusercontent.com/cyclolcyc-voidlarp/Folk-Linux/main/folks"

if [[ -z "$file" ]]; then
  echo "usage: folkpm {install|remove|list|help} " >&2
  exit 2
fi

[[ "$file" == *.jpg ]] || file="$file.jpg"

if [[ "$file" == / || "$file" == "."* || "$file" == ".." ]]; then
  echo "Invalid filename" >&2
  exit 2
fi

case "$com" in
install)
  if [ -f "$folks/$file" ]; then
    echo "This folk is already installed on your pc in $folks"
  else
    mkdir -p "$folks"
    curl -fL -o "$folks/$file" "$repo/$file"
  fi
  ;;
remove)
  if [ ! -f "$folks/$file" ]; then
    echo "Folk not found!"
  else
    rm "$folks/$file"
    if [ ! -f "$folks/$file" ]; then
      echo "$file was successfully removed!"
    else
      echo "Folk is not removed"
    fi
  fi
  ;;
list)
  ls -1 $folks
  ;;
help)
  echo "folkpm install <folkname> - downloads folk picture by name"
  echo "folkpm remove <folkname> - removes folk picture by name"
  echo "folkpm list - list of downloaded folk pictures"
  ;;
*)
  echo "Unknown command: $com" >&2
  exit 2
  ;;
esac
