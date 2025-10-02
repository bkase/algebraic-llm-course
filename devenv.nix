{ pkgs, lib, config, inputs, ... }:

{
  # Enable Rust to get juliaup
  languages.rust = {
    enable = true;
    channel = "stable";
    version = "latest";
    components = [ "rustc" "cargo" "clippy" "rustfmt" "rust-analyzer" ];
  };

  # Add git for package management
  packages = with pkgs; [ jq git fd ripgrep uv ];

  # Environment variables for Julia
  env = {
    JULIA_PROJECT = "@.";
    JULIAUP_DEPOT_PATH = "${config.env.DEVENV_STATE}/juliaup";
  };

  # Setup script to install juliaup and Julia
  enterShell = ''
    # Install juliaup if not already installed
    if ! command -v juliaup &> /dev/null; then
      echo "Installing juliaup..."
      cargo install juliaup
    fi

    # Ensure stable Julia is installed
    if ! juliaup status | grep -q "stable"; then
      echo "Installing Julia stable..."
      juliaup add release
      juliaup default release
    fi

    echo "Julia environment ready!"
    echo ""
    echo "Julia version: $(julia --version)"
    echo ""
    echo "To install Pluto (first time): julia --project=. -e 'using Pkg; Pkg.add(\"Pluto\")'"
    echo "To start Pluto: julia --project=. -e 'using Pluto; Pluto.run()'"
    echo ""
  '';

  git-hooks.enable = false;
}
