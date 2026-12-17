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
base=oewn${subtag}-${TAG31}-mysql-${BUILD}
source=${base}.zip
expanded="${base}"

echo -e "${Y}mysql 31${Z}"
pushd ../dist/data/sql >/dev/null || exit
  rm -fR -- "${expanded:?}"/*
  unzip -q "${source}" -d "${expanded}"
  pushd "${expanded}" >/dev/null || exit
    chmod +x restore-mysql.sh
    ./restore-mysql.sh -y -d "${subtag}31"
  popd >/dev/null || exit
popd >/dev/null || exit
