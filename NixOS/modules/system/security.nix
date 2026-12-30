{
  security = {
    polkit.enable = true;
    rtkit.enable = true;
    sudo.enable = true;
  };

  services.clamav = {
    updater.enable = true;
    # daemon.enable = true;
    # scanner.enable = true;
  };
}
