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

echo -e "${M}${dbtag}-${build} ${C}${indir} -> ${outdir}${Z}"
echo "pack to ${outdir} from ${indir} extra=${extra}"

# M A I N

echo -e "${C}packing ${Y}${dbtag}${Z}"
echo "ant pack with dbtag=${dbtag}"
mkdir -p "${outdir}"
ant -f make-dist-sql.xml -Ddbase="${dbase}" -Ddbdir="${indir}" -Ddbtag="${dbtag}" -Dversion="${build}" -Doutdir="${outdir}" -Dextra="${extra}"
