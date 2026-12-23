#!/bin/bash
source ./src/build/utils.sh
morphe_requirements "byehi98/okish-morphe-patches"
get_patches_key "byehi98"
get_apk "com.generalcomp.truecloud" "truecloud" "bundle" "" "" "" "apkpure" || exit 1
patch "truecloud" "byehi98"
