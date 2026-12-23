{
  nixos.modules.printing =
    { pkgs, ... }:
    let
      # Generated with cups-filters' `driverless` from the printer's IPP attributes. Shipping it
      # instead of using model "everywhere" keeps the queue setup from needing the printer, which
      # would otherwise fail CUPS startup whenever the printer isn't reachable.
      officejetPpd = pkgs.runCommand "hp-officejet-pro-6970-ppd" { } ''
        install -Dm444 ${./HP_OfficeJet_Pro_6970.ppd} $out/share/cups/model/HP_OfficeJet_Pro_6970.ppd
      '';
    in
    {
      services.printing = {
        enable = true;
        # Driverless (IPP Everywhere/AirPrint) printers announced over mDNS get temporary queues
        # from CUPS itself, so cups-browsed isn't needed.
        browsed.enable = false;
        drivers = [
          pkgs.cups-filters
          officejetPpd
        ];
      };

      hardware.printers = {
        ensurePrinters = [
          {
            name = "HP_OfficeJet_Pro_6970";
            description = "HP OfficeJet Pro 6970";
            location = "Home";
            deviceUri = "ipp://HPA8B13B197232.local:631/ipp/print";
            model = "HP_OfficeJet_Pro_6970.ppd";
          }
        ];
        ensureDefaultPrinter = "HP_OfficeJet_Pro_6970";
      };
    };
}
