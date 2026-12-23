#!/bin/bash
source ./src/build/utils.sh
morphe_requirements "legendsciber/morphe-patches"
get_patches_key "legendsciber"
get_apk "com.fgol.HungrySharkEvolution" "hungry-shark" "bundle" || exit 1
patch "hungry-shark" "legendsciber"
