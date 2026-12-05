Peripheral firmware (Wi-Fi, webcam, ...) is not stored in this repo.
The Asahi installer puts it on the ESP as `vendorfw/firmware.cpio`, and the initrd loads it from there at boot.
See `hardware.asahi.peripheralFirmwareDirectory` in nixos-apple-silicon if you ever need to extract it at build time instead.
