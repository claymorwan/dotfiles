{ host, ... }:

{
   services = {
    # Enable sound with pipewire.
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      wireplumber.enable = true;
      pulse.enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
    };

    qbittorrent = {
      enable = host == "nixos";
      extraArgs = [ "--confirm-legal-notice" ];
      serverConfig = {
        LegalNotice.Accepted = true;
        Preferences = {
          WebUI = {
            Username = "claymorwan";
            Password_PBKDF2 = "pb8aUAYrlHmB/sI2+qoabw==:LLwmTeuMOzvomc/PuVbSRWzEOVhlYIw0spAHy+LkHsgSQv3Vpd4wOkNff3NVq81WR8KwaYyf5blsHfeYlUkTOQ==";
          };

          General.Locale = "en";
        };
      };
    };

    jupyterhub = {
      enable = true;
      extraConfig = ''
        c.Authenticator.allowed_users = { "claymorwan" }
      '';
    };

    libinput.enable = true;
    power-profiles-daemon.enable = true;
    # desktopManager.plasma6.enable = true;
    printing.enable = true;
    joycond.enable = true;
    openssh.enable = true;
    blueman.enable = true;
    upower.enable = true;
    fwupd.enable = true;
    gnome.gnome-keyring.enable = true;
    # input-remapper.enable = true;
  };
}
