#!/bin/bash

#
# Copyright (c) 2021-2024. Bernard Bou.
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

#./find.sh -if json -is model out-plus/json_model/oewn-model.json -of json -os data -oj j "$@"
./run_find_yaml.sh PLUSJSN_M YAM_O AUTO "$@"
