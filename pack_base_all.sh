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
     ./pack_yaml.sh "${TAG}" "${BUILD}" "out-base/yaml" "${distdir}/yaml" "oewn-base"
    check_file "${distdir}/yaml/oewn-base-${TAG}.yaml.zip"
}

function pack_json() {
    echo -e "${M}yaml2json${Z}"
    ./pack_json.sh "oewn" "${TAG}" "${BUILD}" "out-base/json" "${distdir}/json" "-base" "-oewn"
    ./pack_json.sh "oewn" "${TAG}" "${BUILD}" "out-base/json_data" "${distdir}/json" "-base" "-data"
    ./pack_json.sh "oewn" "${TAG}" "${BUILD}" "out-base/json_model" "${distdir}/json" "-base" "-model"
    check_file "${distdir}/json/oewn-base-${TAG}-oewn.json.zip"
    check_file "${distdir}/json/oewn-base-${TAG}-data.json.zip"
    check_file "${distdir}/json/oewn-base-${TAG}-model.json.zip"
}

function pack_wndb(){
    echo -e "${M}yaml2wndb${Z}" "out-base/sql" "${distdir}/sql"
    ./pack_wndb.sh "base-${TAG}" "${BUILD}" "out-base/wndb" "${distdir}/wndb" ''
    ./pack_wndb.sh "base-${TAG}" "${BUILD}" "out-base/wndb_compat" "${distdir}/wndb" '-compat'
    check_file "${distdir}/wndb/oewn-base-${TAG}.dict.tar.gz"
    check_file "${distdir}/wndb/oewn-base-${TAG}.zip"
    check_file "${distdir}/wndb/oewn-base-${TAG}_bare.dict.tar.gz"
    check_file "${distdir}/wndb/oewn-base-${TAG}_bare.zip"
    check_file "${distdir}/wndb/oewn-base-${TAG}-compat.dict.tar.gz"
    check_file "${distdir}/wndb/oewn-base-${TAG}-compat.zip"
}

function pack_sql(){
    echo -e "${M}yaml2sql${Z}"
    ./pack_sql.sh 'oewn' "${TAG}" "${BUILD}" "out-base/sql" "${distdir}/sql" "-base"
    check_file "${distdir}/sql/oewn-base-${TAG}-mysql-${BUILD}.zip"
    check_file "${distdir}/sql/oewn-base-${TAG}-sqlite-${BUILD}.zip"
}

# M A I N

echo -e "${Y}pack base ${Z}"
packs="$1"
if [ -z "${packs}" ]; then
  packs="WNDB SQL YAML JSON"
fi
for p in ${packs}; do
  echo -e "${M}${p}${Z}"
  case "$p" in
    YAML) pack_yaml ;;
    JSON) pack_json ;;
    SQL)  pack_sql  ;;
    WNDB) pack_wndb ;;
  esac
done
