#!/bin/bash
# rushiranpise build
source ./src/build/utils.sh
# Download requirements
rushiranpise_dl(){
	morphe_requirements "rushiranpise/morphe-patches"
}
1() {
	rushiranpise_dl
	# Patch Waze:
	get_patches_key "waze-rushiranpise"
	get_apk "com.waze" "waze" "bundle" || exit 1
	patch "waze" "rushiranpise"
	# Patch Adguard
	get_patches_key "adguard-rushiranpise"
	get_apk "com.adguard.android" "adguard" "apk" || exit 1
	patch "adguard" "rushiranpise"
}
2() {
	rushiranpise_dl
	# Patch Proton VPN
	get_patches_key "Proton-VPN-rushiranpise"
	get_apk "ch.protonvpn.android" "protonvpn" "bundle" "universal" "120-640dpi" "Android 8.0+" || exit 1
	patch "protonvpn" "rushiranpise"
}
3() {
	rushiranpise_dl
	# Patch Hola VPN
	#get_patches_key "Hola-VPN-rushiranpise"
	#get_apk_chplay "org.hola.play" "hola-vpn"
	#patch "hola-vpn" "rushiranpise"
	# Patch Windscribe
	get_patches_key "windscribe-rushiranpise"
	get_apk "com.windscribe.vpn" "windscribe" "apk" || exit 1
	patch "windscribe" "rushiranpise"
}
5() {
	rushiranpise_dl
	# Patch Adobe Acrobat
	get_patches_key "adobe-acrobat-rushiranpise"
	detect_version "com.adobe.reader"
	local acrobat_version="$version"
	if ! get_apk "com.adobe.reader" "adobe-acrobat" "bundle" "arm64-v8a"; then
		# APKMirror may group full version names under a shorter release title.
		version="${acrobat_version%.*}"
		get_apk "com.adobe.reader" "adobe-acrobat" "bundle" "arm64-v8a"
	fi
	version="$acrobat_version"
	patch "adobe-acrobat" "rushiranpise"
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
    5)
        5
        ;;
esac
