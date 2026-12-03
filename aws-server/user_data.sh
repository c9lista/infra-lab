#!/bin/bash
# Runs once, as root, the first time the server boots.
# Log file on the server: /var/log/cloud-init-output.log
set -euxo pipefail

apt-get update
apt-get install -y caddy

# Caddy's default setup serves files from /usr/share/caddy on port 80.
cat > /usr/share/caddy/index.html <<'HTML'
<!doctype html>
<html>
  <head><meta charset="utf-8"><title>infra-lab</title></head>
  <body>
    <h1>infra-lab: built with Terraform on AWS</h1>
    <p>This server, its firewall and its budget alarm were all created from code.</p>
  </body>
</html>
HTML

systemctl enable --now caddy
