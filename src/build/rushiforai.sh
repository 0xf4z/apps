#!/bin/bash

source ./src/build/utils.sh
morphe_requirements "rushiforai/morphe-patches"
case "$1" in
    ""|flightradar24)
        get_patches_key "flightradar24-rushiforai"
        get_apk "com.flightradar24free" "flightradar24-arm64-v8a" "bundle" "arm64-v8a" || exit 1
        patch "flightradar24-arm64-v8a" "rushiforai"
        ;;
    canva)
        get_patches_key "rushiforai"
        get_apk "com.canva.editor" "canva" "bundle" || exit 1
        patch "canva" "rushiforai"
        ;;
    excel)
        get_patches_key "rushiforai"
        get_apk "com.microsoft.office.excel" "excel" "bundle" || exit 1
        patch "excel" "rushiforai"
        ;;
    kahoot)
        get_patches_key "rushiforai"
        get_apk "no.mobitroll.kahoot.android" "kahoot" "bundle" || exit 1
        patch "kahoot" "rushiforai"
        ;;
    sticker-maker)
        get_patches_key "rushiforai"
        get_apk "com.marsvard.stickermakerforwhatsapp" "sticker-maker" "bundle" || exit 1
        patch "sticker-maker" "rushiforai"
        ;;
    word)
        get_patches_key "rushiforai"
        get_apk "com.microsoft.office.word" "word" "bundle" || exit 1
        patch "word" "rushiforai"
        ;;
    *)
        red_log "[-] Unknown rushiforai target: $1"
        exit 1
        ;;
esac
