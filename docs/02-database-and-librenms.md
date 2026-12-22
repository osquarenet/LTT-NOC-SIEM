# 2. MariaDB and LibreNMS

## Timezone and MariaDB settings
```bash
sudo timedatectl set-timezone Africa/Lagos
sudo nano /etc/mysql/mariadb.conf.d/50-server.cnf
```
Under `[mariadbd]` add:
```ini
innodb_file_per_table=1
lower_case_table_names=0
```
```bash
sudo systemctl restart mariadb
sudo mariadb
```

## Database
```sql
CREATE DATABASE librenms CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'librenms'@'localhost' IDENTIFIED BY '<DB_PASSWORD>';
GRANT ALL PRIVILEGES ON librenms.* TO 'librenms'@'localhost';
FLUSH PRIVILEGES;
EXIT;
```
Verify:
```bash
mariadb -u librenms -p librenms -e "SELECT DATABASE(), VERSION();"
```

## User, download and permissions
```bash
sudo useradd librenms -d /opt/librenms -M -r -s "$(which bash)"
sudo git clone https://github.com/librenms/librenms.git /opt/librenms
sudo chown -R librenms:librenms /opt/librenms
sudo chmod 771 /opt/librenms
sudo setfacl -d -m g::rwx /opt/librenms/rrd /opt/librenms/logs /opt/librenms/bootstrap/cache
sudo setfacl -R -m g::rwx /opt/librenms/rrd /opt/librenms/logs /opt/librenms/bootstrap/cache
sudo -u librenms test -w /opt/librenms && echo "WRITE PERMISSION OK"
sudo -u librenms test -w /opt/librenms/rrd && echo "RRD WRITE OK"
```
