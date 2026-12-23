#!/bin/bash
# MightyMich build for WhatsApp; try advertised versions without relaxing patch failures.
source ./src/build/utils.sh
morphe_requirements "mich111discord/MightyMichs-Patches"
case "$1" in
    lightroom)
        get_patches_key "mightymich"
        get_apk "com.adobe.lrmobile" "lightroom" "bundle" || exit 1
        patch "lightroom" "mightymich"
        exit $?
        ;;
    photoshop)
        get_patches_key "mightymich"
        get_apk "com.adobe.photoshop.retail" "photoshop" "bundle" || exit 1
        patch "photoshop" "mightymich"
        exit $?
        ;;
    premiere-pro)
        get_patches_key "mightymich"
        get_apk "com.adobe.premiere" "premiere-pro" "bundle" || exit 1
        patch "premiere-pro" "mightymich"
        exit $?
        ;;
    photoshop-express)
        get_patches_key "mightymich"
        get_apk "com.adobe.psmobile" "photoshop-express" "bundle" || exit 1
        patch "photoshop-express" "mightymich"
        exit $?
        ;;
esac
pkg=com.whatsapp
app=whatsapp-arm64-v8a
if ! versions=$(list_versions_morphe "$pkg") || [[ -z "$versions" ]]; then
    red_log "[-] No compatible version found for $pkg"
    exit 1
fi
while IFS= read -r candidate; do
    [[ -n "$candidate" ]] || continue
    version=$candidate
    rm -f "./download/$app.apk" "./download/$app.apkm" "./release/$app-mightymich.apk" || exit 1
    green_log "[+] Trying advertised WhatsApp version $candidate"
    if get_apk "$pkg" "$app" "bundle" &&
        verify_stock_apk "./download/$app.apk" "$pkg" "$candidate"; then
        # patch exits on failure; isolate attempts and preserve full patch selection.
        if (export MORPHE_STRICT=1; get_patches_key "whatsapp-mightymich" && patch "$app" "mightymich"); then
            green_log "[+] WhatsApp patched successfully: $candidate"
            exit 0
        fi
        yellow_log "[!] WhatsApp $candidate failed strict patching; trying next advertised version"
    else
        yellow_log "[!] WhatsApp $candidate unavailable or invalid; trying next advertised version"
    fi
    rm -f "./release/$app-mightymich.apk" || exit 1
done < <(printf '%s\n' "$versions" | sort -rVu)
red_log "[-] No advertised WhatsApp version downloaded and patched successfully"
exit 1
