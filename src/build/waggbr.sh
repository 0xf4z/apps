#!/bin/bash
source ./src/build/utils.sh
morphe_requirements "WaggBR/Wagg13Patch_Morphe"
get_patches_key "waggbr"
get_apk "org.zwanoo.android.speedtest" "speedtest" "bundle" "arm64-v8a" || exit 1
patch "speedtest" "waggbr"
