#!/usr/bin/env bash
set -euo pipefail

echo "[attend] install: homes: begin"

echo "[attend] setup home: root"
cp -a /opt/sysbox/skel/uenv/core/. /root
cp -a /opt/sysbox/skel/uenv/desk/. /root
chmod -R go-rwx /root
chown -R root:root /root

echo "[attend] setup home: box"
install -d -o box -g box /home/box
cp -a /opt/sysbox/skel/uenv/core/. /home/box
cp -a /opt/sysbox/skel/uenv/desk/. /home/box
chmod -R go-rwx /home/box
chown -R box:box /home/box

echo "[attend] setup home: super"
install -d -o super -g super /home/super
cp -a /opt/sysbox/skel/uenv/core/. /home/super
cp -a /opt/sysbox/skel/uenv/desk/. /home/super
chmod -R go-rwx /home/super
chown -R super:super /home/super

echo "[attend] cleanup and re-permission"
cd /root
rm -rf /tmp/* /tmp/.*
echo "[attend] install: homes: done"
exit 0
