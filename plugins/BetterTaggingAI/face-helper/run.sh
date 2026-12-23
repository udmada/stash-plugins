#!/bin/sh
# Runs the face helper for Better Organizing AI Add-on from this folder, in this window (Ctrl-C stops it).
# The first time it sets itself up here (setup.sh --here): a Python environment in venv/ and the CLIP models
# downloaded into models/. Nothing is written outside this folder, and nothing starts by itself.
#
#   sh run.sh                answer this computer only
#   sh run.sh --listen-all   answer other computers too (Stash on a NAS); only on a home network you trust
#   sh run.sh --setup        set it up again first (after updating the plugin)
#   sh run.sh --port 11536   any other option goes to the helper
set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
SETUP=""
HOST=""
PASS=""
for a in "$@"; do
  case "$a" in
    --setup) SETUP=1 ;;
    --listen-all) HOST="--host 0.0.0.0" ;;
    *) PASS="$PASS $a" ;;
  esac
done
if [ -n "$SETUP" ] || [ ! -x "$HERE/venv/bin/python" ] || [ ! -s "$HERE/models/clip_vit_b32_vision.onnx" ]; then
  sh "$HERE/setup.sh" --here
fi
cd "$HERE"
echo "Face helper on port ${FACE_HELPER_PORT:-11535}${HOST:+, answering other computers too} - Ctrl-C stops it."
# shellcheck disable=SC2086
exec ./venv/bin/python face_helper.py $HOST $PASS
