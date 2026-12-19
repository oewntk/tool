#!/bin/bash

# Copyright (c) 2021-2026. Bernard Bou.

IN=out-base
IN2=.

OUT=out-base_nids

declare -A BY_KEY_NIDS
export BY_KEY_NIDS=(
#          FLAGS           FROM      INPUT                                  OUTPUT
#_____________________________________________________________________________________________________
[SER]="                    -if ser   ${IN}/ser/oewn.ser                     ${OUT}/ser               "
[YAM]="                    -if yaml  ${IN}/yaml                             ${OUT}/yaml              "
[WNB]="                    -if wndb  ${IN}/wndb                             ${OUT}/wndb              "
[WNB_C]="                  -if wndb  ${IN}/wndb_compat                      ${OUT}/wndb_compat       "
[WNB31]="                  -if wndb  ${IN2}/wndb31 -i2 ${IN2}/wndb2         ${OUT}/wndb31            "

[JSN_M]=" -is m            -if json  ${IN}/json_model/oewn-model.json       ${OUT}/json_model        "
[JSN_O]=" -is o            -if json  ${IN}/json                             ${OUT}/json              "
[JSN_O1]="-is o -i1        -if json  ${IN}/json1                            ${OUT}/json1             "
[JSN_D]=" -is d            -if json  ${IN}/json_data                        ${OUT}/json_data         "
[JSN_D1]="-is d -i1        -if json  ${IN}/json_data1                       ${OUT}/json_data1        "
[JSN_DA]="-is d -ij a      -if json  ${IN}/json_data_ja                     ${OUT}/json_data_ja      "
[JSN_DV]="-is d -ij v      -if json  ${IN}/json_data_vw                     ${OUT}/json_data_vw      "
)
export KEYS_NIDS="${!BY_KEY_NIDS[*]}"
export KEYS_NIDS="
SER YAM
WNB WNB_C WNB31
JSN_M JSN_O JSN_O1 JSN_D JSN_D1 JSN_DA JSN_DV
"
