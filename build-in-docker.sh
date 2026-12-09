#!/bin/bash
set -e
export DEBIAN_FRONTEND=noninteractive LC_ALL=C ALLOW_MISSING_DEPENDENCIES=true
apt-get update
apt-get install -y git-core gnupg flex bison build-essential zip curl zlib1g-dev \
  gcc-multilib g++-multilib libc6-dev-i386 lib32ncurses5-dev x11proto-core-dev \
  libx11-dev lib32z1-dev libgl1-mesa-dev libxml2-utils xsltproc unzip python python3 \
  openjdk-8-jdk schedtool bc rsync ca-certificates file wget
curl -s https://storage.googleapis.com/git-repo-downloads/repo -o /usr/local/bin/repo
chmod +x /usr/local/bin/repo
git config --global user.email "ci@example.com"
git config --global user.name "ci"
git config --global color.ui false
mkdir -p /twrp && cd /twrp
repo init --depth=1 -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_omni.git -b twrp-7.1 < /dev/null
repo sync -c -j4 --no-tags --force-sync
mkdir -p device/evercoss/U6
cd /work/src
cp -r AndroidProducts.mk omni_U6.mk BoardConfig.mk recovery.fstab prebuilt /twrp/device/evercoss/U6/
cd /twrp
source build/envsetup.sh
lunch omni_U6-eng
make -j$(nproc) recoveryimage
cp out/target/product/U6/recovery.img /work/out/recovery.img
ls -l /work/out
