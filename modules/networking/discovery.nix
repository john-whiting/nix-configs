{
  nixos.modules.discovery = {
    services.avahi = {
      enable = true;
      nssmdns4 = true;
      # mDNS is only accepted on trusted networks (see the home zone in networking/firewall.nix).
      openFirewall = false;
      # Announcements go out on every network, so HINFO (OS/CPU) and _workstation stay at their
      # default of off.
      settings.publish = {
        disable-publishing = false;
        disable-user-service-publishing = false;
        publish-addresses = true;
        publish-domain = true;
      };
    };

    services.firewalld.zones.home.services = [ "mdns" ];
  };
}
