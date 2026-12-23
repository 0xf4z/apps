#!/bin/bash
# Reseam build
source ./src/build/utils.sh
# Download requirements
Reseam_dl(){
	dl_patch_release "Reseam/patches"
	dl_gh "reseam" "Reseam" "latest"
}
2() {
	Reseam_dl
	# Patch Twitter:
	get_patches_key "twitter-reseam"
	get_apk "com.twitter.android" "twitter" "bundle" || exit 1
	patch "twitter" "reseam"
}
case "$1" in
    2)
        2
        ;;
esac
