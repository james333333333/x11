#!/bin/sh

emerge -qv libXft libXinerama
emerge -qv xclip maim pulseaudio-daemon setxkbmap

mkdir -p /etc/X11/xorg.conf.d
mv 40-libinput.conf /etc/X11/xorg.conf.d/

mkdir /usr/local/src
mv *patch /usr/local/src
cd /usr/local/src

git clone --depth=1 https://git.suckless.org/dwm
mv dwmpatch dwm/
cd dwm
patch -i dwmpatch
make install
cd ..

git clone --depth=1 https://git.suckless.org/st
mv stpatch st/
cd st
patch -i stpatch
make install
cd ..

git clone --depth=1 https://git.suckless.org/slstatus
mv slstatuspatch slstatus/
cd slstatus
patch -i slstatuspatch
make install
cd ..

git clone --depth=1 https://git.suckless.org/dmenu
cd dmenu
make install
cd ..
