unit ExQemuSD;
{$mode objfpc}{$H+}
interface
uses GlobalConfig;

implementation
initialization
  { Select the SDHCI controller emulated by QEMU before RaspberryPi loads. }
  BCM2708_REGISTER_SDHOST := False;
  BCM2708_REGISTER_SDIO := False;
  BCM2708_REGISTER_SDHCI := True;
end.
