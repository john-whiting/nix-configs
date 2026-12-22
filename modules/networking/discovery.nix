{
  nixos.modules.discovery = {
    services.avahi = {
      enable = true;
      nssmdns4 = true;
      # mDNS is only accepted on trusted networks (see the home zone in networking/firewall.nix).
      openFirewall = false;
      publish = {
        enable = true;
        addresses = true;
        domain = true;
        hinfo = true;
        userServices = true;
        workstation = true;
      };
    };

    services.firewalld.zones.home.services = [ "mdns" ];
  };
}
