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

For YouTube and YouTube Music using lavinhoque33's ReVanced Extended patches, select `RVX-lavinhoque33` in the `1. Manual Patch` workflow.

For Gmail using bearinmindcat patches, select `bearinmindcat Gmail`. The build uses the source's default patch selections; the optional Add microG-RE support patch remains disabled by default and can be enabled in the selection's `include-patches` file.

For the additional Stable providers, select `HushMessenger`, `HushThreads`, `Piko IG Lite`, `Prathxm Chess.com` or `bufferk Medium`. All five are scheduled. Medium uses APKPure with an APKMirror fallback for the detected compatible version; the other four use the existing APKMirror compatible-version downloader. Existing HushFacebook build choices are unchanged.

For Trakt using hyzor patches, select `hyzor Trakt` or `hyzor Trakt Beta`.

For Android Auto using Gearhead Patches, select `gearhead` or `gearhead Beta`. The patch author marks non-rooted use as untested; a re-signed Android Auto may not connect to a car.

For Waze using Forsigh patches, select `forsigh`. This is an additional stable build alongside the existing rushiranpise Waze builds. The Forsigh beta currently targets Waze 5.29.0.0, which is not yet available from the configured APKMirror source, so it is not an automated build choice.

For CamScanner using Heval Morphe Patches, select `heval99 CamScanner Beta`. CamScanner is currently present in the Heval pre-release bundle only. This recipe downloads the compatible stock version directly from APKPure.

For Truecaller and Shazam using Heval Morphe Patches, select `heval99` in the `1. Manual Patch` workflow.

For WhatsApp using MightyMich patches, select `MightyMich` in the `1. Manual Patch` workflow.

For Adobe Acrobat, select `rushiranpise`. Flightradar24 is available through `rushiforai Flightradar24` (stable) and the existing `jagjordi` Stable/Beta choices.

For the providers with a separate `Beta` option, choose it to build with the newest published patch release (stable or pre-release). The original option builds only with stable patches. Beta APK filenames and download links are separate, but the installed package name may be the same.

Single-app providers may share a scheduled runner in small Stable or Beta batches. Only providers with a missing or outdated APK are selected, and their build files remain isolated. Manual choices still build just the selected provider and channel.

The scheduled workflow also checks each enabled Beta APK filename. If any variant is missing or older than the selected patch release, the corresponding Beta workflow runs again. Providers that are disabled or use unsupported legacy patch formats are not automatically enabled.

And then go to Readme click download your patched apps!

For adding or maintaining automated build providers and app targets, see the [provider maintenance guide](Adding-Patch-Providers.md).

---

### Q: I want to use custom patches for patching my apps. How can I do it?

You should open the folder `Revanced-And-Revanced-Extended-Non-Root/src/patches/`. It contains a lot of folders that are named after the apps you’re patching. Each folder has two files: exclude-patches and include-patches. Edit these files with the patches you like, putting one patch per line, following the patches list here:

* For Google Photos using Loki Patches: https://github.com/lokesh-sparrow/loki-patches
* For Flightradar24 using rushiforai: https://github.com/rushiforai/morphe-patches
* For Gmail using bearinmindcat: https://github.com/bearinmindcat/morphe-patches
* For Trakt using hyzor: https://github.com/hyzor/hyzor-morphe-patches
* For Android Auto using Gearhead Patches: https://github.com/ccloud-admin/gearhead-patches
* For Waze using Forsigh: https://github.com/Forsigh/waze-patches
* For CamScanner using Heval Morphe Patches: https://github.com/heval99/Heval-Morphe-Patches
* For Revanced: https://github.com/revanced/revanced-patches
* For Revanced Extended: https://github.com/inotia00/revanced-patches/tree/revanced-extended
* For Revanced Extended forked by lavinhoque33: https://github.com/lavinhoque33/revanced-patches
* For Revanced Extended Android 6 & 7: https://github.com/kitadai31/revanced-patches-android6-7/tree/revanced-extended

For Google Photos using Loki Patches, use [gg-photos-loki](../src/patches/gg-photos-loki). The stable build uses Loki's default Google Photos patches and requires MicroG RE signed in to the same Google account. See the [Loki Google Photos guide](https://github.com/lokesh-sparrow/loki-patches/blob/main/docs/apps/google-photos.md).

For Trakt, Android Auto and Waze, use [trakt-hyzor](../src/patches/trakt-hyzor), [android-auto-gearhead](../src/patches/android-auto-gearhead) and [waze-forsigh](../src/patches/waze-forsigh), respectively.

For CamScanner using Heval Morphe Patches, use [camscanner-heval99](../src/patches/camscanner-heval99). This target currently follows the upstream pre-release channel.

For Truecaller and Shazam using Heval Morphe Patches, use [truecaller-heval99](../src/patches/truecaller-heval99). Truecaller follows Heval's upstream default patch selection; this repository does not force optional Truecaller patches. Features exposed by Heval as in-app Patch settings can be configured there, while build-time-only patches require a custom selection before rebuilding. See the [patch list](https://github.com/heval99/Heval-Morphe-Patches#-patches-list) for available patches.

For WhatsApp, use [whatsapp-mightymich](../src/patches/whatsapp-mightymich). The default patch selection is provided by [MightyMich](https://github.com/mich111discord/MightyMichs-Patches).

For Adobe Acrobat, use [adobe-acrobat-rushiranpise](../src/patches/adobe-acrobat-rushiranpise). See [patches](https://github.com/rushiranpise/morphe-patches) for available patches.

For Shazam, use [shazam-heval99](../src/patches/shazam-heval99). See [patches](https://github.com/heval99/Heval-Morphe-Patches) for available patches.

For Flightradar24, use [flightradar24-rushiforai](../src/patches/flightradar24-rushiforai) or [flightradar24-jagjordi](../src/patches/flightradar24-jagjordi). See [rushiforai patches](https://github.com/rushiforai/morphe-patches) and [jagjordi patches](https://github.com/jagjordi/morphe-patches) for available patches. The universal `Bypass private DNS` patch is excluded by default in the jagjordi selection.

For Gmail, use [gmail-bearinmindcat](../src/patches/gmail-bearinmindcat) and see [bearinmindcat patches](https://github.com/bearinmindcat/morphe-patches).

For lavinhoque33 builds, use [youtube-lavinhoque33](../src/patches/youtube-lavinhoque33) and [youtube-music-lavinhoque33](../src/patches/youtube-music-lavinhoque33). Keep `GmsCore support` enabled for non-root installations.

---

### Q: I want to use a custom file options.json. How can I do it?

You should open the folder [Revanced-And-Revanced-Extended-Non-Root/src/options/](../src/options). It contains files revanced-extended.json, anddea.json... edit those file the same as you would options.json

For Trakt, use [hyzor.json](../src/options/hyzor.json).

For Android Auto and Waze, use [gearhead.json](../src/options/gearhead.json) and [forsigh.json](../src/options/forsigh.json), respectively.

For Truecaller and Shazam using Heval Morphe Patches, use [heval99.json](../src/options/heval99.json).

For WhatsApp, use [mightymich.json](../src/options/mightymich.json).

For Adobe Acrobat, use [rushiranpise.json](../src/options/rushiranpise.json).

For Flightradar24, use [rushiforai.json](../src/options/rushiforai.json) or [jagjordi.json](../src/options/jagjordi.json). For Gmail, use [bearinmindcat.json](../src/options/bearinmindcat.json).

For lavinhoque33 builds, use [lavinhoque33.json](../src/options/lavinhoque33.json).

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

For issues with jagjordi patches, use the [patch issue tracker](https://github.com/jagjordi/morphe-patches/issues).

For issues with lavinhoque33 patches, use the [lavinhoque33 patch issue tracker](https://github.com/lavinhoque33/revanced-patches/issues).

---

### Q: How do I know these apps are safe to use?

The build scripts are open-source and use GitHub Actions to patch the apps. Most stock APKs come from APKMirror; some recipes use other explicit sources, such as the app developer’s site. Review the sources and risks before installing modified APKs.

----
