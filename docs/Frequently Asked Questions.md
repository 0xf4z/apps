<h1 align="center">
  <br>
      Frequently Asked Questions
  <br>
</h1>

### Q: I'm facing a playback issue (Video stop loading after start 10-30s). How can I fix it?

The issue might be that your Android OS is preventing MicroG (GMS Core) from running in the background. Follow these instructions to resolve the problem.

[https://dontkillmyapp.com/](https://dontkillmyapp.com/)

---

### Q: How do I use this repository for patching my own app?

You should [fork](https://github.com/FiorenMas/Revanced-And-Revanced-Extended-Non-Root/fork) the repository, and then go to the `Action` tab
![Click Action](../docs/image/FAQ/patching-app-1.png)

Click "I understand my workflows, go ahead and enable them"
![Click "I understand my workflows, go ahead and enable them"](../docs/image/FAQ/patching-app-2.png)

Follow these steps to run the workflow for Manual Patch apps!
![](../docs/image/FAQ/patching-app-3.png)

For YouTube and YouTube Music, select `Morphe`. Both apps are built only for arm64-v8a and armeabi-v7a, with no universal, x86_64 or x86 APKs.

For Discord, select `Bettercord`; it is the only Discord build provider.

For Gmail using bearinmindcat patches, select `bearinmindcat Gmail`. The build uses the source's default patch selections; the optional Add microG-RE support patch remains disabled by default and can be enabled in the selection's `include-patches` file.

For Google Maps using bearinmindcat patches, select `bearinmindcat Google Maps`. The build selects the newest Maps version supported by the upstream patch bundle.

For Hush-based builds, select `HushFacebook`, `HushGram`, `HushMessenger`, `HushPinterest`, `HushTelegram` or `HushThreads`. `HushGram` is the Hush Instagram source. `Prathxm Chess.com` and `bufferk Medium` remain available; Medium uses APKPure with an APKMirror fallback for the detected compatible version.

For Trakt using hyzor patches, select `hyzor Trakt`.

For Android Auto using Gearhead Patches, select `gearhead`. The patch author marks non-rooted use as untested; a re-signed Android Auto may not connect to a car.

For Waze using Forsigh patches, select `forsigh`; it is the only Waze build provider.

For Twitter, select `Twitter Piko Stable`; it is the only active Twitter build provider.

For CamScanner using hoo-dles patches, select `hoo-dles`. The build uses the `camscanner-hoo-dles` patch selection and stable Hoo-dles patches.

For Truecaller and Shazam using Heval Morphe Patches, select `heval99` in the `1. Manual Patch` workflow.

For WhatsApp using MightyMich patches, select `MightyMich` in the `1. Manual Patch` workflow.

For Adobe Acrobat, select `rushiranpise`. Flightradar24 uses `rushiforai Flightradar24`, whose patch source includes the requested Doom patches.

The manual dropdown also includes the requested community-source apps, including hxreborn's Symfonium, imo, Duolingo, LocalSend, Botim, ZArchiver, Proton Lumo and RedReader; amfakh's LinkedIn and Muslim Pro; and the added Adobe, office, media and utility apps. BookMyShow's patches are experimental. Each provider choice builds only its listed target app or apps.

Single-app providers may share a scheduled runner in small batches. Only providers with a missing or outdated APK are selected, and their build files remain isolated. Manual choices still build just the selected provider.

And then go to Readme click download your patched apps!

For adding or maintaining automated build providers and app targets, see the [provider maintenance guide](Adding-Patch-Providers.md).

---

### Q: I want to use custom patches for patching my apps. How can I do it?

You should open the folder `Revanced-And-Revanced-Extended-Non-Root/src/patches/`. It contains a lot of folders that are named after the apps you’re patching. Each folder has two files: exclude-patches and include-patches. Edit these files with the patches you like, putting one patch per line, following the patches list here:

* For Google Photos using Loki Patches: https://github.com/lokesh-sparrow/loki-patches
* For Flightradar24 using rushiforai: https://github.com/rushiforai/morphe-patches
* For Instagram using HushGram: https://github.com/SysAdminDoc/HushGram
* For Pinterest using HushPinterest: https://github.com/SysAdminDoc/HushPinterest
* For Telegram using HushTelegram: https://github.com/SysAdminDoc/HushTelegram
* For Gmail using bearinmindcat: https://github.com/bearinmindcat/morphe-patches
* For Trakt using hyzor: https://github.com/hyzor/hyzor-morphe-patches
* For Android Auto using Gearhead Patches: https://github.com/ccloud-admin/gearhead-patches
* For Waze using Forsigh: https://github.com/Forsigh/waze-patches
* For CamScanner using hoo-dles patches: https://github.com/hoo-dles/morphe-patches
* For Revanced: https://github.com/revanced/revanced-patches
* For Revanced Extended: https://github.com/inotia00/revanced-patches/tree/revanced-extended
* For Revanced Extended Android 6 & 7: https://github.com/kitadai31/revanced-patches-android6-7/tree/revanced-extended

For Google Photos using Loki Patches, use [gg-photos-loki](../src/patches/gg-photos-loki). The stable build uses Loki's default Google Photos patches and requires MicroG RE signed in to the same Google account. See the [Loki Google Photos guide](https://github.com/lokesh-sparrow/loki-patches/blob/main/docs/apps/google-photos.md).

For Trakt, Android Auto and Waze, use [trakt-hyzor](../src/patches/trakt-hyzor), [android-auto-gearhead](../src/patches/android-auto-gearhead) and [waze-forsigh](../src/patches/waze-forsigh), respectively.

For Instagram, Pinterest and Telegram, use [instagram-hushgram](../src/patches/instagram-hushgram), [pinterest-hushpinterest](../src/patches/pinterest-hushpinterest) and [telegram-hushtelegram](../src/patches/telegram-hushtelegram), respectively.

For CamScanner using hoo-dles patches, use [camscanner-hoo-dles](../src/patches/camscanner-hoo-dles).

For Truecaller and Shazam using Heval Morphe Patches, use [truecaller-heval99](../src/patches/truecaller-heval99). Truecaller follows Heval's upstream default patch selection; this repository does not force optional Truecaller patches. Features exposed by Heval as in-app Patch settings can be configured there, while build-time-only patches require a custom selection before rebuilding. See the [patch list](https://github.com/heval99/Heval-Morphe-Patches#-patches-list) for available patches.

For WhatsApp, use [whatsapp-mightymich](../src/patches/whatsapp-mightymich). The default patch selection is provided by [MightyMich](https://github.com/mich111discord/MightyMichs-Patches).

For Adobe Acrobat, use [adobe-acrobat-rushiranpise](../src/patches/adobe-acrobat-rushiranpise). See [patches](https://github.com/rushiranpise/morphe-patches) for available patches.

For Shazam, use [shazam-heval99](../src/patches/shazam-heval99). See [patches](https://github.com/heval99/Heval-Morphe-Patches) for available patches.

For Flightradar24, use [flightradar24-rushiforai](../src/patches/flightradar24-rushiforai) and see [rushiforai patches](https://github.com/rushiforai/morphe-patches) for available patches.

For Gmail, use [gmail-bearinmindcat](../src/patches/gmail-bearinmindcat) and see [bearinmindcat patches](https://github.com/bearinmindcat/morphe-patches).


---

### Q: I want to use a custom file options.json. How can I do it?

You should open the folder [Revanced-And-Revanced-Extended-Non-Root/src/options/](../src/options). It contains files revanced-extended.json, anddea.json... edit those file the same as you would options.json

For Trakt, use [hyzor.json](../src/options/hyzor.json).

For Android Auto and Waze, use [gearhead.json](../src/options/gearhead.json) and [forsigh.json](../src/options/forsigh.json), respectively.

For Truecaller and Shazam using Heval Morphe Patches, use [heval99.json](../src/options/heval99.json).

For WhatsApp, use [mightymich.json](../src/options/mightymich.json).

For Adobe Acrobat, use [rushiranpise.json](../src/options/rushiranpise.json).

For Flightradar24, use [rushiforai.json](../src/options/rushiforai.json). For Gmail, use [bearinmindcat.json](../src/options/bearinmindcat.json).

Revanced alias no longer use options.json anymore use directly `Revanced-And-Revanced-Extended-Non-Root/src/patches/` instead.

The options separate with patches name with `|`

Example Youtube apps include patches:

`Custom branding|-OappName="YouTube ReVanced" -OiconPath=ReVanced*Logo`

---

### Q: I am facing errors using your apps, what do I do?

I’m so sorry about this, but my repository only patches apps from “scripts” by other devs. I can’t fix errors when apps face errors, so if you get errors, please make an issue in [Revanced](https://github.com/revanced/revanced-patches), [Revanced Extended](https://github.com/inotia00/revanced-patches/tree/revanced-extended) or [Revanced Extended Android 6 & 7](https://github.com/kitadai31/revanced-patches-android6-7/tree/revanced-extended) repositories.

For issues with hyzor's Trakt patches, use the [hyzor issue tracker](https://github.com/hyzor/hyzor-morphe-patches/issues).
For issues with Gearhead Patches, use the [gearhead issue tracker](https://github.com/ccloud-admin/gearhead-patches/issues).

For issues with Forsigh Waze patches, use the [Forsigh issue tracker](https://github.com/Forsigh/waze-patches/issues).

For issues with Heval Morphe Patches, use the [heval99 patch issue tracker](https://github.com/heval99/Heval-Morphe-Patches/issues).

For issues with MightyMich patches, use the [MightyMich patch issue tracker](https://github.com/mich111discord/MightyMichs-Patches/issues).

For issues with rushiranpise patches, use the [patch issue tracker](https://github.com/rushiranpise/morphe-patches/issues).

---

### Q: How do I know these apps are safe to use?

The build scripts are open-source and use GitHub Actions to patch the apps. Most stock APKs come from APKMirror; some recipes use other explicit sources, such as the app developer’s site. Review the sources and risks before installing modified APKs.

----
