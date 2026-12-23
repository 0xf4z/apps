#!/bin/bash
source ./src/build/utils.sh
morphe_requirements "mwbra130/Retro-Bowl-College"
get_patches_key "bookmyshow"
get_apk "com.bt.bms" "bookmyshow" "bundle" || exit 1
patch "bookmyshow" "mwbra130"
