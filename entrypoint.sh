#!/bin/sh
set -eu
: "${UUID:?UUID env is required}"
WSPATH="${WSPATH:-/ws}"
PORT="${PORT:-3000}"
XRAY_BIN="${XRAY_BIN:-/usr/local/bin/xray}"
cat <<EOF | "$XRAY_BIN" run -c stdin:
{
  "log": { "loglevel": "warning" },
  "inbounds": [
    {
      "port": ${PORT},
      "listen": "0.0.0.0",
      "protocol": "vless",
      "settings": {
        "clients": [{ "id": "${UUID}" }],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": { "path": "${WSPATH}" }
      }
    }
  ],
  "outbounds": [{ "protocol": "freedom", "tag": "direct" }]
}
EOF
