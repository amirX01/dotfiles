#!/bin/bash

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}>>> Starting Dotfiles Installation...${NC}"

# گرفتن مسیر دقیق ریپازیتوری کلون شده
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$HOME/.config"

mkdir -p "$CONFIG_DIR"

setup_config() {
  local app=$1
  echo -e "${YELLOW}Setting up $app...${NC}"

  # بک‌آپ گرفتن از کانفیگ قبلی سرور (اگر وجود داشت)
  if [ -d "$CONFIG_DIR/$app" ] && [ ! -L "$CONFIG_DIR/$app" ]; then
    echo "Backing up existing $app config..."
    mv "$CONFIG_DIR/$app" "$CONFIG_DIR/${app}.bak_$(date +%s)"
  elif [ -L "$CONFIG_DIR/$app" ]; then
    rm "$CONFIG_DIR/$app"
  fi

  # ساخت سیم‌لینک
  ln -s "$DOTFILES_DIR/$app" "$CONFIG_DIR/$app"
  echo -e "${GREEN}✔ $app linked!${NC}"
}

setup_config "nvim"
setup_config "zellij"

echo -e "${GREEN}>>> All done! Happy Coding :)${NC}"
