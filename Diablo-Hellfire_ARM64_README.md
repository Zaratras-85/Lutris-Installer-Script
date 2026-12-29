# Diablo-Hellfire_ARM64 Abhängikeiten:
# Diablo-Hellfire_ARM64 dependencies:


Deutsch:

- Für Orange Pi 5/5B/5 Plus (RK3588 + Mali-G610):

   + **[Armbian KDE resolute vendor+mainline](https://armbian.com/boards/orangepi5-plus)** (OS Verbugt)
   + **[Plaid Pi Plus KDE resolute vendor](https://defcom5-rockchip.github.io/pi-desktop/download.html)** (Empfohlen)

     * DevolutionX Open Source Engine erfordert 'libsdl2-image-2.0-0'.
       ```
       sudo apt update && sudo apt install libsdl2-image-2.0-0 -y#!/usr/bin/env bash
       ```
     * Starte entweder den bash-installer
       ```
       curl -fsSL https://raw.githubusercontent.com/Zaratras-85/Lutris-Installer-Script/main/Diablo-Hellfire_ARM64/Diablo-Hellfire_ARM64_install.sh | bash -s -- "$HOME/Games/Diablo-Hellfire"
       ```
     * bash-uninstaller
       ```
       curl -fsSL https://raw.githubusercontent.com/Zaratras-85/Lutris-Installer-Script/main/Diablo-Hellfire_ARM64/Diablo-Hellfire_ARM64_uninstall.sh | bash -s -- "$HOME/Games/Diablo-Hellfire"
       ```
     * oder 'Diablo-Hellfire' mit Lutris 0.5.22 intallieren.
       ```
       sudo apt install lutris -y && ln -s /usr/bin/7z /home/DeinName/.local/share/lutris/runtime/p7zip/7z
       ```
     * Downloade **[Diablo-Hellfire_ARM64.yaml](https://github.com/Zaratras-85/Lutris-Installer-Script/blob/main/Diablo-Hellfire_ARM64/Diablo-Hellfire_ARM64_Ready2Play_Lutris-Installer-Script_Multi5.yaml)** & in Lutris ausführen.
     * Genieße 'Diablo-Hellfire_ARM64'.


English:

- For Orange Pi 5/5B/5 Plus (RK3588 + Mali-G610):

   + **[Armbian KDE resolute vendor+mainline](https://armbian.com/boards/orangepi5-plus)** (OS Buggy)
   + **[Plaid Pi Plus KDE resolute vendor](https://defcom5-rockchip.github.io/pi-desktop/download.html)** (Recommended)

     * DevolutionX open source engine requires 'libsdl2-image-2.0-0'.
       ```
       sudo apt update && sudo apt install libsdl2-image-2.0-0 -y
       ```
     * Either start the bash-installer
       ```
       curl -fsSL https://raw.githubusercontent.com/Zaratras-85/Lutris-Installer-Script/main/Diablo-Hellfire_ARM64/Diablo-Hellfire_ARM64_Ready2Play.sh | bash -s -- "$HOME/Games/Diablo-Hellfire"
       ```
     * bash-uninstaller
       ```
       curl -fsSL https://raw.githubusercontent.com/Zaratras-85/Lutris-Installer-Script/main/Diablo-Hellfire_ARM64/Diablo-Hellfire_ARM64_uninstall.sh | bash -s -- "$HOME/Games/Diablo-Hellfire"
       ``` 
     * or install 'Diablo-Hellfire' with Lutris 0.5.22.
       ```
       sudo apt install lutris -y && ln -s /usr/bin/7z /home/YourName/.local/share/lutris/runtime/p7zip/7z
       ```
     * Download & run **[Diablo-Hellfire_ARM64.yaml](https://github.com/Zaratras-85/Lutris-Installer-Script/blob/main/Diablo-Hellfire_ARM64/Diablo-Hellfire_ARM64_Ready2Play_Lutris-Installer-Script_Multi5.yaml)** in Lutris.
     * Enjoy 'Diablo-Hellfire_ARM64'.
