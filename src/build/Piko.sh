#!/bin/bash
# Twitter and Instagram using Piko patches. Keep the historical APK names.
source src/build/utils.sh
variant=stable
dl_gh "morphe-desktop" "MorpheApp" "latest"
dl_gh "piko" "crimera" "latest"
case "$1" in
    1)
        get_patches_key "twitter-piko"
        get_apk "com.twitter.android" "twitter-$variant" "bundle" || exit 1
        patch "twitter-$variant" "piko"
        ;;
    *) red_log "[-] Unknown Piko target: $1"; exit 1 ;;
esac
