#!/bin/bash
source ./src/build/utils.sh
morphe_requirements "vippium/brokenn-patches"
get_patches_key "vippium"
get_apk "org.cryptomator.freemium" "cryptomator" "bundle" "" "" "" "apkpure" || exit 1
patch "cryptomator" "vippium"
