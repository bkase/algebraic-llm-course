#!/usr/bin/env bash

# Start Pluto.jl notebook server
# This script ensures Pluto is installed and then launches it

echo "Starting Pluto.jl environment..."
echo ""

# Check if Project.toml exists
if [ ! -f Project.toml ]; then
    echo "Installing Pluto.jl for the first time..."
    devenv shell -- julia --project=. -e 'using Pkg; Pkg.add("Pluto"); using Pluto; Pluto.run()'
else
    echo "Launching Pluto.jl..."
    devenv shell -- julia --project=. -e 'using Pluto; Pluto.run()'
fi
