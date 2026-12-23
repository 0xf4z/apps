#!/bin/bash
# DeRevanced build
source ./src/build/utils.sh
# Download requirements
derevanced_dl(){
	morphe_requirements "RookieEnough/De-ReVanced"
}
1() {
	derevanced_dl
	# Patch Google photos:
	# Arm64-v8a
	get_patches_key "gg-photos-derevanced"
	get_apk "com.google.android.apps.photos" "gg-photos-arm64-v8a" "apk" || exit 1
	patch "gg-photos-arm64-v8a" "derevanced"
}
2() {
	derevanced_dl
	# Patch Messenger:
	# Arm64-v8a
	get_patches_key "messenger-derevanced"
	get_apk "com.facebook.orca" "messenger-arm64-v8a" "apk" "arm64-v8a" "nodpi" "Android 9.0+" || exit 1
	patch "messenger-arm64-v8a" "derevanced"
	# Patch Facebook:
	# Arm64-v8a
	get_patches_key "facebook-derevanced"
	get_apk "com.facebook.katana" "facebook-arm64-v8a" "bundle" "arm64-v8a" "nodpi" "Android 11+" || exit 1
	patch "facebook-arm64-v8a" "derevanced"
}
3() {
	derevanced_dl
	# Patch Twitch:
	get_patches_key "twitch-derevanced"
	get_apk "tv.twitch.android.app" "twitch" "bundle_extract"
	split_editor "twitch" "twitch"
	patch "twitch" "derevanced"
	# Patch Twitch Arm64-v8a:
	get_patches_key "twitch-derevanced"
	split_editor "twitch" "twitch-arm64-v8a" "exclude" "split_config.armeabi_v7a split_config.x86 split_config.x86_64"
	patch "twitch-arm64-v8a" "derevanced"
}
4() {
	derevanced_dl
	# Patch SoundCloud:
	get_patches_key "soundcloud-derevanced"
	get_apk "com.soundcloud.android" "soundcloud" "bundle_extract"
	split_editor "soundcloud" "soundcloud"
	patch "soundcloud" "derevanced"
	# Patch SoundCloud Arm64-v8a:
	get_patches_key "soundcloud-derevanced"
	split_editor "soundcloud" "soundcloud-arm64-v8a" "exclude" "split_config.armeabi_v7a split_config.x86 split_config.x86_64"
	patch "soundcloud-arm64-v8a" "derevanced"
}
5() {
	derevanced_dl
	# Patch RAR:
	get_patches_key "rar-derevanced"
	get_apk "com.rarlab.rar" "rar" "bundle" || exit 1
	patch "rar" "derevanced"
	# Patch Google News Arm64-v8a
	#get_patches_key "GoogleNews-derevanced"
	#get_apk "com.google.android.apps.magazines" "googlenews" "bundle_extract"
	#split_editor "googlenews" "googlenews-arm64-v8a" "exclude" "split_config.armeabi_v7a split_config.x86 split_config.x86_64"
	#patch "googlenews-arm64-v8a" "derevanced"
}
7() {
	derevanced_dl
	# Patch Proton mail
	get_patches_key "protonmail-derevanced"
	get_apk "ch.protonmail.android" "protonmail" "apk" || exit 1
	patch "protonmail" "derevanced"
	# Patch Threads
	get_patches_key "Threads-derevanced"
	get_apk "com.instagram.barcelona" "threads-arm64-v8a" "bundle" "arm64-v8a" "160-480dpi" "Android 9.0+" || exit 1
	patch "threads-arm64-v8a" "derevanced"
}
9() {
	derevanced_dl
	# Google Recorder
	get_patches_key "google-recorder-derevanced"
	get_apk "com.google.android.apps.recordero" "google-recorder" "bundle" || exit 1
	patch "google-recorder" "derevanced"
}
case "$1" in
    1)
        1
        ;;
    2)
        2
        ;;
    3)
        3
        ;;
    4)
        4
        ;;
    5)
        5
        ;;
    7)
        7
        ;;
    9)
        9
        ;;
esac
