#!/usr/bin/env bash
set -euo pipefail

LIC_SRC="/licenses/Synopsys.dat"

LIC_FLEX_DIR="/usr/local/flexlm/licenses"
LIC_FLEX="$LIC_FLEX_DIR/license.dat"

LIC_SNPS_DIR="/usr/synopsys/scl/license"
LIC_SNPS="$LIC_SNPS_DIR/Synopsys.dat"

FLEX_LOG_DIR="/usr/local/flexlm/logs"
LMGRD_LOG="${LMGRD_LOG:-$FLEX_LOG_DIR/lmgrd.log}"

normalize() {
  # strip UTF-8 BOM, CRLF->LF, ensure trailing newline
  perl -0777 -pe 's/^\xEF\xBB\xBF//; s/\r\n/\n/g; s/\r/\n/g; $_.="\n" if $_!~/\n\z/;' \
    "$1" > "$2.tmp"
  chmod 644 "$2.tmp" 2>/dev/null || true
  mv -f "$2.tmp" "$2"
}

mkdir -p "$LIC_FLEX_DIR" "$LIC_SNPS_DIR" "$FLEX_LOG_DIR" /usr/tmp/.flexlm /licenses || true
chmod 1777 /usr/tmp /usr/tmp/.flexlm 2>/dev/null || true

if [[ -f "$LIC_SRC" ]]; then
  normalize "$LIC_SRC" "$LIC_FLEX"
  normalize "$LIC_SRC" "$LIC_SNPS"
else
  echo "[WARN] $LIC_SRC not found. Mount ./licenses -> /licenses with Synopsys.dat inside."
fi

rm -rf /usr/tmp/.flexlm/* 2>/dev/null || true
pkill -x lmgrd 2>/dev/null || true
pkill -x snpslmd 2>/dev/null || true

if [[ "${START_LMGRD:-0}" == "1" && -f "$LIC_FLEX" ]]; then
  lmgrd -c "$LIC_FLEX" -l "$LMGRD_LOG" || true
fi

exec "$@"