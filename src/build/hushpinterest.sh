#!/bin/bash
# Pinterest using SysAdminDoc/HushPinterest.
source ./src/build/utils.sh
morphe_requirements "SysAdminDoc/HushPinterest"
get_patches_key "pinterest-hushpinterest"
get_apk "com.pinterest" "pinterest" "apk" "" "" "Android 10+" "apkmirror" "14478010" || exit 1
MORPHE_STRICT=1 patch "pinterest" "hushpinterest"
