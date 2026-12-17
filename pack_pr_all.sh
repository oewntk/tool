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

# D I S T

distdir=../dist/data
distdir=$(readlink -m "${distdir}")

# L I B

function check_file() {
    t=$(readlink -m "$1")
    if [ -e "${t}" ]; then
        echo -e "${B}${t}${Z}"
        pushd "${distdir}" >/dev/null || exit
        ln -sf "${t}" .
        popd  >/dev/null || exit
    else
        echo -e "${R}${t}${Z}"
        return 1
    fi
}

function pack_yaml(){
    echo -e "${M}yaml2yaml${Z}"
    ./pack_yaml.sh "${TAG}" "${BUILD}" "out-pr/yaml" "${distdir}/yaml" "oewn-pr"
    check_file "${distdir}/yaml/oewn-pr-${TAG}.yaml.zip"
 }

function pack_json() {
    echo -e "${M}yaml2json${Z}"
    ./pack_json.sh "${TAG}" "${BUILD}" "out-pr/json" "${distdir}/json" "oewn-pr"
    ./pack_json.sh "${TAG}" "${BUILD}" "out-pr/json_data" "${distdir}/json" "oewn-pr-data"
    ./pack_json.sh "${TAG}" "${BUILD}" "out-pr/json_model" "${distdir}/json" "oewn-pr-model"
    check_file "${distdir}/json/oewn-pr-${TAG}.json.zip"
    check_file "${distdir}/json/oewn-pr-data-${TAG}.json.zip"
    check_file "${distdir}/json/oewn-pr-model-${TAG}.json.zip"
}

function pack_wndb() {
    echo -e "${M}yaml2wndb${Z}"
    ./pack_wndb.sh "pr-${TAG}" "${BUILD}" "out-pr/wndb" "${distdir}/wndb" ''
    ./pack_wndb.sh "pr-${TAG}" "${BUILD}" "out-pr/wndb_compat" "${distdir}/wndb" '-compat'
    check_file "${distdir}/wndb/oewn-pr-${TAG}.dict.tar.gz"
    check_file "${distdir}/wndb/oewn-pr-${TAG}.zip"
    check_file "${distdir}/wndb/oewn-pr-${TAG}_bare.dict.tar.gz"
    check_file "${distdir}/wndb/oewn-pr-${TAG}_bare.zip"
    check_file "${distdir}/wndb/oewn-compat-pr-${TAG}.dict.tar.gz"
    check_file "${distdir}/wndb/oewn-compat-pr-${TAG}.zip"
}

function pack_sql(){
    echo -e "${M}yaml2sql${Z}"
    ./pack_sql.sh "${TAG}" "${BUILD}" "out-pr/sql" "${distdir}/sql" "-pr"
    check_file "${distdir}/sql/oewn-pr-${TAG}-mysql-${BUILD}.zip"
    check_file "${distdir}/sql/oewn-pr-${TAG}-sqlite-${BUILD}.zip"
}

# M A I N

echo -e "${Y}pack pr${Z}"
packs="$1"
if [ -z "${packs}" ]; then
  packs="WNDB SQL YAML JSON"
fi
for p in ${packs}; do
  echo -e "${Y}${p}${Z}"
  case "$p" in
    YAML) pack_yaml ;;
    JSON) pack_json ;;
    SQL)  pack_sql  ;;
    WNDB) pack_wndb ;;
  esac
done
