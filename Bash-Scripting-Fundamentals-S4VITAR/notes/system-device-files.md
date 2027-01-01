# 🗂️ System & Device Files

> Special device files and system paths you read from or write to.

**Linux Commands** · **18** commands · **1** parameters  ·  [⬅ Back to index](../README.md)

<a id="commands"></a>

| Command | What it does |
|:--|:--|
| [`/dev/null`](#cmd-dev-null) | The black hole: anything sent here is discarded |
| [`/dev/zero`](#cmd-dev-zero) | An endless source of null bytes |
| [`/dev/urandom`](#cmd-dev-urandom) | A source of random data |
| [`/etc/`](#cmd-etc) | System folder that holds the configuration files |
| [`/tmp/`](#cmd-tmp) | Temporary folder any user can write to; it's emptied on reboot |
| [`/usr/share/seclists/`](#cmd-usr-share-seclists) | Default SecLists folder (wordlists for fuzzing and brute force) after apt install seclists |
| [`/opt/`](#cmd-opt) | Folder for optional third-party software installed by hand |
| [`/var/log/auth.log`](#cmd-var-log-auth-log) | Log of logins, sudo use and SSH attempts (Debian-based systems) |
| [`/bin/bash`](#cmd-bin-bash) | Path of the Bash binary (the one the shebang points to) |
| [`/etc/passwd`](#cmd-etc-passwd) | List of the system's users, one per line (user:x:UID:GID:info:home:shell) |
| [`/etc/ssh/`](#cmd-etc-ssh) | SSH client and server configuration (sshd_config) and host keys |
| [`/usr/local/`](#cmd-usr-local) | Programs and scripts installed by hand by the admin (bin/ sbin/ share/) |
| [`~/.bashrc`](#cmd-bashrc) | Bash config loaded by every new interactive shell (aliases, PATH, functions) |
| [`~/.zshrc`](#cmd-zshrc) | Same as ~/.bashrc but for Zsh |
| [`/etc/crontab`](#cmd-etc-crontab) | System-wide cron jobs (it has an extra column for the user that runs each job) |
| [`/etc/cron.*`](#cmd-etc-cron) | Folders with scheduled scripts: cron.d, cron.hourly, cron.daily, cron.weekly, cron.monthly |
| [`/etc/ssh/sshd_config`](#cmd-etc-ssh-sshd-config) | SSH server settings (port, PermitRootLogin, PasswordAuthentication...) |
| [`/etc/services`](#cmd-etc-services) | List of well-known port numbers and their service names |

---

<a id="cmd-dev-null"></a>

## `/dev/null`

The black hole: anything sent here is discarded

```bash
command 2>/dev/null
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-dev-zero"></a>

## `/dev/zero`

An endless source of null bytes

```bash
dd if=/dev/zero of=file bs=1M count=1
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-dev-urandom"></a>

## `/dev/urandom`

A source of random data

```bash
cat /dev/urandom | tr -dc 'a-zA-Z0-9' | head -c 16
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-etc"></a>

## `/etc/`

System folder that holds the configuration files

```bash
ls /etc/
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-tmp"></a>

## `/tmp/`

Temporary folder any user can write to; it's emptied on reboot

```bash
cd /tmp/
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-usr-share-seclists"></a>

## `/usr/share/seclists/`

Default SecLists folder (wordlists for fuzzing and brute force) after apt install seclists

```bash
ls /usr/share/seclists/
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `Discovery/Web-Content/directory-list-2.3-small.txt` | Common wordlist of web directories for fuzzing | `ffuf -u http://site/FUZZ -w /usr/share/seclists/Discovery/Web-Content/directory-list-2.3-small.txt` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-opt"></a>

## `/opt/`

Folder for optional third-party software installed by hand

```bash
ls /opt/
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-var-log-auth-log"></a>

## `/var/log/auth.log`

Log of logins, sudo use and SSH attempts (Debian-based systems)

```bash
grep "Failed password" /var/log/auth.log
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-bin-bash"></a>

## `/bin/bash`

Path of the Bash binary (the one the shebang points to)

```bash
ls -l /bin/bash
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-etc-passwd"></a>

## `/etc/passwd`

List of the system's users, one per line (user:x:UID:GID:info:home:shell)

```bash
cat /etc/passwd
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-etc-ssh"></a>

## `/etc/ssh/`

SSH client and server configuration (sshd_config) and host keys

```bash
ls -l /etc/ssh/
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-usr-local"></a>

## `/usr/local/`

Programs and scripts installed by hand by the admin (bin/ sbin/ share/)

```bash
ls -l /usr/local/bin/
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-bashrc"></a>

## `~/.bashrc`

Bash config loaded by every new interactive shell (aliases, PATH, functions)

```bash
source ~/.bashrc
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-zshrc"></a>

## `~/.zshrc`

Same as ~/.bashrc but for Zsh

```bash
source ~/.zshrc
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-etc-crontab"></a>

## `/etc/crontab`

System-wide cron jobs (it has an extra column for the user that runs each job)

```bash
cat /etc/crontab
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-etc-cron"></a>

## `/etc/cron.*`

Folders with scheduled scripts: cron.d, cron.hourly, cron.daily, cron.weekly, cron.monthly

```bash
ls -la /etc/cron.*
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-etc-ssh-sshd-config"></a>

## `/etc/ssh/sshd_config`

SSH server settings (port, PermitRootLogin, PasswordAuthentication...)

```bash
grep -vE '^(#|$)' /etc/ssh/sshd_config
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-etc-services"></a>

## `/etc/services`

List of well-known port numbers and their service names

```bash
grep -w "22/tcp" /etc/services
```

<sub>[⬆ Back to top](#commands)</sub>
