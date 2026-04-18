#!/bin/bash

# Clone and install DM Mono font
if ! ls ~/Library/Fonts/ | grep -q "DMMono"; then
echo "Cloning DM Mono..."
git clone https://github.com/googlefonts/dm-mono
echo "Installing DM Mono fonts..."
cp dm-mono/exports/*.ttf ~/Library/Fonts/
rm -rf dm-mono
else
echo "DM Mono fonts already installed, skipping."
fi

# Clone and install DM Fonts (Sans and Serif)
if ! ls ~/Library/Fonts/ | grep -q "DMSans\|DMSerif"; then
echo "Cloning DM Fonts..."
git clone https://github.com/googlefonts/dm-fonts
echo "Installing DM Sans fonts..."
cp dm-fonts/Sans/Exports/*.ttf ~/Library/Fonts/
echo "Installing DM Serif fonts..."
cp dm-fonts/Serif/Exports/*.ttf ~/Library/Fonts/
rm -rf dm-fonts
echo "Font installation complete."
else
echo "DM Sans or Serif fonts already installed, skipping."
fi
``
# Install Fira Mono Nerd Font
if ! ls ~/Library/Fonts/ | grep -q "FiraMono"; then
brew install --cask font-fira-mono-nerd-font
echo "Fira Mono Nerd Font installation complete."
else
echo "Fira Mono Nerd Font already installed, skipping."
fi

# Install Oh My Zsh
if [ ! -d ~/.oh-my-zsh ]; then
echo "Installing Oh My Zsh..."
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
echo "Oh My Zsh installation complete."
else
echo "Oh My Zsh already installed, skipping."
fi

# Install zsh-syntax-highlighting
if ! brew list | grep -q zsh-syntax-highlighting; then
echo "Installing zsh-syntax-highlighting..."
brew install zsh-syntax-highlighting
echo "zsh-syntax-highlighting installation complete."
else
echo "zsh-syntax-highlighting already installed, skipping."
fi

# Install zsh-autosuggestions
if ! brew list | grep -q zsh-autosuggestions; then
echo "Installing zsh-autosuggestions..."
brew install zsh-autosuggestions
echo "zsh-autosuggestions installation complete."
else
echo "zsh-autosuggestions already installed, skipping."
fi

# Install Starship
if ! command -v starship > /dev/null 2>&1; then
echo "Installing Starship..."
curl -sS https://starship.rs/install.sh | sh
echo "Starship installation complete."
else
echo "Starship already installed, skipping."
fi

# Configure Starship in ~/.zshrc
if ! grep -q 'eval "$(starship init zsh)"' ~/.zshrc; then
echo 'eval "$(starship init zsh)"' >> ~/.zshrc
echo "Starship configured in ~/.zshrc."
mkdir -p ~/.config && touch ~/.config/starship.toml
fi



