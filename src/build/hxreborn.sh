#!/bin/bash
source ./src/build/utils.sh
morphe_requirements "hxreborn/morphe-patches"

build_target() {
    local pkg=$1 app=$2
    get_patches_key "hxreborn"
    get_apk "$pkg" "$app" "bundle" || return 1
    patch "$app" "hxreborn"
}

case "$1" in
    symfonium) build_target "app.symfonik.music.player" "symfonium" ;;
    imo) build_target "com.imo.android.imoim" "imo" ;;
    duolingo) build_target "com.duolingo" "duolingo" ;;
    localsend) build_target "org.localsend.localsend_app" "localsend" ;;
    botim) build_target "im.thebot.messenger" "botim" ;;
    zarchiver) build_target "ru.zdevs.zarchiver" "zarchiver" ;;
    proton-lumo) build_target "me.proton.android.lumo" "proton-lumo" ;;
    redreader) build_target "org.quantumbadger.redreader" "redreader" ;;
    *)
        red_log "[-] Unknown hxreborn target: $1"
        exit 1
        ;;
esac
