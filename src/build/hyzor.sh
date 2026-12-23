#!/bin/bash
# hyzor build for Trakt
source ./src/build/utils.sh
#################################################
# Download requirements
morphe_requirements "hyzor/hyzor-morphe-patches"
#################################################
case "${1:-trakt}" in
    trakt)
        get_patches_key "trakt-hyzor"
        detect_version "tv.trakt.trakt"
        get_apk "tv.trakt.trakt" "trakt-arm64-v8a" "bundle" "arm64-v8a"
        patch "trakt-arm64-v8a" "hyzor"
        ;;
    *)
        red_log "[-] Unknown build: $1"
        exit 1
        ;;
esac
