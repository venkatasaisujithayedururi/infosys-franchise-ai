#!/usr/bin/env sh
set -eu

export APP_KIND="${APP_KIND:-Franchise}"
export AI_MODE="${AI_MODE:-off}"
export APP_DATA_DIR="${APP_DATA_DIR:-/data}"
export HF_HOME="${HF_HOME:-/hf_cache}"
export MPLCONFIGDIR="${MPLCONFIGDIR:-/data/matplotlib}"
export TZ="${TZ:-Asia/Kolkata}"

mkdir -p "$APP_DATA_DIR" "$HF_HOME" "$MPLCONFIGDIR"

if [ ! -w "$APP_DATA_DIR" ]; then
    echo "ERROR: APP_DATA_DIR ($APP_DATA_DIR) is not writable by uid=$(id -u)" >&2
    exit 1
fi

echo "Starting FranchiseOps AI (APP_KIND=$APP_KIND, AI_MODE=$AI_MODE, APP_DATA_DIR=$APP_DATA_DIR, HF_HOME=$HF_HOME, MPLCONFIGDIR=$MPLCONFIGDIR, TZ=$TZ, uid=$(id -u))"
exec python -u -m uvicorn server:app --host 0.0.0.0 --port "${PORT:-8000}" --log-level info
