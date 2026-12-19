#!/bin/sh
set -e
if [ -d /run/systemd/system ]; then
  systemctl daemon-reload
  systemctl enable cpu-power-limit.service
  systemctl restart cpu-power-limit.service || true
fi
