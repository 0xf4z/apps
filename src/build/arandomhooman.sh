#!/bin/bash
# arandomhooman build
source ./src/build/utils.sh
# Download requirements
arandomhooman_dl(){
	morphe_requirements "arandomhooman/hoomans-morphe-patches"
}
1() {
	arandomhooman_dl
	# Patch Twitch
	get_patches_key "twitch-arandomhooman"
	get_apk "tv.twitch.android.app" "twitch" "bundle" || exit 1
	patch "twitch" "arandomhooman"
}
poweramp() {
	arandomhooman_dl
	get_patches_key "arandomhooman"
	get_apk "com.maxmpz.audioplayer" "poweramp" "bundle" || exit 1
	patch "poweramp" "arandomhooman"
}
case "$1" in
    1)
        1
        ;;
    poweramp)
        poweramp
        ;;
esac
