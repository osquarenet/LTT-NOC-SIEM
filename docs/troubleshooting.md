# Troubleshooting

## "Write permission failed" on /opt/librenms
The directory was owned by `root:root`.
```bash
id librenms
sudo chown -R librenms:librenms /opt/librenms
sudo chmod 771 /opt/librenms
```

## "File exists" when enabling the NGINX site
The link is already there. Do not recreate it; continue with the next step.

## Reset the database password
In `sudo mariadb`:
```sql
ALTER USER 'librenms'@'localhost' IDENTIFIED BY '<DB_PASSWORD>';
FLUSH PRIVILEGES;
```
