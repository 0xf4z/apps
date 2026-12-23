#!/bin/bash
source ./src/build/utils.sh
morphe_requirements "amfakh/fakh-patches"

case "$1" in
    linkedin)
        get_patches_key "fakh"
        get_apk "com.linkedin.android" "linkedin" "bundle" || exit 1
        patch "linkedin" "fakh"
        ;;
    muslimpro)
        get_patches_key "fakh"
        get_apk "com.bitsmedia.android.muslimpro" "muslimpro" "bundle" "" "" "" "apkpure" || exit 1
        patch "muslimpro" "fakh"
        ;;
    *)
        red_log "[-] Unknown fakh target: $1"
        exit 1
        ;;
esac
