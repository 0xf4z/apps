#!/bin/bash

source ./src/build/utils.sh
morphe_requirements "bearinmindcat/morphe-patches"
case "${1:-}" in
    "")
        get_patches_key "gmail-bearinmindcat"
        get_apk "com.google.android.gm" "gmail" "bundle" "universal" "160-640dpi" "7.0" || exit 1
        patch "gmail" "bearinmindcat"
        ;;
    maps)
        get_patches_key "google-maps-bearinmindcat"
        get_apk "com.google.android.apps.maps" "google-maps" "apk" "universal" "nodpi" "10+" || exit 1
        patch "google-maps" "bearinmindcat"
        ;;
    *)
        red_log "[-] Unknown Bearinmindcat target: $1"
        exit 1
        ;;
esac
