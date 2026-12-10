#!/bin/bash

# Copyright (c) 2021-2026. Bernard Bou.

IN=out
IN_SER=ser/oewn.ser
IN_YAML=yaml
IN_YAML2=yaml2
IN_JSON=json
IN_JSON_FILE=oewn-model.json
IN_WNDB=wndb

declare -A BY_KEY_FIND
export BY_KEY_FIND=(
#              FLAGS        FROM      INPUT
#_________________________________________________________________________________
[SER]="                    -if ser   ${IN}-base/${IN_SER}                        "
[YAM]="                    -if yaml  ${IN}-base/${IN_YAML}                       "
[WNB]="                    -if wndb  ${IN}-base/${IN_WNDB}                       "
[WNB_C]="                  -if wndb  ${IN}-base/${IN_WNDB}_compat                "

[JSN_M]="      -is m       -if json  ${IN}-base/${IN_JSON}_model/${IN_JSON_FILE} "
[JSN_O]="      -is o       -if json  ${IN}-base/${IN_JSON}                       "
[JSN_O1]="     -is o -i1   -if json  ${IN}-base/${IN_JSON}1                      "
[JSN_D]="      -is d       -if json  ${IN}-base/${IN_JSON}_data                  "
[JSN_D1]="     -is d -i1   -if json  ${IN}-base/${IN_JSON}_data1                 "
[JSN_DA]="     -is d -ij a -if json  ${IN}-base/${IN_JSON}_data_ja               "
[JSN_DV]="     -is d -ij v -if json  ${IN}-base/${IN_JSON}_data_vw               "

[PLUSSER]="                -if ser   ${IN}-plus/${IN_SER}                        "
[PLUSYAM]="                -if yaml  ${IN}-plus/${IN_YAML}                       "
[PLUSWNB]="                -if wndb  ${IN}-plus/${IN_WNDB}                       "
[PLUSWNB_C]="              -if wndb  ${IN}-plus/${IN_WNDB}_compat                "

[PLUSJSN_M]="  -is m       -if json  ${IN}-plus/${IN_JSON}_model/${IN_JSON_FILE} "
[PLUSJSN_O]="  -is o       -if json  ${IN}-plus/${IN_JSON}                       "
[PLUSJSN_O1]=" -is o -i1   -if json  ${IN}-plus/${IN_JSON}1                      "
[PLUSJSN_D]="  -is d       -if json  ${IN}-plus/${IN_JSON}_data                  "
[PLUSJSN_D1]=" -is d -i1   -if json  ${IN}-plus/${IN_JSON}_data1                 "
[PLUSJSN_DA]=" -is d -ij a -if json  ${IN}-plus/${IN_JSON}_data_ja               "
[PLUSJSN_DV]=" -is d -ij v -if json  ${IN}-plus/${IN_JSON}_data_vw               "
)
export KEYS_FIND="${!BY_KEY_FIND[*]}"
export KEYS_FIND="
    SER     YAM     WNB     WNB_C     JSN_M     JSN_O     JSN_O1     JSN_D     JSN_D1     JSN_DA    JSN_DV
PLUSSER PLUSYAM PLUSWNB PLUSWNB_C PLUSJSN_M PLUSJSN_O PLUSJSN_O1 PLUSJSN_D PLUSJSN_D1 PLUSJSN_DAPLUSJSN_DV
"

declare -A BY_KEY_OUT
export BY_KEY_OUT=(
#          FLAGS
#_________________________________
[YAM_O]="  -of yaml -os o        "
[YAM_D]="  -of yaml -os d        "

[JSN_M]="  -of json -os m        "
[JSN_O]="  -of json -os o        "
[JSN_D]="  -of json -os d        "
[JSN_DA]=" -of json -os d -oj a  "
[JSN_DV]=" -of json -os d -oj v  "
)

declare -A BY_KEY_YAML_OUT
export BY_KEY_YAML_OUT=(
[AUTO]="   -oy a"
[BLOCK]="  -oy b"
[FLOW]="   -oy f"
[JSON]="   -oy j"
[DEFAULT]="-oy d"
[COMPAT]=" -oy c"
)

declare -A BY_KEY_JSON_OUT
export BY_KEY_JSON_OUT=(
[PRETTY]=""
[COMPACT]="-oc"
)