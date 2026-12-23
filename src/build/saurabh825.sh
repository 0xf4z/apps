#!/bin/bash
source ./src/build/utils.sh
morphe_requirements "Saurabh825/morphe-patches"
get_patches_key "saurabh825"
get_apk "com.comuto" "blablacar" "bundle" || exit 1
patch "blablacar" "saurabh825"
