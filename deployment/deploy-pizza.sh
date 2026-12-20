#!/usr/bin/env bash
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT="$(cd "$HERE/.." && pwd)"
sudo apt-get update
sudo apt-get install -y nginx
sudo mkdir -p /var/www/pizza-shop
sudo cp -a "$PROJECT/frontend/." /var/www/pizza-shop/
sudo install -m 0644 "$HERE/nginx-pizza.conf" /etc/nginx/sites-available/pizza-shop
sudo ln -sfn /etc/nginx/sites-available/pizza-shop /etc/nginx/sites-enabled/pizza-shop
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t
sudo systemctl enable nginx
sudo systemctl reload nginx
echo "Pizza site: http://EC2_PUBLIC_IP/"
