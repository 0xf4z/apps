#!/bin/bash
source ./src/build/utils.sh
morphe_requirements "madushas/morphe-patches-custom"
get_patches_key "madushas"
get_apk "com.glassdoor.app" "glassdoor" "bundle" || exit 1
patch "glassdoor" "madushas"
