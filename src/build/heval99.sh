#!/bin/bash
# heval99 builds for Truecaller and Shazam
source ./src/build/utils.sh
#################################################
# Download requirements
morphe_requirements "heval99/Heval-Morphe-Patches"
#################################################
case "${1:-truecaller}" in
    truecaller)
        # Patch Truecaller Arm64-v8a
        get_patches_key "truecaller-heval99"
        detect_version "com.truecaller"
        get_apk "com.truecaller" "truecaller-arm64-v8a" "bundle" "arm64-v8a"
        patch "truecaller-arm64-v8a" "heval99"
        ;;
    shazam)
        # Patch Shazam (Arm64-v8a)
        get_patches_key "shazam-heval99"
        detect_version "com.shazam.android"
        get_apk "com.shazam.android" "shazam-arm64-v8a" "bundle" "arm64-v8a"
        patch "shazam-arm64-v8a" "heval99"
        ;;
    *)
        red_log "[-] Unknown build: $1"
        exit 1
        ;;
esac
