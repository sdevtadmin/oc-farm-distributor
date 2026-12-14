#!/bin/sh
# oc farm bootstrap — ставит sshx, печатает линк и статистику машины
# использование: curl -sL https://raw.githubusercontent.com/sdevtadmin/oc-farm-distributor/main/bootstrap.sh | sh

pgrep -x sshx >/dev/null && echo SSHX_ALIVE || {
  curl -sSf https://sshx.io/get | sh
  nohup sshx > /tmp/s.log 2>&1 &
  sleep 4
}
if [ -f /tmp/s.log ]; then
  grep -o 'https://sshx.io/s#[^ ]*' /tmp/s.log | head -1 > /tmp/sshx_link
  cat /tmp/s.log
fi
echo "CPU: $(nproc) vCPU | MEM: $(free -g | awk '/Mem/{print $2}')GB | DISK: $(df -h / | awk 'NR==2{print $4}') free"
uptime
