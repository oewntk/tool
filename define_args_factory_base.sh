#!/bin/bash

# Copyright (c) 2021-2026. Bernard Bou.

IN=out-base

declare -A BY_KEY_FACTORY
export BY_KEY_FACTORY=(
#          FLAGS        FROM      INPUT
#___________________________ ______________________________________
[SER]="                -if ser   ${IN}/ser/oewn.ser               "
[YAM]="                -if yaml  ${IN}/yaml                       "
[WNB]="                -if wndb  ${IN}/wndb                       "
[WNB_C]="              -if wndb  ${IN}/wndb_compat                "

[JSN_M]="  -is m       -if json  ${IN}/json_model/oewn-model.json "
[JSN_O]="  -is o       -if json  ${IN}/json                       "
[JSN_O1]=" -is o -i1   -if json  ${IN}/json1                      "
[JSN_D]="  -is d       -if json  ${IN}/json_data                  "
[JSN_D1]=" -is d -i1   -if json  ${IN}/json_data1                 "
[JSN_DA]=" -is d -ij a -if json  ${IN}/json_data_ja               "
[JSN_DV]=" -is d -ij v -if json  ${IN}/json_data_vw               "
)
export KEYS_FACTORY="${!BY_KEY_FACTORY[*]}"
export KEYS_FACTORY="SER YAM WNB WNB_C JSN_M JSN_O JSN_O1 JSN_D JSN_D1 JSN_DA JSN_DV"
