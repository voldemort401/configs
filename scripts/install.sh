#!/bin/bash 
CONFIG_DIR=$HOME/.dotfiles
CURRENT_SHELL=$(which $SHELL)
CURRENT_WRKING_DIR=$(pwd)
sudo pacman -S gum fzf
if [[ -d $CONFIG_DIR ]]; then
  echo "ERROR ${CONFIG_DIR} already exists please remove it"
  return 1
fi

mkdir "$CONFIG_DIR"
mkdir "$CONFIG_DIR/scripts"
mkdir "$CONFIG_DIR/backups"
mkdir "$CONFIG_DIR/rices"
mkdir "$CONFIG_DIR/shell"
mkdir "$CONFIG_DIR/firefox/"

mv "$CURRENT_WRKING_DIR/rices/*" "$CONFIG_DIR/rices/"
mv "$CURRENT_WRKING_DIR/shell/*" "$CONFIG_DIR/shell/"
mv "$CURRENT_WRKING_DIR/scripts/*" "$CONFIG_DIR/scripts/"
mv "$CURRENT_WRKING_DIR/firefox/*" "$CONFIG_DIR/firefox/"

gum log "Do you want to backup your current configs? IT IS HIGHLY RECOMMENDED TO BACKUP EVEN IF YOU DONT THINK YOU NEED IT" 
CHOICE=$(gum choose "Yes" "No")

if [[ $CHOICE == "Yes" ]]; then
  gum log "Backup will be done to $CONFIG_DIR/backups/"
fi


RICE_SELECTION=$(ls "$CONFIG_DIR/rices/" | fzf --prompt="Select the rice to install: ")
cat "$CONFIG_DIR/rices/$RICE_SELECTION/packages.txt" | yay -Syu -

if [[ $CURRENT_SHELL != "/usr/bin/fish" ]]; then
  gum log "Current shell is not fish do you want to change your current shell to fish??"
  CHANGE_SHELL_CHOICE=$(gum choice "Yes" "No")
  if [[ $CHANGE_SHELL_CHOICE == "Yes" ]]; then 
    chsh -s /usr/bin/fish
  fi
fi

mapfile -t CONFIGS < <( ls "$CONFIG_DIR/rices/$RICE_SELECTION/configs/")
for i in "${CONFIGS[@]}"; do
  if [[ $CHOICE == Yes ]]; then 
    cp -r "$HOME/.config/${i}" "$CONFIG_DIR/backups/"
  fi 
  rm -rf "$HOME/.config/${i}"
  ln -s "$CONFIG_DIR/rices/$RICE_SELECTION/configs/${i}" "$HOME/.config/${i}"
done

gum log "Rice has been Installed..."
gum log "Do you want to install firefox css theme?"
FIREFOX_INSTALL_CSS=$(gum choose "Yes" "No")

if [[ $FIREFOX_INSTALL_CSS == "Yes" ]]; then 
  gum log "Please enter the path to your firefox profile dir you can find instructions on how to find this in the README"
  FIREFOX_PROFILE_PATH=$(gum input)
  if [[ ! -d $FIREFOX_PROFILE_PATH ]]; then 
    echo "Profile path does not exist"
    return 2
  fi
  mv "$CONFIG_DIR/firefox/parfait/user.js" "$FIREFOX_PROFILE_PATH"
  mv "$CONFIG_DIR/firefox/parfait/*" "$FIREFOX_PROFILE_PATH/chrome/"
  gum log "Firefox theme installed"
  gum log "Dotfiles installed successfully"
  return 0
fi

gum log "Dotfiles installed successfully"
return 0
