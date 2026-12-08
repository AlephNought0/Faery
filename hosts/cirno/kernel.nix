{
  boot = {
    initrd = {
      kernelModules = [];
      availableKernelModules = ["nvme" "xhci_pci" "usbhid" "usb_storage" "sd_mod" "sdhci_pci"];
    };
    kernelModules = [];
    blacklistedKernelModules = [];
  };
}
