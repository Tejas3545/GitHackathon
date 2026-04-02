#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

if [[ -f .env ]]; then
  set -a
  # shellcheck disable=SC1091
  source .env
  set +a
fi

if [[ $# -gt 0 && ( "$1" == "--prompt" || "$1" == "-p" ) ]]; then
  shift
  if [[ $# -lt 1 ]]; then
    echo "Usage: ./run-agent.sh --prompt \"your prompt\""
    exit 1
  fi
  gitclaw --dir ./ --prompt "$*"
  exit $?
fi

gitclaw --dir ./
