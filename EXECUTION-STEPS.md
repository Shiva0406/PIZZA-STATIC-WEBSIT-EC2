# Pizza Shop — EC2 deployment guide (Ubuntu 24.04)

## 1. EC2 setup
Launch Ubuntu Server 24.04 LTS. In the security group allow TCP 22 from your own public IP (`/32`) and TCP 80 from your intended visitors. Attach a public IPv4 address and ensure the subnet route table has an Internet Gateway route.

## 2. SSH from Windows Git Bash
```bash
chmod 400 your-key.pem
ssh -i your-key.pem ubuntu@EC2_PUBLIC_IP
```

## 3. Copy the folder
Run from Windows Git Bash in the directory containing the project:
```bash
scp -i your-key.pem -r 01-PIZZA-STATIC-WEBSITE ubuntu@EC2_PUBLIC_IP:/home/ubuntu/
```
Back in the EC2 SSH terminal:
```bash
cd ~/01-PIZZA-STATIC-WEBSITE
chmod +x deployment/*.sh
```

## 4. Install Nginx and deploy
```bash
bash deployment/install-nginx.sh
bash deployment/deploy-pizza.sh
```
The deploy script copies the website into `/var/www/pizza-shop`, enables the Nginx virtual host, validates the config, and reloads Nginx.

## 5. Test
On EC2:
```bash
sudo systemctl status nginx --no-pager
sudo nginx -t
curl -I http://localhost
```
In your laptop browser open `http://EC2_PUBLIC_IP/`.

## 6. Useful commands
```bash
sudo systemctl status nginx
sudo systemctl restart nginx
sudo systemctl reload nginx
sudo nginx -t
sudo tail -f /var/log/nginx/access.log
sudo tail -f /var/log/nginx/error.log
```
Update frontend files then rerun `bash deployment/deploy-pizza.sh`.

## 7. Troubleshooting
- **Timeout:** confirm EC2 is running, public IP is correct, subnet has an Internet Gateway route, and security group allows inbound TCP 80.
- **Nginx welcome page:** check `sudo ls -l /etc/nginx/sites-enabled/`; the `default` site should be absent and `pizza-shop` should be enabled. Inspect `sudo nginx -T`.
- **403:** confirm `/var/www/pizza-shop/index.html` exists and files are readable (`sudo ls -la /var/www/pizza-shop`).
- **404:** confirm Nginx `root` points to `/var/www/pizza-shop`.
- **Nginx won't reload:** run `sudo nginx -t`, then `sudo journalctl -u nginx -n 80 --no-pager`.
- **CSS/JS missing:** confirm deployed paths `/var/www/pizza-shop/css/style.css` and `/var/www/pizza-shop/js/app.js`.

## 8. What is happening?
A static website has no server-side application logic or database. Nginx reads the requested files from `/var/www/pizza-shop` and returns them to the browser. Port 80 is the public entry point; Nginx runs as a Linux service managed by systemd.
