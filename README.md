# Picters Modules Manager

Companion app for [Picters Kernel](https://github.com/Picters/PictersKernel-Xiaomi17) on the **Xiaomi 17 series (SM8850)**: Xiaomi 17, 17 Pro, 17 Pro Max and 17 Ultra.

- Switch built-in Wi-Fi between **Stock** and **Inject**.
- Manage external Wi-Fi adapters and bundled USB modules.
- Adjust CPU / GPU profiles and keep settings after reboot.

## Install

Download the APK from [Releases](https://github.com/Picters/picters_modules_manager/releases/latest), or use the app included in **PictersKernelPack**. Grant root through your root manager; enable **Show system apps** if the bundled app is hidden.

Use the kernel and pack that match your **vendor KMI**: A17 / KMI 6 or A16 / KMI 5. Device detection recognises the series; it does not verify firmware compatibility. Updates open the kernel's GitHub release for manual installation.

## Build

```sh
flutter pub get
flutter build apk --release --target-platform android-arm64
```

BakaSU / KernelSU · [aircrack-ng](https://github.com/aircrack-ng) · [morrownr](https://github.com/morrownr)
