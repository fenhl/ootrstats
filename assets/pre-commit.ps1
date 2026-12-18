#!/usr/bin/env pwsh

cargo check --workspace
if (-not $?)
{
    throw 'Native Failure'
}

wsl nix build --no-link '.#default' '.#worker-daemon'
if (-not $?)
{
    throw 'Native Failure'
}
