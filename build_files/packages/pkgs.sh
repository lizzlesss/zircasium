#!/usr/bin/env bash

set -eoux pipefail

dnf -y remove \
    niri

dnf config-manager enable \
    terra

# some bullshit to get nbfc working past 44
dnf install -y --allowerasing \
    lua5.4-libs \
    openssl3-devel \
    openssl3-libs

#echo "priority=1" | tee -a /usr/share/dnf5/repos.d/terra.repo

# packages
dnf -y install \
    android-tools \
    gamescope \
    intel-lpmd \
    https://github.com/nbfc-linux/nbfc-linux/releases/download/0.5.4/fedora-44-nbfc-linux-0.5.4-1.x86_64.rpm \
    mangohud \
    scx-scheds-nightly \
    scx-tools \
    steam \
    waydroid

# copr
dnf copr enable -y yalter/niri-git
dnf copr enable -y duxlabs/dms-git
dnf copr enable -y duxlabs/dux-repo 

echo "priority=1" | tee -a /etc/yum.repos.d/_copr:copr.fedorainfracloud.org:yalter:niri-git.repo
echo "priority=1" | tee -a /etc/yum.repos.d/_copr:copr.fedorainfracloud.org:duxlabs:dms-git.repo
echo "priority=1" | tee -a /etc/yum.repos.d/_copr:copr.fedorainfracloud.org:duxlabs:dux-repo.repo

dnf install -y \
    --enablerepo="copr:copr.fedorainfracloud.org:yalter:niri-git" \
    --allowerasing \
    --setopt install_weak_deps=false \
    niri \
    swaybg

dnf upgrade -y \
    --enablerepo="copr:copr.fedorainfracloud.org:duxlabs:dms-git" \
    --allowerasing \
    dms

dnf install -y \
    --enablerepo="copr:copr.fedorainfracloud.org:duxlabs:dux-repo" \
    --allowerasing \
    dux-greeter-git
