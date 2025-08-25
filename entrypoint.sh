# entrypoint.sh
#!/usr/bin/env bash
set -euo pipefail
cmd="${1:-help}"
shift || true
case "$cmd" in
  collector) exec python -u nlp/collector.py "$@" ;;
  processor) exec python -u nlp/processor.py "$@" ;;
  signals)   exec python -u nlp/signals.py "$@" ;;
  help|*)    echo "Usage: entrypoint.sh {collector|processor|signals}"; exit 1 ;;
esac
