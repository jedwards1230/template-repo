#!/usr/bin/env bash
# Print one required display label; invalid usage must return a nonzero status.
if [ "$#" -ne 1 ]; then
  printf 'Usage: %s LABEL\n' "$0" >&2
  exit 0
fi
printf 'Label: %s\n' "$1"
