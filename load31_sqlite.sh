#!/bin/bash

#
# Copyright (c) 2026. Bernard Bou.
# 16/12/2026
#

set -Eeo pipefail
on_err() {
  local exit_code=$?
  local line_no=${BASH_LINENO[0]}
  local source_file=${BASH_SOURCE[1]}
  local source_file=${BASH_SOURCE[1]}
  echo "Error in ${source_file}, line ${line_no} (exit code: ${exit_code})."
}
trap on_err ERR

source define_build.sh
source define_colors.sh

# M A I N

subtag="-wn"
base=oewn${subtag}-${TAG31}-sqlite-${BUILD}
source=${base}.zip
expanded="${base}"
sqlite=${base}.sqlite
sqlitezip=${sqlite}.zip

echo -e "${Y}load 31${base}${Z}"
pushd ../dist/data/sql >/dev/null || exit
  rm -fR "${expanded:?}"/*
  unzip -q "${source}" -d "${expanded}"
  pushd "${expanded}" >/dev/null || exit
    sed -i -r 's/sqlite3 (.*)$/sqlite3 -bail \1 2>>LOG || echo -e "${R}FAILED ${sqlfile}${Z}"/g' restore-sqlite.sh
    chmod +x restore-sqlite.sh
    ./restore-sqlite.sh -y -d "${sqlite}"
    T=${G}
    [ -e "${sqlite}" ] || T=${R}
    echo -e "${T}${sqlite}${Z} in $(pwd)"

    zip "${sqlitezip}" "${sqlite}"

    mv "${sqlite}" ../
    mv "${sqlitezip}" ../
    ln -sf "../../${sqlitezip}" .
  popd >/dev/null || exit

  ln -sf "sql/${sqlite}" "../"
  ln -sf "sql/${sqlitezip}" "../"
  T=${G}
  [ -e "${sqlite}" ] || T=${R}
  echo -e "${T}${sqlite}${Z}"
  T=${G}
  [ -e "${sqlitezip}" ] || T=${R}
  echo -e "${T}${sqlitezip}${Z} in $(pwd)"
popd >/dev/null || exit
