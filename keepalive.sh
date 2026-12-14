#!/bin/sh
# oc farm keep-alive — busy-цикл и переустановка sshx
# использование: curl -sL https://raw.githubusercontent.com/sdevtadmin/oc-farm-distributor/main/keepalive.sh | sh

# 1. sshx жив?
pgrep -x sshx >/dev/null || {
  curl -sSf https://sshx.io/get | sh
  nohup sshx >> /tmp/s.log 2>&1 &
  sleep 4
}

# 2. busy-цикл в фоне на 4 минуты — держит машину активной
nohup sh -c 'timeout 240 sha256sum /dev/zero' >/dev/null 2>&1 &

echo "keepalive ok $(date -u +%FT%TZ)"
