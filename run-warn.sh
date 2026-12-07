#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

WORK="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "$WORK/config.env"

mkdir -p "$WORK/out" "$WORK/backups" "$WORK/logs"

LOG="$WORK/logs/run.log"
STAMP="$(date +%Y%m%d_%H%M%S)"

log() {
    printf '%s [%s] %s\n' "$(date -Is)" "$1" "$2" >> "$LOG"
}

trap 'rc=$?; log ERROR "exit=$rc"; exit "$rc"' ERR

export PGPASSFILE="$AUTH"

db_query() {
    "$CLIENT" -X -w -h "$DB_HOST" -p "$DB_PORT" -U admin -d "$DB" -v ON_ERROR_STOP=1 -A -t -c "$1"
}

dump_db() {
    "$DUMP" -w -h "$DB_HOST" -p "$DB_PORT" -U admin -d "$DB" -Fc -f "$1"
}

run_task() {
    start=$(date +%s)
    sleep 2
    db_query 'VACUUM (ANALYZE);' > "$WORK/out/vacuum.txt"
    elapsed=$(( $(date +%s) - start ))
    log INFO "vacuum_seconds=$elapsed"

    if (( elapsed >= 2 )); then
        log WARN "VACUUM took at least 2 seconds"
    fi
}

log INFO "START db=$DB"
run_task
log INFO "END result=OK"
exit 0
