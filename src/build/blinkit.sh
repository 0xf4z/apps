#!/bin/bash
source ./src/build/utils.sh
morphe_requirements "Vtsalparmar/blinkit-morphe-patches"
get_patches_key "blinkit"
get_apk "com.grofers.customerapp" "blinkit" "bundle" "arm64-v8a" || exit 1
patch "blinkit" "vtsalparmar"
