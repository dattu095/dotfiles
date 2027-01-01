
#!/usr/bin/env bash

set -euo pipefail

# System update
echo "==> Updating system..."
sudo apt update 
sudo apt upgrade -y 


# Shell profile configuration
echo "==> Configuring shell profile..."

PROFILE_FILE="$HOME/.profile"

if ! grep -qF '# Load personal profile configurations' "$PROFILE_FILE" 2>/dev/null; then
    cat >> "$PROFILE_FILE" <<'EOF'

# Load personal profile configurations
if [ -d "$HOME/.config/profile" ]; then
    for file in "$HOME/.config/profile/"*.sh; do
        [ -f "$file" ] && . "$file"
    done
fi
EOF
fi


# Remove Vim
echo "==> Removing Vim..."

sudo apt purge -y -qq --auto-remove \
    vim vim-runtime vim-tiny vim-common \
    vim-gui-common vim-nox vim-gtk3

rm -rf \
    "$HOME/.vim" \
    "$HOME/.vimrc" \
    "$HOME/.gvimrc" \
    "$HOME/.viminfo" \
    "$HOME/.config/vim"


# Install essential packages
echo "==> Installing essential packages..."

sudo apt install -y \
    stow \
    git \
    curl \
    wget \
    ripgrep \
    fd-find \
    unzip \
    build-essential \
    xclip \
    tree \
    tmux


# Install Oh My Posh
echo "==> Installing Oh My Posh..."

curl -fsSL https://ohmyposh.dev/install.sh | bash -s 


# Install Neovim
echo "==> Installing Neovim..."

NVIM_DEB="/tmp/nvim-linux-x86_64.deb"

wget -q -O "$NVIM_DEB" \
    https://github.com/neovim/neovim-releases/releases/download/stable/nvim-linux-x86_64.deb

sudo apt install -y -qq "$NVIM_DEB"
rm -f "$NVIM_DEB"


# Setup dotfiles
echo "==> Setting up dotfiles..."

DOTFILES_DIR="$HOME/dotfiles"

if [ ! -d "$DOTFILES_DIR/.git" ]; then
    git clone -q https://github.com/dattu095/dotfiles.git "$DOTFILES_DIR"
fi

stow -d "$DOTFILES_DIR" profile nvim tmux


# Install TPM
echo "==> Installing Tmux Plugin Manager..."

TPM_DIR="$HOME/.config/tmux/plugins/tpm"

if [ ! -d "$TPM_DIR/.git" ]; then
    git clone -q https://github.com/tmux-plugins/tpm "$TPM_DIR"
fi


# Done
echo
echo "========================================"
echo "  Development environment setup complete"
echo "========================================"

