#!/bin/sh

set -eu

ARCH=$(uname -m)
VERSION=$(pacman -Q krecorder | awk '{print $2; exit}')
export ARCH VERSION
export OUTPATH=./dist
export ADD_HOOKS="self-updater.hook"
export UPINFO="gh-releases-zsync|${GITHUB_REPOSITORY%/*}|${GITHUB_REPOSITORY#*/}|latest|*$ARCH.AppImage.zsync"
export ICON=/usr/share/icons/hicolor/scalable/apps/org.kde.krecorder.svg
export DESKTOP=/usr/share/applications/org.kde.krecorder.desktop
export DEPLOY_KF=1

# Deploy dependencies
quick-sharun /usr/bin/krecorder

# quick-sharun deploys every QML plugin shipped by the installed Qt packages,
# including modules KRecorder never imports. Drop the test, 3D audio and Qt 5
# compatibility modules (Koko trims the same set).
rm -rf ./AppDir/lib/qt6/qml/QtTest \
	./AppDir/lib/qt6/qml/QtQuick3D \
	./AppDir/lib/qt6/qml/Qt5Compat
rm -f ./AppDir/lib/libQt6Test.so* \
	./AppDir/lib/libQt6QuickTest.so* \
	./AppDir/lib/libQt6Quick3D*.so* \
	./AppDir/lib/libQt6SpatialAudio*.so* \
	./AppDir/lib/libQt6ShaderTools.so*

# KRecorder only deals with local recordings and the trash. Drop the network,
# remote and help KIO workers, which nothing in the app uses.
for worker in kio_ftp.so kio_ghelp.so kio_help.so kio_http.so kio_remote.so; do
	rm -f "./AppDir/lib/qt6/plugins/kf6/kio/$worker"
done

# Turn AppDir into AppImage
quick-sharun --make-appimage

# Test the app for 12 seconds, if the test fails due to the app
# having issues running in the CI use --simple-test instead
quick-sharun --test ./dist/*.AppImage
