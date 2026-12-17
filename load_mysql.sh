#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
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

echo -e "${Y}mysql${Z}"
for subtag in "-base" "-plus"; do

        base=oewn${subtag}-${TAG}-mysql-${BUILD}
        source=${base}.zip
        expanded="${base}"

        echo -e "${Y}load ${base}${Z}"
        read -p "Are you sure you want to load ${TAG} to MySql oewn${subtag} ? " -n 1 -r
        echo    # (optional) move to a new line
        echo -e "${Z}"
        if [[ $REPLY =~ ^[Yy]$ ]]; then
           
             pushd ../dist/data/sql >/dev/null || exit

                 rm -fR -- "${expanded:?}"/*
                 unzip -q "${source}" -d "${expanded}"

                 pushd "${expanded}" >/dev/null || exit
                     chmod +x restore-mysql.sh
                     ./restore-mysql.sh -y -d "oewn${subtag}"
                 popd >/dev/null || exit

             popd >/dev/null || exit
       fi

done
