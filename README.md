# ZX Tape Loader (iOS)

iPhone and iPad app that wraps the single-file **ZX Spectrum Mobile Tape & Image Loader / ASM Converter v1.5.2.9** web app in a `WKWebView`.
It works fully offline and needs no special permissions.

The fork is used with [my repo](https://github.com/CSJ486/zx-spectrum-tape-image-editor)
[Android Version](https://github.com/CSJ486/ZX-Spectrum-Maker-Android)

## What's included
- The full web app, bundled as `ZXTapeLoader/index.html`
- Your app icon (`Assets.xcassets/AppIcon`) and splash image (`Assets.xcassets/Splash` + `LaunchScreen.storyboard`); the splash also fades out inside the app after the page loads
- **Saving files:** `.TAP`, `.TZX`, `.WAV` and listing downloads are written to the app's Documents folder (visible in the Files app under *On My iPhone > ZX Tape Loader*) and the share sheet opens so you can save them elsewhere
- Image/file pickers, UI sounds and tape playback (audio plays even with the silent switch on)
- Safe-area layout for notch / Dynamic Island, iPhone and iPad, all orientations

## iOS versions
| Setting | Value |
|---|---|
| Minimum iOS (deployment target) | **11.0** |
| Built against (base SDK) | the SDK of the Xcode you use: Xcode 16 = iOS 18, Xcode 26 = iOS 26 |
| Liquid Glass | Automatic on iOS 26+ when built with Xcode 26. The save toast uses a glass effect there and a normal blur on older iOS |

Apple has no "target SDK" setting like Android. Your app is *built against* the newest SDK and *runs on* everything down to the deployment target.

**Important:** current Xcode versions no longer support iOS 11 as a deployment target (Xcode 16 and later start at iOS 12, and Apple's own App Store validation currently asks for iOS 15 or newer). The project is set to 11.0 as you asked, and the GitHub workflow tries 11.0, then 12.0, 13.0 and 15.0 until one builds, then writes which one worked into `build-info.txt`. If Xcode refuses 11.0 on your Mac, set *Minimum Deployments* to the lowest value it accepts (Project > Info).

## Build the IPA on GitHub (no Mac needed)
1. Upload everything in this folder to a new GitHub repository (keep the `.github` folder).
2. Open the **Actions** tab. **Build iOS app** runs on every push, or choose **Run workflow**.
3. Download the **ZXTapeLoader-unsigned-ipa** artifact.

iOS apps are `.ipa` files, not `.apk` (that is Android). The IPA from GitHub is **unsigned**: Apple only lets signed apps run, so install it with a tool that signs it with your Apple ID, such as AltStore or Sideloadly, or sign it with a paid Apple Developer account for TestFlight / App Store.

## iPhone Duo (foldable) support (**Coming Soon**)
The app follows Apple's iPhone Duo guidance:
- **Scene-based window** (`SceneDelegate`) instead of a fixed screen-sized window, so the app resizes when the phone is closed, opened or partly folded, and in Split View. iOS 12 and earlier still use the classic window.
- **No `UIScreen.main` sizing** and no device-orientation logic. The web view is pinned to the safe-area guide, so camera, hinge and status-bar insets (which can differ per side) are respected.
- **All orientations** are enabled, and `UIRequiresFullScreen` is not set, as required for multitasking and resizing.
- **Responsive page:** when the window is wide (about 760 pt or more, such as the inner display, iPad or a landscape phone) the page shows the Spectrum screen on the left and the controls on the right. On narrow windows (outer display, normal iPhones) it stays a single column.

To get the full edge-to-edge layout Apple requires building with **Xcode 27.1 / the iOS 27.1 SDK**; older SDKs run letterboxed in the middle of the inner display. The GitHub workflow picks the newest stable Xcode on the runner and prints it in the log. Test locally with the **iPhone Duo simulator in Xcode 27.1 (Device Hub)** in closed, open and half-folded poses.

Not used (iOS 27.1-only APIs, so they can't be compiled with older Xcode): `ArrangementView`, `UIHingeInteraction` and reserved regions. They can be added later behind availability checks if you want hinge-aware layouts.

## Testing in Appetize.io or the Xcode simulator
Appetize only runs **iOS Simulator builds**, never device IPAs. Upload **`ZXTapeLoader-simulator.zip`** (artifact of the workflow, or attached to the Release). It is a universal build (arm64 + x86_64) so it works on every Appetize device model. If a device is still shown as "Unsupported by app", open the workflow log step *Build Simulator app* and check the printed `MinimumOSVersion` and architectures.

## GitHub Release (download page with the IPAs)
The workflow builds a **Release** and a **Debug** IPA (both unsigned) and can publish them in a GitHub **Release**, with the matching section of `CHANGELOG.md` as the notes. Two ways:
- **By hand:** Actions tab > *Build iOS app (unsigned IPA)* > **Run workflow**, type a tag such as `v1.5.2.9` and run it.
- **By tag:** `git tag v1.5.2.9 && git push origin v1.5.2.9`

Use a new tag for every version. If the Release step reports a permissions error, set *Settings > Actions > General > Workflow permissions* to **Read and write**.

## Build in Xcode (Mac)
1. Open `ZXTapeLoader.xcodeproj`.
2. Select the **ZXTapeLoader** target > Signing & Capabilities, choose your Team, and change the Bundle Identifier from `com.zxtape.loader` to your own.
3. Pick a device or simulator and press Run.

## Updating the web app
Replace `ZXTapeLoader/index.html` with a newer build (keep the name). Raise `MARKETING_VERSION` and `CURRENT_PROJECT_VERSION` in the target's build settings.

## Notes
- The app uses the classic `AppDelegate` lifecycle because iOS 11 has no scenes. Newer iOS versions may print a console notice about adopting scenes; the app still runs.
- Liquid Glass code is wrapped in `#if compiler(>=6.2)`, so older Xcode versions skip it and still build.

## License and trademarks
The source code is released under the [MIT License](LICENSE).

"Sinclair" and "ZX Spectrum" are trademarks of their respective owners. This project is an unofficial fan-made tool and is not affiliated with or endorsed by them. The icon and splash artwork that uses those names and the rainbow stripes are **not** covered by the MIT License.