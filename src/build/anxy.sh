#!/bin/bash
source ./src/build/utils.sh
morphe_requirements "anxyis/anxy-patches"
get_patches_key "anxy"
get_apk "com.alightcreative.motion" "alight-motion" "bundle" "arm64-v8a" "" "" "apkpure" || exit 1
patch "alight-motion" "anxy"
