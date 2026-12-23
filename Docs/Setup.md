# Setup and recovery

## Restore this Precision

Keep a private copy of the original BOOT and OC folders away from the repository. If you have that complete working copy, use it directly. To recover the published version with the same Apple identity, extract the project and run from its root with Python 3.8 or newer.

```sh
python3 Tools/restore.py /path/to/private/EFI/OC/config.plist "$HOME/Precision3551-Restore"
```

The helper reads the identity and custom memory from your trusted previous config. It creates a new directory outside the checkout, refuses existing destinations and leaves the installed EFI alone. Keep the output private.

## Prepare another machine

1. Verify the hardware and ACPI paths before using this build. PrecisionHID expects I2C1.TPD1, DELL09C2, 0488:120A and the exact interrupt routing described in the [build notes](../Extras/PrecisionHID/README.txt). On a different board, start with a machine-specific EFI. A mismatched interrupt route may hang boot or wake.
2. Work on a separate copy of EFI. Generate unique MacBookPro16,1 values using [GenSMBIOS](https://github.com/corpnewt/GenSMBIOS). Populate SystemSerialNumber, MLB, SystemUUID and six-byte ROM under PlatformInfo → Generic. Never reuse another machine’s identifiers.
3. Set CustomMemory to false unless the modules match. Verify the USB map, wireless driver, audio layout and display connectors for your hardware. This release targets Sequoia.
4. Validate EFI/OC/config.plist with ocvalidate from [OpenCore 1.0.9](https://github.com/acidanthera/OpenCorePkg/releases/tag/1.0.9). Validation checks configuration structure. It cannot confirm a hardware match.

## USB test and rollback

- Keep the existing rescue USB intact. Copy the prepared EFI folder to a separate USB EFI partition. Verify that EFI/BOOT/BOOTx64.efi and EFI/OC/config.plist are present with no extra EFI directory in the path.
- Select the USB via Dell F12. Test brightness at login, touchpad buttons, speakers, HDMI, Wi-Fi, dock reconnect and lid wake. Press Space in GoldenGate to show auxiliary entries.
- If the test fails, remove that USB and boot the unchanged internal drive or rescue USB. If recovering an internal installation, verify the target disk and preserve its other bootloaders before replacing BOOT and OC with the private known-good copies.
- Keep the display override separate. For panel 09E5:0869 only, back up any existing files and copy the contents of Extras/DisplayVendorID-9e5 to `/Library/Displays/Contents/Resources/Overrides/DisplayVendorID-9e5/`. Restore prior files to undo. This is optional.

## Build notes

The enabled TPD1 rename and SSDT-TPD3551 pair with PrecisionHID. Keep the stock HID satellite disabled. The Intel framebuffer uses connector 2 and disable-agdc for direct HDMI. Removing the audio PCI label and adding alc-delay restored speaker output. The Titan Ridge upstream bridge has PCI-Thunderbolt enabled to correct the two ExpressCard labels. No controller firmware changes are included.
