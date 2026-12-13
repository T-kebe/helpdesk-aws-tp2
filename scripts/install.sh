#!/bin/bash
cd /opt/gestion-web
chown -R ec2-user:ec2-user /opt/gestion-web
chmod -R 755 /opt/gestion-web
chmod 600 /opt/gestion-web/.env 2>/dev/null || true
if [ ! -d "/opt/gestion-web/venv" ]; then
  sudo -u ec2-user python3 -m venv /opt/gestion-web/venv
fi
sudo -u ec2-user /opt/gestion-web/venv/bin/pip install -r /opt/gestion-web/requirements.txt
