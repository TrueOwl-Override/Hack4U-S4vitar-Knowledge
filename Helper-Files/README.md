# 🗂️ Helper Files

Sample files to test the [Practice Scripts](../Practice-Scripts/README.md) without touching real system files.

| File | What it is | Used by |
|:--|:--|:--|
| [`ssh-auth-sample.log`](ssh-auth-sample.log) | 30 fake `sshd` lines (failed and accepted logins) in the format of `/var/log/auth.log` | [`ssh-auth-log-parser.sh`](../Practice-Scripts/ssh-auth-log-parser.sh) |

## ▶️ How to use them

`ssh-auth-log-parser.sh` reads a file named `sample.log` from the folder you run it in:

```bash
cd Practice-Scripts
cp ../Helper-Files/ssh-auth-sample.log sample.log
bash ssh-auth-log-parser.sh
```
