# Step 1 on a new Windows machine: git + GitHub CLI, then clone this repo.
winget install --id Git.Git -e
winget install --id GitHub.cli -e

# Reload PATH so git and gh are usable in this session
$env:Path = [Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [Environment]::GetEnvironmentVariable("Path", "User")

gh auth login

Write-Output "`nThen run:"
Write-Output "  git clone https://github.com/traviscaro/dotfiles.git `$HOME\.dotfiles"
Write-Output "  ~\.dotfiles\windows\install-apps.ps1"
Write-Output "  ~\.dotfiles\windows\copy-config.ps1"
