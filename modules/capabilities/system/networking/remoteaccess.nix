{ lib, config, ... }:
let
  requested = config.gb.requires.system.networking.remoteaccess != [ ];
in
{
  config = lib.mkIf requested {
    services.tailscale.enable = true;

    networking.firewall = {
      allowedUDPPorts = [ config.services.tailscale.port ];
      trustedInterfaces = [ "tailscale0" ];
    };
  };
}
