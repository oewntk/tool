#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

set -Eeo pipefail
on_err() {
  local exit_code=$?
  local line_no=${BASH_LINENO[0]}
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
    ./pack_yaml.sh "${TAG}" "${BUILD}" "out-plus/yaml" "${distdir}/yaml" "oewn-plus"
    check_file "${distdir}/yaml/oewn-plus-${TAG}.yaml.zip"
 }

function pack_json() {
    echo -e "${M}yaml2json${Z}"
    ./pack_json.sh "oewn" "${TAG}" "${BUILD}" "out-plus/json" "${distdir}/json" "-plus" "-oewn"
    ./pack_json.sh "oewn" "${TAG}" "${BUILD}" "out-plus/json_data" "${distdir}/json" "-plus" "-data"
    ./pack_json.sh "oewn" "${TAG}" "${BUILD}" "out-plus/json_model" "${distdir}/json" "-plus" "-model"
    check_file "${distdir}/json/oewn-plus-${TAG}-oewn.json.zip"
    check_file "${distdir}/json/oewn-plus-${TAG}-data.json.zip"
    check_file "${distdir}/json/oewn-plus-${TAG}-model.json.zip"
}

function pack_json31() {
    echo -e "${M}yaml2json${Z}"
    ./pack_json.sh "wn" "${TAG31}" "${BUILD}" "out31-plus/json" "${distdir}/json" "" "-oewn"
    ./pack_json.sh "wn" "${TAG31}" "${BUILD}" "out31-plus/json_data" "${distdir}/json" "" "-data"
    ./pack_json.sh "wn" "${TAG31}" "${BUILD}" "out31-plus/json_model" "${distdir}/json" "" "-model"
    check_file "${distdir}/json/wn-${TAG31}-oewn.json.zip"
    check_file "${distdir}/json/wn-${TAG31}-data.json.zip"
    check_file "${distdir}/json/wn-${TAG31}-model.json.zip"
}

function pack_wndb() {
    echo -e "${M}yaml2wndb${Z}"
    ./pack_wndb.sh "plus-${TAG}" "${BUILD}" "out-plus/wndb" "${distdir}/wndb" ''
    ./pack_wndb.sh "plus-${TAG}" "${BUILD}" "out-plus/wndb_compat" "${distdir}/wndb" '-compat'
    check_file "${distdir}/wndb/oewn-plus-${TAG}.dict.tar.gz"
    check_file "${distdir}/wndb/oewn-plus-${TAG}.zip"
    check_file "${distdir}/wndb/oewn-plus-${TAG}_bare.dict.tar.gz"
    check_file "${distdir}/wndb/oewn-plus-${TAG}_bare.zip"
    check_file "${distdir}/wndb/oewn-plus-${TAG}-compat.dict.tar.gz"
    check_file "${distdir}/wndb/oewn-plus-${TAG}-compat.zip"
}

function pack_sql(){
    echo -e "${M}yaml2sql${Z}"
    ./pack_sql.sh 'oewn' "${TAG}" "${BUILD}" "out-plus/sql" "${distdir}/sql" "-plus"
    check_file "${distdir}/sql/oewn-plus-${TAG}-mysql-${BUILD}.zip"
    check_file "${distdir}/sql/oewn-plus-${TAG}-sqlite-${BUILD}.zip"
}

function pack_sql31(){
    echo -e "${M}wndb312sql${Z}"
    sed -i 's|ALTER TABLE `senses` ADD CONSTRAINT `pk_senses` PRIMARY KEY|ALTER TABLE `senses` ADD KEY `k_senses_senseid`|g' out31-plus/sql/mysql/index/senses-index.sql
    sed -i 's|ALTER TABLE `senses` ADD CONSTRAINT `uk_senses_sensekey` UNIQUE KEY|ALTER TABLE `senses` ADD KEY `k_senses_sensekey`|g' out31-plus/sql/mysql/index/senses-index.sql
    sed -i 's|CREATE UNIQUE INDEX `pk_senses`|CREATE INDEX `k_senses`|g' out31-plus/sql/sqlite/index/senses-index.sql
    sed -i 's|CREATE UNIQUE INDEX `uk_senses_sensekey`|CREATE INDEX `k_senses_sensekey`|g' out31-plus/sql/sqlite/index/senses-index.sql
    ./pack_sql.sh 'wn' "${TAG31}" "${BUILD}" "out31-plus/sql" "${distdir}/sql" ""
    check_file "${distdir}/sql/wn-${TAG31}-mysql-${BUILD}.zip"
    check_file "${distdir}/sql/wn-${TAG31}-sqlite-${BUILD}.zip"
}

# M A I N

echo -e "${Y}pack plus${Z}"
packs="$1"
if [ -z "${packs}" ]; then
  packs="WNDB SQL SQL31 YAML JSON JSON31"
fi
for p in ${packs}; do
  echo -e "${Y}${p}${Z}"
  case "$p" in
    YAML)   pack_yaml   ;;
    JSON)   pack_json   ;;
    JSON31) pack_json31 ;;
    SQL)    pack_sql    ;;
    SQL31)  pack_sql31  ;;
    WNDB)   pack_wndb   ;;
  esac
done
