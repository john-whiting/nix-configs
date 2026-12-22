{
  perSystem = {
    nixpkgs.config.allowUnfreePackages = [
      "steam"
      "steam-unwrapped"
    ];
  };

  nixos.modules.gaming =
    { lib, pkgs, ... }:
    {
      programs.steam = {
        enable = true;
        gamescopeSession.enable = true;
      };

      # Remote Play, local game transfers and Source dedicated servers, on trusted networks only.
      # Same ports as programs.steam's *.openFirewall options, which would open them everywhere.
      services.firewalld.zones.home.ports =
        let
          tcp = port: {
            protocol = "tcp";
            inherit port;
          };
          udp = port: {
            protocol = "udp";
            inherit port;
          };
        in
        map tcp [
          27015
          27036
          27037
          27040
        ]
        ++ map udp [
          10400
          10401
          27015
          27036
          {
            from = 27031;
            to = 27035;
          }
        ];

      # NOTE: https://github.com/NixOS/nixpkgs/issues/523200
      security.wrappers.bwrap = lib.mkForce {
        source = "${pkgs.bubblewrap}/bin/bwrap";
        owner = "root";
        group = "root";
        setuid = false;
        setgid = false;
      };
    };
}
