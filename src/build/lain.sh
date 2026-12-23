#!/bin/bash
source ./src/build/utils.sh
morphe_requirements "kiraio-moe/Lain-Patches"
get_patches_key "lain"
get_apk "com.imaginstudio.imagetools.pixellab" "pixellab" "bundle" || exit 1
patch "pixellab" "lain"
