{
  services = {
    wayvnc = {
      enable = true;
      settings = {
        address = "0.0.0.0";
        port = 5901;
        enable_pam = true;
      };
    };

    gpg-agent.enable = true;
    mpris-proxy.enable = true;
    # easyeffects.enable = true;
  };
}
