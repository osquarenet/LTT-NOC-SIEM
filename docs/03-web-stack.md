# 3. Composer, PHP-FPM and NGINX

## Composer
```bash
sudo apt install -y composer php8.5-bcmath
sudo su - librenms
./scripts/composer_wrapper.php install --no-dev
exit
sudo -u librenms /opt/librenms/lnms --version
```

## PHP-FPM pool
Run from the root of this repository:
```bash
sudo cp config/librenms.pool.conf /etc/php/8.5/fpm/pool.d/librenms.conf
sudo systemctl restart php8.5-fpm
ls -l /run/php-fpm-librenms.sock
```

## NGINX
Set `<SERVER_IP>` in the config first.
```bash
sudo cp config/librenms.nginx.conf /etc/nginx/sites-available/librenms
sudo ln -s /etc/nginx/sites-available/librenms /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t && sudo systemctl reload nginx
sudo systemctl status nginx --no-pager
```
