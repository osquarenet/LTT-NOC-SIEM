# LTT NOC SIEM

Build notes for deploying LibreNMS on Ubuntu 24.04 with PHP 8.5, MariaDB and NGINX.

**Status:** in progress. Covers installation up to NGINX serving LibreNMS.

## Guide
1. [Prerequisites and PHP 8.5](docs/01-prerequisites.md)
2. [MariaDB and LibreNMS download](docs/02-database-and-librenms.md)
3. [Composer, PHP-FPM and NGINX](docs/03-web-stack.md)
4. [Troubleshooting](docs/troubleshooting.md)

## Config files
- [`config/librenms.pool.conf`](config/librenms.pool.conf)
- [`config/librenms.nginx.conf`](config/librenms.nginx.conf)

Replace `<SERVER_IP>` and `<DB_PASSWORD>` with your own values. Never commit the real ones.

## Not yet covered
Web installer, scheduler/cron, SNMP, device onboarding, HTTPS and SIEM integrations.
