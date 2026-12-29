# Diablo-Hellfire_ARM64 Abhängikeiten:
# Diablo-Hellfire_ARM64 dependencies:


Deutsch:

- Für Orange Pi 5 Plus: Armbian  26.11.10 / Plaid Pi Plus 9.0 vendor<br/>
   + DevolutionX benötigt 'libsdl2-image-2.0-0'
   ```
   sudo apt install libsdl2-image-2.0-0 -y
   ```
   + Lutris 0.5.22 Symlink auf 7z setzen, da diese veraltet ist
   ```
    ln -s /usr/bin/7z /home/zaratras/.local/share/lutris/runtime/p7zip/7z
   ```
   + **[Diablo-Hellfire_ARM64.yaml](https://github.com/Zaratras-85/Lutris-Installer-Script/blob/main/Diablo-Hellfire_ARM64_Ready2Play_Lutris-Installer-Script_Multi5.yaml)** in Lutris ausführen
