#!/bin/bash
# Morphe build
source ./src/build/utils.sh
# Download requirements
morphe_dl(){
	dl_gh "morphe-patches" "MorpheApp" "latest"
	dl_gh "morphe-desktop" "MorpheApp" "latest"
}
1() {
	morphe_dl
	get_patches_key "youtube-morphe"
	get_apk "com.google.android.youtube" "youtube" "apk" || exit 1
	patch "youtube" "morphe"
	for i in 0 1; do
		split_arch "youtube" "morphe"
	done
	rm -f "./release/youtube-morphe.apk" || exit 1
}
2() {
	morphe_dl
	# Patch Reddit:
	get_patches_key "reddit-morphe"
	get_apk "com.reddit.frontpage" "reddit" "bundle_extract"
	split_editor "reddit" "reddit"
	patch "reddit" "morphe"
	# Patch Arm64-v8a:
	split_editor "reddit" "reddit-arm64-v8a" "exclude" "split_config.armeabi_v7a split_config.x86_64 split_config.mdpi split_config.ldpi split_config.hdpi split_config.xhdpi split_config.xxhdpi split_config.tvdpi"
	get_patches_key "reddit-morphe"
	patch "reddit-arm64-v8a" "morphe"
}
3() {
	morphe_dl
	for arch in arm64-v8a armeabi-v7a; do
		get_patches_key "youtube-music-morphe"
		get_apk "com.google.android.apps.youtube.music" "youtube-music-$arch" "apk" "$arch" || exit 1
		patch "youtube-music-$arch" "morphe"
	done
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
esac
