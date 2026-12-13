#!/bin/sh

set -eu

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --noconfirm \
	breeze                  \
	breeze-icons            \
	kcolorscheme            \
	kconfig                 \
	kcoreaddons             \
	kdeclarative            \
	ki18n                   \
	kiconthemes             \
	kio                     \
	kirigami                \
	kirigami-addons         \
	knotifications          \
	krecorder               \
	kstatusnotifieritem     \
	ksvg                    \
	kvantum                 \
	kwindowsystem           \
	lxqt-qtplugin           \
	qqc2-desktop-style      \
	qt6ct                   \
	qt6-declarative         \
	qt6-multimedia          \
	qt6-multimedia-ffmpeg   \
	qt6-svg

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
# ffmpeg-mini keeps every codec and encoder KRecorder needs for recording,
# but drops the SVT-AV1/VapourSynth/VDPAU/sndio support and builds with -Os.
get-debloated-pkgs --add-common --prefer-nano kiconthemes-mini ffmpeg-mini
