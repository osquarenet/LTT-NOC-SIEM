# 1. Prerequisites and PHP 8.5

```bash
sudo apt update
sudo apt install -y ca-certificates curl lsb-release git wget unzip
git --version; curl --version; lsb_release -cs; df -h /; free -h

sudo apt install -y acl curl fping git graphviz imagemagick mariadb-client \
  mariadb-server mtr-tiny nginx nmap php-cli php-curl php-fpm php-gd \
  php-mbstring php-mysql php-snmp php-xml php-zip rrdtool snmp snmpd unzip whois

php -v; mariadb --version; nginx -v; rrdtool --version
systemctl status mariadb nginx php8.3-fpm --no-pager
```

## Upgrade to PHP 8.5

```bash
sudo apt install -y software-properties-common
sudo add-apt-repository -y ppa:ondrej/php
sudo apt update
sudo apt install -y php8.5-cli php8.5-curl php8.5-fpm php8.5-gd php8.5-gmp \
  php8.5-mbstring php8.5-mysql php8.5-snmp php8.5-xml php8.5-zip
sudo update-alternatives --config php   # select /usr/bin/php8.5
sudo systemctl enable --now php8.5-fpm
php -v
systemctl status php8.5-fpm --no-pager
```
