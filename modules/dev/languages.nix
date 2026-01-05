{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Editors
    helix
    neovim
    
    # Languages
    zig
    go
    
    # Node manager
    fnm
    
    # Dev tools
    gcc
    gnumake
    pkg-config
    
    # Terminal and browser
    ghostty
    firefox
  ];
}
