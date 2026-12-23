#!/bin/bash
# Telegram using SysAdminDoc/HushTelegram.
source ./src/build/utils.sh
morphe_requirements "SysAdminDoc/HushTelegram"
get_patches_key "telegram-hushtelegram"
get_apk "org.telegram.messenger" "telegram" "apk" "" "" "Android 9.0+" "apkmirror" "74211" || exit 1
MORPHE_STRICT=1 patch "telegram" "hushtelegram"
