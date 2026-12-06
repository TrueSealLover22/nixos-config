{ ... }:

{
  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        type = "file"; # see the table below for other terminals
        source = ./ascii-art.txt;
        width = 40; # size in terminal columns
        height = 26; # size in terminal rows
        padding = {
          top = 1;
          left = 2;
          right = 3;
        };
      };

      display = {
        separator = " ";
        key.width = 12;
      };

      modules = [
        {
          type = "custom";
          format = "{#blue}╭────────────────────────────────────────╮";
        }

        {
          type = "title";
          key = "{#cyan}│ USER      │";
        }

        {
          type = "custom";
          format = "{#blue}├────────────────────────────────────────┤";
        }

        # --- System & OS ---
        {
          type = "os";
          key = "{#cyan}│ OS        │";
        }

        {
          type = "host";
          key = "{#cyan}│ HOST      │";
        }

        {
          type = "kernel";
          key = "{#cyan}│ KERNEL    │";
        }

        {
          type = "uptime";
          key = "{#cyan}│ UPTIME    │";
        }

        {
          type = "packages";
          key = "{#cyan}│ PACKAGES  │";
        }

        {
          type = "custom";
          format = "{#blue}├────────────────────────────────────────┤";
        }

        # --- Desktop & Environment ---
        {
          type = "shell";
          key = "{#cyan}│ SHELL     │";
        }

        {
          type = "terminal";
          key = "{#cyan}│ TERMINAL  │";
        }

        {
          type = "de";
          key = "{#cyan}│ DE        │";
        }

        {
          type = "wm";
          key = "{#cyan}│ WM        │";
        }

        {
          type = "theme";
          key = "{#cyan}│ THEME     │";
        }

        {
          type = "icons";
          key = "{#cyan}│ ICONS     │";
        }

        {
          type = "font";
          key = "{#cyan}│ FONT      │";
        }

        {
          type = "custom";
          format = "{#blue}├────────────────────────────────────────┤";
        }

        # --- Hardware & Network ---
        {
          type = "cpu";
          key = "{#cyan}│ CPU       │";
        }

        {
          type = "gpu";
          key = "{#cyan}│ GPU       │";
        }

        {
          type = "memory";
          key = "{#cyan}│ MEMORY    │";
        }

        {
          type = "swap";
          key = "{#cyan}│ SWAP      │";
        }

        {
          type = "disk";
          key = "{#cyan}│ DISK      │";
        }

        {
          type = "battery";
          key = "{#cyan}│ BATTERY   │";
        }

        {
          type = "localip";
          key = "{#cyan}│ LOCAL IP  │";
        }

        {
          type = "custom";
          format = "{#blue}╰────────────────────────────────────────╯";
        }

        "break"
        "colors"
      ];
    };
  };
}
