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

# P A R A M S

dbase=$1
[ "$#" -eq 0 ] || shift
if [ -z "${dbase}" ]; then
  dbase=oewn
fi

dbtag=$1
[ "$#" -eq 0 ] || shift
if [ -z "${dbtag}" ]; then
  dbtag=TAG
fi

build=$1
[ "$#" -eq 0 ] || shift
if [ -z "${build}" ]; then
  build=BUILD
fi

indir=$1
[ "$#" -eq 0 ] || shift
if [ -z "${indir}" ]; then
  indir=$(pwd)
fi

outdir=$1
[ "$#" -eq 0 ] || shift
if [ -z "${outdir}" ]; then
  outdir=$(pwd)
fi

extra=$1
[ "$#" -eq 0 ] || shift
if [ -z "${extra}" ]; then
  extra=""
fi

extra2=$1
[ "$#" -eq 0 ] || shift
if [ -z "${extra2}" ]; then
  extra2=""
fi

echo -e "${M}${dbtag}-${build} ${C}${indir} -> ${outdir}/${extra}${Z}"
echo "pack ${dbase}${extra}-${dbtag}${extra2}.json.zip to ${outdir} from ${indir}"

# M A I N

mkdir -p "${outdir}"

ZIP_ARCHIVE=${outdir}/${dbase}${extra}-${dbtag}${extra2}.json.zip
echo -e "${M}pack to $(basename "${ZIP_ARCHIVE}")${Z}"
rm -f "${ZIP_ARCHIVE}"
zip -j "${ZIP_ARCHIVE}" "${indir}"/*
zip "${ZIP_ARCHIVE}" OEWN_LICENSE.md
echo -e "${K}"
unzip -l "${ZIP_ARCHIVE}"
echo -en "${Z}"
echo -e "${G}${ZIP_ARCHIVE}${Z}"
echo
