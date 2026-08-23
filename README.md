# Ultimate Arch + mangoWC Rice/Setup

Black and Gold themed Arch mangowc rice.

-WM: MangoWC (mangowc name on AUR)
-Bar: idk its noctalia
-Launcher: noctalia mate
-Lock: also noctalia
-Login: Take a wild guest
-Terminal: Kitty
-Browser: Zen browser (Super + B)

## Really really important nvidia bs drivers
- GPU: NVIDIA GT 1030 (Pascal) — as of driver 590, Nvidia dropped Pascal support.
  Which basically means you gotta use `nvidia-580xx-dkms` and `nvidia-580xx-utils` from the AUR instead of the
  official `nvidia-dkms` package.

- Requires `linux-headers` installed BEFORE building dkms modules, or the build
  silently fails with no error.

## Install order
1. Base Arch install + nvidia-580xx-dkms setup
2. mkinitcpio -P + reboot, confirm `lsmod | grep nvidia` shows modules
3. Install mangowc, waybar, wofi, swaylock, sddm
4. Copy configs from this repo to their respective ~/.config/ locations
5. SDDM theme: copy sddm-default.conf to
   /usr/share/sddm/themes/silent/configs/default.conf
Honorable Mention: Noctalia, whole lot of noctalia.


									 God i hate nvidia. 
