#!/bin/bash
# site version: ${site_version}
set -euxo pipefail

dnf install -y nginx git

# Health check endpoint used by the load balancer
cat > /etc/nginx/default.d/health.conf <<'CONF'
location = /health {
    access_log off;
    default_type text/plain;
    return 200 "ok\n";
}
CONF

# Website files
if [ -n "${site_repo_url}" ]; then
  git clone --depth 1 "${site_repo_url}" /tmp/site
  rm -rf /tmp/site/.git
  rm -rf /usr/share/nginx/html/*
  cp -r /tmp/site/. /usr/share/nginx/html/
else
  echo "<h1>${project} is running</h1>" > /usr/share/nginx/html/index.html
fi

nginx -t
systemctl enable --now nginx
