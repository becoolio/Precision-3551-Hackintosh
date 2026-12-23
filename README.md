# 💻 Dell Precision 3551 Hackintosh

<p align="center">
  <img src="Docs/precision.png" width="220" alt="Precision 3551 with a purple mountain sunset on the display">
  <br>
  <strong>macOS Sequoia · Intel Core i5-10400H · UHD Graphics 630</strong>
</p>

[![macOS](https://img.shields.io/badge/macOS-Sequoia_15.8.3-6053A4)](#-opencore-versions)
[![OpenCore](https://img.shields.io/badge/OpenCore-1.0.9-2275BB)](#-opencore-versions)
[![Graphics](https://img.shields.io/badge/Graphics-Metal_3-168165)](#-working)
[![Trackpad](https://img.shields.io/badge/I2C-Interrupt_driven-168165)](Extras/PrecisionHID/README.txt)

[Download v1.0.0](https://github.com/becoolio/Precision-3551-Hackintosh/releases/tag/v1.0.0) · [Setup and recovery](Docs/Setup.md) · [Driver inventory](Docs/Inventory.md) · [Latitude 5520 project](https://github.com/becoolio/Latitude-5520-Hackintosh)

This is the EFI from my Dell Precision 3551 running Sequoia. The biggest improvements were getting the built-in touchpad working without polling, bringing the display up immediately at login, and restoring HDMI hot-plug.

> [!WARNING]
> Generate your own MacBookPro16,1 identity before booting. PrecisionHID changes interrupt routing for one specific Dell touchpad. Check the hardware match and keep a working recovery USB before testing.

## 🌿 System Specification

| Component | Tested configuration |
| --- | --- |
| CPU | Intel Core i5-10400H · Comet Lake-H · 2.60 GHz |
| Chipset | Intel WM490 |
| Graphics | Intel UHD Graphics 630 · framebuffer `0x3EA50009` |
| Display | 15.6″ · 1920 × 1080 at 60 Hz · panel `09E5:0869` |
| Memory | 32 GB · 2 × Samsung 16 GB DDR4-2933 · M471A2K43DB1-CWE |
| Storage | Samsung PM991a · 512 GB NVMe |
| Audio | Realtek ALC236 · AppleALC layout 11 |
| Networking | Intel I219-LM Ethernet · Intel CNVi Wi-Fi · Intel Bluetooth `8087:0026` |
| Input | Dell I²C `DELL09C2` · `0488:120A` · PS/2 keyboard |
| Expansion | Intel JHL7540 Titan Ridge · Realtek RTS525A microSD |

## 🍃 OpenCore Versions

| Component | Version or setting |
| --- | --- |
| macOS | Sequoia 15.8.3 · build 24H241 |
| OpenCore | 1.0.9 · x64 · validated with matching ocvalidate |
| SMBIOS | MacBookPro16,1 · identifiers removed |
| Picker | OpenCanopy · GoldenGate · 5 seconds · Space reveals auxiliary entries |
| Boot arguments | `alcid=11 -igfxblr` |

## 🍁 BIOS Settings

Use UEFI boot and a spare FAT32 EFI partition for testing. Keep the known-good firmware settings for this machine. OpenCore has `SecureBootModel` disabled and `AppleXcpmCfgLock` enabled. Those are configuration values, not a dump of the Dell BIOS. Avoid copying the Latitude 5520’s firmware offsets to this model.

## ⚠️ Attention

- The release includes the complete active BOOT and OC folders with personal identifiers removed. The old test configurations and backup folders are excluded.
- The supplied RAM description is static. Disable `PlatformInfo → CustomMemory` if your DIMMs differ.
- The [display name and icon](Extras/DisplayVendorID-9e5) are separate macOS overrides. Only install them for the matching panel.
- Start with the [USB test and rollback guide](Docs/Setup.md). Never publish a populated config.plist.

## ✅ Working

- [x] Intel UHD 630 acceleration, Metal 3 and hardware video decoding
- [x] Internal backlight at login and brightness keys
- [x] Touchpad tracking, two-finger scrolling, both buttons and click-drag without polling
- [x] Lid sleep and wake on battery, including touchpad recovery in short tests
- [x] Internal speakers with AppleALC and a 500 ms initialization delay
- [x] Direct HDMI and reconnect after unplugging
- [x] Dell WD19S DisplayPort at 1080p/60 and USB hub at 5 Gb/s
- [x] Intel Wi-Fi and battery level reporting
- [x] NVMeFix loaded and APST enabled

## ❌ Not Working or Still Under Test

| Area | Observed behavior |
| --- | --- |
| microSD | Reader detected. One 8 GB card reported 32 MB. Do not rely on it for storage. |
| Thunderbolt | PCI controllers appear by name. The dedicated macOS page remains empty. The WD19S uses USB-C and cannot verify Thunderbolt tunneling. |
| SMBus | BUS0 exists without an enumerated child. AppleSMBusPCI remains unattached. No fabricated diagnostic device. |
| USB-C | One earlier reconnect lost SuperSpeed and Ethernet. Subsequent tests reached 5 Gb/s. |
| Bluetooth | Firmware loaded on internal HS06. macOS says THIRD_PARTY_DONGLE. Pairing and Continuity need testing. |
| Audio and Ethernet | Microphone, line input and Ethernet adapters detected. Recording and wired throughput unverified. |
| Power | Extended standby drain and docked wake after the bridge change remain untested. |

## 🌱 Credits

Thanks to [Acidanthera](https://github.com/acidanthera), [Dortania](https://dortania.github.io/OpenCore-Install-Guide/), [VoodooI2C](https://github.com/VoodooI2C), [OMGJL](https://github.com/OMGJL/latitude-5310-voodooi2c-apic-alias), [OpenIntelWireless](https://github.com/OpenIntelWireless), [USBToolBox](https://github.com/USBToolBox) and [0xFireWolf](https://github.com/0xFireWolf). Bundled components retain their upstream licenses. See the [PrecisionHID source patch and build notes](Extras/PrecisionHID/README.txt).
