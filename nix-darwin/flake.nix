{
  description = "Joe's Darwin system flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:LnL7/nix-darwin";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      nix-darwin,
      ...
    }:
    let
      configuration =
        { pkgs, ... }:
        let
          # Build the calinator application from its GitHub source.
          calinator = pkgs.rustPlatform.buildRustPackage {
            pname = "calinator";
            version = "0.2.4";

            src = pkgs.fetchFromGitHub {
              owner = "smanookian";
              repo = "calinator";
              rev = "main";
              hash = "sha256-t+LD23/Al2rIpdzi037yW1qXdtitiQvjoiQ+XeRH12w=";
            };

            cargoHash = "sha256-CWo2Qrl3jBCIShouBEmaCGlKIS0f0c8IKncEQXLxowk=";

            nativeBuildInputs = with pkgs; [
              pkg-config
            ];

            buildInputs = with pkgs; [
              openssl
              sqlite
            ];

            doCheck = false;
          };

          # Build otter-launcher (TUI launcher with vi/emacs keybinds).
          otter-launcher = pkgs.rustPlatform.buildRustPackage {
            pname = "otter-launcher";
            version = "0.8.2";

            src = pkgs.fetchFromGitHub {
              owner = "kuokuo123";
              repo = "otter-launcher";
              rev = "c4854a4eb299a466d5a86848845213516ca6c98c";
              hash = "sha256-pQWRckUZF5ICm0+sziNkIyqUnZER1F2QF52mCO/O2TU=";
            };

            cargoHash = "sha256-k9QM5ZKvyPxfwF6oct3LaxjEDipeN2WLParlU2pAJkg=";

            # Upstream pins arboard to wayland-data-control only; on macOS use default features.
            postPatch = pkgs.lib.optionalString pkgs.stdenv.hostPlatform.isDarwin ''
              substituteInPlace Cargo.toml \
                --replace-fail \
                'arboard = { version = "3.7.0", default-features = false, features = ["wayland-data-control"] }' \
                'arboard = { version = "3.7.0" }'
            '';

            doCheck = false;
          };

          # Build Craft applications from their release DMGs.
          mkCraft =
            {
              name,
              version,
              hash,
            }:
            pkgs.stdenv.mkDerivation {
              pname = name;
              inherit version;

              __noChroot = true;

              src = pkgs.fetchurl {
                url = "https://github.com/storytold/${name}/releases/download/v${version}/${name}-${version}-macos-universal.dmg";
                inherit hash;
              };

              unpackPhase = ''
                mkdir -p mnt
                /usr/bin/hdiutil attach -nobrowse -mountpoint mnt "$src"
                cp -r mnt/*.app .
                /usr/bin/hdiutil detach mnt
              '';

              installPhase = ''
                mkdir -p $out/Applications
                cp -r *.app "$out/Applications/"
              '';
            };

          # Applications distributed by Storytold.
          craftApps = [
            (mkCraft {
              name = "photocraft";
              version = "0.11.1";
              hash = "sha256-kRTL9a2i+fqRtFZtBTJXkky9UOR3sgfqP99xiKTs+9M=";
            })
            (mkCraft {
              name = "vectorcraft";
              version = "0.13.1";
              hash = "sha256-uTLDiSegB/MCGMTtQEpcSKP0FnTW5MVgpmLH/9vbcG8=";
            })
            (mkCraft {
              name = "filmcraft";
              version = "0.9.0";
              hash = "sha256-1lSiO70DlWGmm8VTAgN2kEDKSWHiKCRau4Q3UlJtISQ=";
            })
            (mkCraft {
              name = "lightcraft";
              version = "0.9.1";
              hash = "sha256-Xj/ed1XQ/Q+pERT8WO9RCTqBthd9zZrs4BQrTsEOHFo=";
            })
            (mkCraft {
              name = "pdfcraft";
              version = "0.9.0";
              hash = "sha256-EWc4BFpoRj6xpGXm6u8iZpAqrGmqGhXkocFHLDHYq+k=";
            })
            (mkCraft {
              name = "soundcraft";
              version = "0.10.0";
              hash = "sha256-U7Q012KwpNU541Qo60g4sD/RI+M7+5Pdbd/fsnSJ5Pg=";
            })
          ];
        in
        {
          nixpkgs.config.allowUnfree = true;
          fonts.packages = [
            # SF Mono is provided by macOS; install only the extra symbols.
            pkgs.nerd-fonts.symbols-only
          ];

          # Packages are grouped by their primary use.
          environment.systemPackages = [
            # System inspection and utilities
            pkgs.htop-vim
            pkgs.basalt
            pkgs.btop
            pkgs.fastfetch
            pkgs.tree
            pkgs.eza

            # Development tools
            pkgs.pandoc
            pkgs.go
            pkgs.nodejs_22
            (pkgs.python312.withPackages (ps: [ ps.pip ]))
            pkgs.uv
            pkgs.libreoffice-bin
            pkgs.vscode
            pkgs.antigravity-ide
            pkgs.git
            pkgs.stow
            pkgs.platformio-core
            pkgs.bwbasic
            pkgs.ffmpeg
            pkgs.oxipng
            pkgs.yt-dlp

            #nvim tools
            pkgs.tree-sitter

            # AI tools
            pkgs.opencode
            pkgs.pi-coding-agent
            pkgs.atuin
            # pkgs.openclaw !!!marked as insecure
            (pkgs.writeShellScriptBin "freebuff" '' exec ${pkgs.nodejs}/bin/npx --yes freebuff@latest "$@"'')


            # Virtualization and containers
            pkgs.orbstack
            pkgs.utm
            pkgs.docker
            pkgs.kind
            pkgs.kubectl
            pkgs.kubernetes-helm
            pkgs.minikube
            pkgs.k9s

            # Shell and terminal workflow
            pkgs.aerospace
            pkgs.neovim
            pkgs.tuios
            otter-launcher
            pkgs.jqp
            pkgs.lazygit
            pkgs.gh
            pkgs.delta
            pkgs.gh-dash
            pkgs.gh-enhance
            pkgs.diffnav
            pkgs.harlequin
            pkgs.lazydocker
            pkgs.nixfmt
            pkgs.nil #nix lang server
            pkgs.starship
            pkgs.fzf
            pkgs.ripgrep
            pkgs.fd
            pkgs.zoxide
            pkgs.pay-respects

            # Terminal applications
            calinator
            pkgs.lynx
            pkgs.browsh
            pkgs.brotli #helper for lynx: decompresses brotli-compressed data
            pkgs.kew
            pkgs.discordo
            pkgs.neomutt
            pkgs.yazi
            pkgs.taskwarrior3
            pkgs.taskwarrior-tui
            pkgs.w3m
            pkgs.chafa
            pkgs.moon-buggy

            # Network and storage diagnostics
            pkgs.nmap
            pkgs.f3

            # Messaging and account utilities
            pkgs.nicotine-plus
            pkgs.isync
            pkgs.msmtp
            pkgs.pass
          ]
          ++ craftApps;

          # Put packaged applications in a dedicated Applications folder.
          system.activationScripts.applications.text = ''
            mkdir -p "/Applications/Nix Apps"
            ${pkgs.lib.concatMapStrings (pkg: ''
              for app in "${pkg}"/Applications/*.app; do
                  ln -sfn "$app" "/Applications/Nix Apps/$(basename "$app")"
              done
            '') craftApps}
          '';

          # Reconcile Pi packages declared in ~/.pi/agent/settings.json
          # (stow-managed from dotfiles/pi). Pinned specs mirror that file;
          # pi also auto-installs missing packages on startup, so failures
          # here (e.g. offline) are non-fatal.
          system.activationScripts.piPackages.text = ''
            pi_pkgs="billion-context@0.1.219 pi-mcp-adapter@7.0.1 modern-web-guidance@1.0.4 pi-sleep-agent@0.8.29 pi-web-access@0.48.0 openwiki@0.9.0 pi-claude-bridge@0.13.3 @onkernel/browser-loop@0.12.1 pi-plan-limits@0.5.0"
            for spec in $pi_pkgs; do
              name=''${spec%@*}
              dir="/Users/jkbresee/.pi/agent/npm/node_modules/$name"
              if [ ! -d "$dir" ]; then
                echo "Installing pi package $spec ..."
                /usr/bin/sudo -H -u jkbresee ${pkgs.pi-coding-agent}/bin/pi install "npm:$spec" >/dev/null 2>&1 || echo "warning: failed to install pi package $spec" >&2
              fi
            done
          '';

          # Window management (AeroSpace is in environment.systemPackages and
          # configured via ~/.aerospace.toml so `renix` does not restart it)
          # services.sketchybar.enable = true;

          # macOS preferences
          system.defaults.dock = {
            expose-group-apps = true;
            autohide = true;
            show-recents = false;
            tilesize = 54;
          };
          system.defaults.finder = {
            AppleShowAllFiles = true;
            FXEnableExtensionChangeWarning = false;
            FXPreferredViewStyle = "clmv";
            ShowPathbar = true;
            ShowStatusBar = true;
          };
          system.defaults.NSGlobalDomain = {
            AppleInterfaceStyle = "Dark";
            NSAutomaticCapitalizationEnabled = false;
            NSAutomaticPeriodSubstitutionEnabled = false;
            NSAutomaticSpellingCorrectionEnabled = false;
            NSWindowShouldDragOnGesture = true;
          };
          system.defaults.spaces.spans-displays = false;

          # Shell and security
          programs.zsh.enable = true;
          security.pam.services.sudo_local.touchIdAuth = true;

          # System identity and compatibility
          nix.enable = false;
          system.stateVersion = 5;
          system.primaryUser = "jkbresee";
          nixpkgs.hostPlatform = "aarch64-darwin";
          system.configurationRevision = self.rev or self.dirtyRev or null;

          # GUI applications and formulae managed by Homebrew
          homebrew = {
            enable = true;
            onActivation = {
              autoUpdate = true;
              upgrade = true;
              cleanup = "zap";
            };
            # Additional formula repositories
            taps = [
              "anthonymaley/musictui"
              "Sikarugir-App/sikarugir"
              "magicmark/tap"
              "iamrohithrnair/tap"
            ];
            # CLI formulae
            brews = [
              "anthonymaley/musictui/musictui"
              "magicmark/tap/spacelist"
              "emeraldian"
            ];
            # macOS applications
            casks = [
              "github-copilot-app"
              "antigravity-cli"
              "Sikarugir-App/sikarugir/sikarugir"
              "the-unarchiver"
              "drawio"
              "brave-browser"
              "firefox"
              "obsidian"
              "ghostty"
              "raycast"
              "github"
              "calibre"
              "discord"
              "raspberry-pi-imager"
              "garmin-express"
              "orcaslicer"
            ];
          };
        };
    in
    {
      darwinConfigurations."Joes-MacBook-Pro" = nix-darwin.lib.darwinSystem {
        system = "aarch64-darwin";
        modules = [ configuration ];
      };
    };
}
