#!/bin/bash
systemctl daemon-reload
systemctl enable gestion-web
systemctl restart gestion-web
systemctl restart nginx
