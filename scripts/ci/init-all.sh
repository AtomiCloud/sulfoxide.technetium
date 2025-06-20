#!/usr/bin/env bash

set -eou pipefail

# check if tofu or terraform available, and use that as tf command
if command -v tofu >/dev/null 2>&1; then
  # shellcheck disable=SC2034
  tf="tofu"
elif command -v terraform >/dev/null 2>&1; then
  # shellcheck disable=SC2034
  tf="terraform"
else
  echo "Neither tofu nor terraform found in PATH"
  exit 1
fi

# initialize all tf folders
for d in platforms/**/*; do
  echo "$d"
done
