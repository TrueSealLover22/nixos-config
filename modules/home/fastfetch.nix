_:

let
  inner = 60; # width between the two corners
  esc = builtins.fromJSON ''"\u001b"'';
  line = builtins.concatStringsSep "" (builtins.genList (_: "─") inner);
  # 13 = width of "│ LABEL     │"
  gap = inner + 1 - 13;
  row = label: "{#cyan}│ ${label}│${esc}[${toString gap}C{#blue}│${esc}[${toString (gap + 1)}D";
in
{
  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        # type = "file"; # see the table below for other terminals
        source = "nixos2";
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
      };

      modules = [
        {
          type = "custom";
          format = "{#blue}╭${line}╮";
        }

        {
          type = "title";
          key = row "USER      ";
        }

        {
          type = "custom";
          format = "{#blue}├${line}┤";
        }

        # --- System & OS ---
        {
          type = "os";
          key = row "OS        ";
        }

        {
          type = "host";
          key = row "HOST      ";
        }

        {
          type = "kernel";
          key = row "KERNEL    ";
        }

        {
          type = "uptime";
          key = row "UPTIME    ";
        }

        {
          type = "packages";
          key = row "PACKAGES  ";
        }

        {
          type = "custom";
          format = "{#blue}├${line}┤";
        }

        # --- Desktop & Environment ---
        {
          type = "shell";
          key = row "SHELL     ";
        }

        {
          type = "terminal";
          key = row "TERMINAL  ";
        }

        {
          type = "de";
          key = row "DE        ";
        }

        {
          type = "wm";
          key = row "WM        ";
        }

        {
          type = "theme";
          key = row "THEME     ";
        }

        {
          type = "icons";
          key = row "ICONS     ";
        }

        {
          type = "font";
          key = row "FONT      ";
        }

        {
          type = "custom";
          format = "{#blue}├${line}┤";
        }

        # --- Hardware & Network ---
        {
          type = "cpu";
          key = row "CPU       ";
        }

        {
          type = "gpu";
          key = row "GPU       ";
        }

        {
          type = "memory";
          key = row "MEMORY    ";
        }

        {
          type = "swap";
          key = row "SWAP      ";
        }

        {
          type = "disk";
          key = row "DISK      ";
        }

        {
          type = "battery";
          key = row "BATTERY   ";
        }

        {
          type = "localip";
          key = row "LOCAL IP  ";
        }

        {
          type = "custom";
          format = "{#blue}╰${line}╯";
        }

        "break"
        "colors"
      ];
    };
  };
}
