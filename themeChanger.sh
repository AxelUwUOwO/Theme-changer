#!/usr/bin/env bash

# Flujo
# # 1* Ciclo: Leer los temas en la carpeta themes --> se crean las entradas
# 2* Ciclo: se me pasa que se eligio
#       --> Tengo que mover las configuraciones antiguas a una carpeta de guardado*
#       --> Mover las nuevas al lugar de las antiguas

cd ~/Gits/ThemeChanger/

source config.conf

if [ $# != 0 ]; then
  if [ $Save_last_config = true ]; then
    if [[ -d ./backup ]]; then
      rm -r ./backup
      mkdir backup
    else
      mkdir backup
    fi
    cp -r ~/.config/waybar/* ./backup
  fi
  rm -rf ~/.config/waybar/*
  # notify-send "$@"
  cp -r $@/* ~/.config/waybar
  omarchy-restart-waybar
  exit 0
fi

for files in $Themes_directory/*
do
    echo -e "$files\0display\x1f$(basename "$files")\x1ficon\x1f$files/$(basename "$files").png\n"
done
