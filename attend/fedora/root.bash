#!/usr/bin/env bash
set -euo pipefail

echo "[attend] install: root: begin"

echo "[attend] copy filesystem"
tar -C /mnt/attend/fs/fedora --owner=0 --group=0 --mode=u=rwX,go=rX -cf - . \
| tar -C / --no-overwrite-dir -xf -

echo "[attend] copy opt packages"
tar -C /mnt/attend/opt --owner=0 --group=0 --mode=u=rwX,go=rX -cf - . \
| tar -C /opt --no-overwrite-dir -xf -

echo "[attend] install coprs"
mapfile -t coprs < /mnt/attend/fedora/list/copr.list

for copr in "${coprs[@]}"; do
    dnf -y copr enable "$copr"
done

echo "[attend] install packages"
mapfile -t packages < /mnt/attend/fedora/list/package.list
dnf -y install "${packages[@]}"

echo "[attend] update"
dnf -y upgrade

echo "[attend] restore package capabilities"
rpm --restore shadow-utils

echo "[attend] clean"
dnf clean all

echo "[attend] version-lock specific packages"
dnf versionlock add nushell

echo "[attend] disable optional services"
systemctl disable --now nginx.service

echo "[attend] permission for logins"
chmod 640 /etc/shadow

echo "[attend] create user: box ; general usage (no sudo)"
useradd -M -d /home/box -s /usr/bin/nu box
echo 'box:box' | chpasswd

echo "[attend] create user: super ; administrative usage (sudo via wheel)"
useradd -M -d /home/super -s /usr/bin/fish super
echo 'super:super' | chpasswd

echo "[attend] create group: sshusr ; ssh logins restricted to this group"
groupadd sshusr

echo "[attend] final cleanup and re-permission"
cd /root
rm -rf /tmp/* /tmp/.*
echo "[attend] install: root: done"
exit 0
