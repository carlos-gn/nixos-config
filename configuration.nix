{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos-dev";
  networking.networkmanager.enable = true;

  virtualisation.vmware.guest.enable = true;

  services.xserver = {
    enable = true;
    windowManager.i3.enable = true;
  };

  programs.dconf.enable = true;

  # Fonts for better terminal/UI experience
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  environment.systemPackages = with pkgs; [
    vim
    wget
    xterm
    xorg.xinit
    gnumake
    dmenu
  ];

  users.users.carlos = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.fish;
  };

  programs.fish.enable = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "24.05";
}
