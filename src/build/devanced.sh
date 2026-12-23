#!/bin/bash
source ./src/build/utils.sh
morphe_requirements "RookieEnough/De-Vanced"
get_patches_key "devanced"
get_apk "com.letterboxd.letterboxd" "letterboxd" "bundle" || exit 1
patch "letterboxd" "devanced"
