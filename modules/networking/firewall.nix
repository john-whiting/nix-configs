{
  nixos.modules.networking =
    { config, ... }:
    let
      fw = config.networking.firewall;
      default = config.services.firewalld.zones.nixos-fw-default;
    in
    {
      # firewalld lets NetworkManager put each connection in a zone, so LAN services can be open on
      # trusted networks while every other network gets the strict default zone. Assign a connection
      # with: nmcli connection modify "<name>" connection.zone home
      services.firewalld.enable = true;
      networking.nftables.enable = true;

      services.firewalld.zones = {
        # The iptables backend accepts DHCPv6 replies; the firewalld default zone doesn't unless told to.
        nixos-fw-default.services = [ "dhcpv6-client" ];

        # Everything the default zone allows, plus whatever modules add for the local network.
        home = {
          short = "Home";
          description = "Trusted network: LAN discovery and services are reachable.";
          inherit (default) target icmpBlockInversion icmpBlocks;
          services = default.services;
          # Built from networking.firewall like the default zone; default.ports holds ranges already
          # rendered as strings, which the port option doesn't accept.
          ports =
            let
              f = protocol: port: { inherit protocol port; };
            in
            map (f "tcp") (fw.allowedTCPPorts ++ fw.allowedTCPPortRanges)
            ++ map (f "udp") (fw.allowedUDPPorts ++ fw.allowedUDPPortRanges);
        };
      };
    };
}
