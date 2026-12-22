{
  nixos.modules.discovery = {
    services.avahi = {
      enable = true;
      nssmdns4 = true;
      # mDNS is only accepted on trusted networks (see the home zone in networking/firewall.nix).
      openFirewall = false;
      settings.publish = {
        disable-publishing = false;
        disable-user-service-publishing = false;
        publish-addresses = true;
        publish-domain = true;
        publish-hinfo = true;
        publish-workstation = true;
      };
    };

    services.firewalld.zones.home.services = [ "mdns" ];
  };
}
