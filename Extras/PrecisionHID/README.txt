Precision 3551 • Sequoia 15.8.3 • experimental touchpad build

Recovery
Use a separate, known-good recovery USB and restore your previous EFI. See Docs/Setup.md.

Test
After starting from the internal drive, check cursor tracking, two-finger scrolling, physical left and right buttons, and click-drag release. Save work before testing sleep and wake. Inspect ioreg -lrn TPD1 -d1 for APIC and ioreg -lrn VoodooI2CHIDDevice -d1 for apic-alias, source 40, destination 110. Counters update in batches. The previous GPIO setup could generate hundreds of interrupts per second without useful input.

Source
Based on OMGJL's Latitude 5310 work at https://github.com/OMGJL/latitude-5310-voodooi2c-apic-alias/tree/b561b30effe0b176f81ac915dcd7e5625656dd8a
Adapted to DELL09C2, VID 0488 PID 120A, Cannon Lake-H GPP_D14, PADCFG 0xFD6D0860 and IOAPIC 0xFEC00000. No idle watchdog. Bounded retries drain pending input on an asserted line. This experiment changes interrupt routing in memory and could fail on boot or wake. The addresses are specific to this machine.

Build layout under a scratch directory
core = VoodooI2C/VoodooI2C at 1b660b65a9d82965c07df7be49c9ab468fb666b9
core/Dependencies/VoodooGPIO = VoodooI2C/VoodooGPIO at fa247b01d4bd581638b7da556a82d6449052d578
core/VoodooI2C Satellites/VoodooI2CHID = VoodooI2C/VoodooI2CHID at 63332412418fee744bff507acb012796c023aa82
hid is a symlink to that VoodooI2CHID checkout.
src/MacKernelSDK-master = acidanthera/MacKernelSDK at 3f750085caa17ec3a7880f11c11bf4f48cd6a164
patch -d hid -p1 <Precision3551.patch
bash cc.sh hid/VoodooI2CHID/*.cpp hid/VoodooI2CHID/{Overrides,Sensors}/*.cpp
bash link.sh
iasl -p SSDT-TPD3551 alias3551.dsl

The newhid executable uses the installed VoodooI2CHID Info.plist in a separate PrecisionHID.kext bundle. The OpenCore configuration disables the four TPD1 GPIO patches, renames the unique TPD1 _CRS method to XCRS, loads SSDT-TPD3551 and substitutes PrecisionHID for the HID satellite only. The companion EFI is at the repository root.
Driver patch licensed under GPL-2.0. Original VoodooI2C by Alexandre Daoud, CoolStar and contributors. APIC alias and button handling derived from OMGJL, modified for the Precision 3551.
