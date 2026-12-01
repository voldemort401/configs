#!/bin/bash
CONFIG_DIR=$HOME/.dotfiles
if [[ ! -d $CONFIG_DIR ]]; then
  printf "$CONFIG_DIR doesn't exist are you sure you ran the install.sh script?"
  return 1
fi

RICE_SELECTION=$(ls "$CONFIG_DIR/rices/" | fzf --promt="Select the rice to use: ")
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
  rm "$HOME/.config/${i}"
  ln -s "$CONFIG_DIR/rices/$RICE_SELECTION/configs/${i}" "$HOME/.config/${i}"
done
