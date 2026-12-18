@echo off
rd /s /q "%userprofile%\AppData\Local\nvim"
mklink /d "%userprofile%\AppData\Local\nvim" "%userprofile%\.dotfiles\nvim"

rd /s /q "%userprofile%\.config\wezterm"
mklink /d "%userprofile%\.config\wezterm" "%userprofile%\.dotfiles\wezterm"

del /q "%userprofile%\.vimrc"
mklink "%userprofile%\.vimrc" "%userprofile%\.dotfiles\.vimrc"

rd /s /q "%userprofile%\AppData\Roaming\neovide"
mklink /d "%userprofile%\AppData\Roaming\neovide" "%userprofile%\.dotfiles\neovide"

rd /s /q "%userprofile%\AppData\Roaming\alacritty"
mklink /d "%userprofile%\AppData\Roaming\alacritty" "%userprofile%\.dotfiles\alacritty"

rd /s /q "%appdata%\.emacs.d"
mklink /d "%appdata%\.emacs.d" "%userprofile%\.dotfiles\emacs"

rd /s /q "%userprofile%\.emacs.d"
mklink /d "%userprofile%\.emacs.d" "%userprofile%\.dotfiles\emacs"

mkdir "%userprofile%\.claude"
mklink /d "%userprofile%\.claude\rules" "%userprofile%\.dotfiles\claude\rules"
mklink "%userprofile%\.claude\keybindings.json" "%userprofile%\.dotfiles\claude\keybindings.json"
mklink "%userprofile%\.claude\settings.json" "%userprofile%\.dotfiles\claude\settings.json"

mkdir "%userprofile%\.pi\agent"
mklink "%userprofile%\.pi\agent\keybindings.json" "%userprofile%\.dotfiles\pi\keybindings.json"
mklink "%userprofile%\.pi\agent\settings.json" "%userprofile%\.dotfiles\pi\settings.json"
mklink /d "%userprofile%\.pi\agent\extensions" "%userprofile%\.dotfiles\pi\extensions"
mklink /d "%userprofile%\.pi\agent\themes" "%userprofile%\.dotfiles\pi\themes"

mkdir "%userprofile%\.agents"
mkdir "%userprofile%\.claude\skills"
mklink "%userprofile%\.claude\CLAUDE.md" "%userprofile%\.dotfiles\agents\AGENTS.md"
mklink "%userprofile%\.pi\agent\AGENTS.md" "%userprofile%\.dotfiles\agents\AGENTS.md"
mklink /d "%userprofile%\.agents\skills" "%userprofile%\.dotfiles\agents\skills"
for /d %%s in ("%userprofile%\.dotfiles\agents\skills\*") do mklink /d "%userprofile%\.claude\skills\%%~nxs" "%%s"

del /q "%userprofile%\.wslconfig"
mklink "%userprofile%\.wslconfig" "%userprofile%\.dotfiles\windows\.wslconfig"

