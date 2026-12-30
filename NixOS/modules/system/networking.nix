{ pkgs, host, ... }:

{
  environment.systemPackages = with pkgs; [
    firewalld-gui
  ];

  networking = {
    hostName = host;
    networkmanager.enable = true;
    nftables.enable = true;
  };

  services.firewalld = {
    enable = true;
    services = {
      kdeconnect = {
        short = "KDE Connect";
        ports = [
          {
            port = {
              from = 1714;
              to = 1764;
            };
            protocol = "tcp";
          }
          {
            port = {
              from = 1714;
              to = 1764;
            };
            protocol = "udp";
          }
        ];
      };

      localsend = {
        short = "LocalSend";
        ports = [
          {
            port = 53317;
            protocol = "tcp";
          }
          {
            port = 53317;
            protocol = "udp";
          }
        ];
      };
    };
    
    zones = {
      nixos-fw-default = {
        services = [
          "kdeconnect"
          "localsend"
          "packet"
          "http"
          "https"
        ];
      };
    };
  };
}
