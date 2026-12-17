# Copy shared config into place (Windows symlinks need admin/dev mode, so copy instead).
# Re-run after pulling changes to the dotfiles repo.
$dotfiles = Join-Path $HOME ".dotfiles"
$gitDir = Join-Path $HOME ".config\git"

New-Item -ItemType Directory -Force -Path $gitDir | Out-Null
Copy-Item (Join-Path $dotfiles "common\git\.config\git\config") (Join-Path $gitDir "config") -Force
Write-Output "Copied git config to $gitDir\config"

# The shared config uses the GitHub CLI for auth. Run once: gh auth login
