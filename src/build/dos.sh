#!/bin/bash
source ./src/build/utils.sh
morphe_requirements "Error404rt/DOS"
get_patches_key "dos"
get_apk "com.matteljv.uno" "uno" "bundle" || exit 1
patch "uno" "dos"
