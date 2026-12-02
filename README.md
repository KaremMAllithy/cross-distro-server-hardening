# Cross-Distro Automated Server Hardening & Backup

Automated Bash provisioning, RBAC configuration, SSH hardening, and cross-server backup pipeline tested across **Rocky Linux** and **Debian**.

## Project Architecture
* **Control Node:** Ubuntu (Orchestration & Git repository)
* **Production Node:** Rocky Linux (`192.168.122.36`)
* **Backup Node:** Debian (`192.168.122.182`)

## Scripts Overview
1. **`1_os_setup.sh`**: Detects OS distribution via `/etc/os-release`, installs essential utilities (`vim`, `git`, `curl`, `rsync`, `htop`), and configures host firewalls (`firewalld` on Rocky, `ufw` on Debian).
2. **`2_users_rbac.sh` & `users.txt`**: Reads user-to-group mappings, provisions `sysadmins` and `developers` groups, enforces password rotation on first login (`chage -d 0`), configures `/srv/dev_workspace` with `SGID` (`2770`), and grants `sudo` privileges via `/etc/sudoers.d/sysadmins`.
3. **`3_ssh_hardening.sh`**: Backs up `/etc/ssh/sshd_config`, disables direct root login (`PermitRootLogin no`), validates syntax (`sshd -t`), and safely restarts the SSH daemon.
4. **`4_backup.sh`**: Archives `/etc` with timestamps (`tar -czf`), syncs encrypted transfers to the Debian backup node via `rsync` over passwordless SSH keys, and runs daily at 2:00 AM via `cron`.
