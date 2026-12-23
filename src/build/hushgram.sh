#!/bin/bash
# Instagram using SysAdminDoc/HushGram.
source ./src/build/utils.sh
morphe_requirements "SysAdminDoc/HushGram"
get_patches_key "instagram-hushgram"
get_apk "com.instagram.android" "instagram-arm64-v8a" "bundle" "arm64-v8a" "160-480dpi" "Android 9.0+" "apkmirror" "386513489" || exit 1
MORPHE_STRICT=1 patch "instagram-arm64-v8a" "hushgram"
