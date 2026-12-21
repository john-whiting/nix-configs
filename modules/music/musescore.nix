{
  home.modules.music-composition =
    { pkgs, ... }:
    {
      home.packages = [
        pkgs.musescore
      ];
    };
}
