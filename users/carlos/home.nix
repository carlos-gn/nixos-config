{ config, pkgs, ... }:

{
  home.username = "carlos";
  home.homeDirectory = "/home/carlos";

  # All your packages
  home.packages = with pkgs; [
    # Editors
    neovim
    
    # Terminal & File managers
    ghostty
    yazi
    
    # Browser
    firefox
    
    # Dev languages & tools
    zig
    go
    fnm
    python3
    
    # Build tools
    gcc
    gnumake
    
    # CLI utilities
    ripgrep
    fd
    bat
    eza
    fzf
    git
    htop
    tree
    jq
    lazygit
    xclip
    
    # LSP servers for LazyVim
    lua-language-server
    nil  # Nix LSP
    nixfmt-rfc-style
    stylua
    
    # Theming
    gruvbox-dark-gtk
    gruvbox-dark-icons-gtk
  ];

  # Helix as default editor
  programs.helix = {
    enable = true;
    defaultEditor = true;
    settings = {
      theme = "gruvbox";
      editor = {
        line-number = "relative";
        cursorline = true;
        color-modes = true;
      };
    };
  };

  # GTK theming
  gtk = {
    enable = true;
    theme = {
      name = "Gruvbox-Dark";
      package = pkgs.gruvbox-dark-gtk;
    };
    iconTheme = {
      name = "Gruvbox-Dark";
      package = pkgs.gruvbox-dark-icons-gtk;
    };
  };

  # Fish shell
  programs.fish = {
    enable = true;
    
    interactiveShellInit = ''
      # Install Fisher if not already installed
      if not functions -q fisher
        curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher
      end
      
      # Install Hydro prompt
      fisher list | grep -q jorgebucaran/hydro || fisher install jorgebucaran/hydro
      
      # Initialize fnm
      fnm env --use-on-cd | source
      
      # Gruvbox colors for Fish
      set -g fish_color_normal ebdbb2
      set -g fish_color_command b8bb26
      set -g fish_color_quote fabd2f
      set -g fish_color_redirection 83a598
      set -g fish_color_end fb4934
      set -g fish_color_error fb4934
      set -g fish_color_param d3869b
      set -g fish_color_comment 928374
      set -g fish_color_selection --background=504945
      set -g fish_color_search_match --background=504945
      set -g fish_color_operator fe8019
      set -g fish_color_escape d65d0e
      set -g fish_color_autosuggestion 928374
    '';
    
    shellAliases = {
      ls = "eza";
      ll = "eza -l";
      la = "eza -la";
      cat = "bat";
      vim = "nvim";
      vi = "nvim";
    };
  };

  # Bat config
  programs.bat = {
    enable = true;
    config = {
      theme = "gruvbox-dark";
    };
  };

  # Git config
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Carlos";
        email = "21148423+carlos-gn@users.noreply.github.com";
      };
      init = {
        defaultBranch = "main";
      };
    };
  };

  # Yazi file manager config
  programs.yazi = {
    enable = true;
    enableFishIntegration = true;
    settings = {
      manager = {
        show_hidden = true;
      };
    };
  };

  # i3 with Gruvbox colors
  xsession.windowManager.i3 = {
    enable = true;
    config = {
      terminal = "ghostty";
      modifier = "Mod4";
      
      # Gruvbox color scheme
      colors = {
        focused = {
          border = "#b8bb26";
          background = "#b8bb26";
          text = "#282828";
          indicator = "#b8bb26";
          childBorder = "#b8bb26";
        };
        focusedInactive = {
          border = "#504945";
          background = "#504945";
          text = "#ebdbb2";
          indicator = "#504945";
          childBorder = "#504945";
        };
        unfocused = {
          border = "#3c3836";
          background = "#3c3836";
          text = "#928374";
          indicator = "#3c3836";
          childBorder = "#3c3836";
        };
        urgent = {
          border = "#fb4934";
          background = "#fb4934";
          text = "#282828";
          indicator = "#fb4934";
          childBorder = "#fb4934";
        };
      };
      
      bars = [{
        position = "bottom";
        statusCommand = "${pkgs.i3status}/bin/i3status";
        colors = {
          background = "#282828";
          statusline = "#ebdbb2";
          separator = "#928374";
          
          focusedWorkspace = {
            border = "#b8bb26";
            background = "#b8bb26";
            text = "#282828";
          };
          activeWorkspace = {
            border = "#504945";
            background = "#504945";
            text = "#ebdbb2";
          };
          inactiveWorkspace = {
            border = "#3c3836";
            background = "#3c3836";
            text = "#928374";
          };
          urgentWorkspace = {
            border = "#fb4934";
            background = "#fb4934";
            text = "#282828";
          };
        };
      }];
      
      keybindings = let
        modifier = "Mod4";
      in {
        "${modifier}+Return" = "exec ghostty";
        "${modifier}+d" = "exec dmenu_run";
        "${modifier}+Shift+q" = "kill";
        "${modifier}+Shift+e" = "exec i3-msg exit";
      };
    };
  };

  # Ghostty terminal - Gruvbox theme
  home.file.".config/ghostty/config".text = ''
    theme = Gruvbox Dark
    font-family = "JetBrainsMono Nerd Font"
    font-size = 12
    background-opacity = 0.95
  '';

  # LazyVim installation automation
  home.activation.installLazyVim = config.lib.dag.entryAfter ["writeBoundary"] ''
    if [ ! -d "$HOME/.config/nvim" ]; then
      ${pkgs.git}/bin/git clone https://github.com/LazyVim/starter "$HOME/.config/nvim"
      rm -rf "$HOME/.config/nvim/.git"
    fi
  '';

  home.stateVersion = "24.05";
}
