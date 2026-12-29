# Diablo-Hellfire_ARM64 Abhängikeiten:
# Diablo-Hellfire_ARM64 dependencies:


Deutsch:

- Für Orange Pi 5 Plus: Armbian  26.11.10 / Plaid Pi Plus 9.0 vendor
 + DevolutionX benötigt 'libsdl2-image-2.0-0'
 ```
 sudo apt install libsdl2-image-2.0-0 -y
 ```
 + Lutris 0.5.22 Symlink auf 7z setzen, da diese veraltet ist
 ```
  ln -s /usr/bin/7z /home/zaratras/.local/share/lutris/runtime/p7zip/7z
 ```
 + **[Diablo-Hellfire_ARM64.yaml]([https://raw.githubusercontent.com/Zaratras-85/Lutris-Installer-Script/refs/heads/main/Diablo-Hellfire_ARM64_Ready2Play_Lutris-Installer-Script_Multi5.yaml](https://github.com/Zaratras-85/Lutris-Installer-Script/raw/refs/heads/main))** in Lutris ausführen
