# 🧪 Practice Scripts

My own practice scripts from the course — real Bash I wrote while learning.

| Script | What it does |
|:--|:--|
| [`host-and-port-scanner.sh`](host-and-port-scanner.sh) | Checks if a host is up and scans its ports |
| [`multihost-port-scanner.sh`](multihost-port-scanner.sh) | Scans ports across several hosts in parallel |
| [`host-and-port-validator.sh`](host-and-port-validator.sh) | Validates IPv4 hosts (regex + octets ≤ 255) and a list of ports, with colored output |
| [`target-recon-scanner.sh`](target-recon-scanner.sh) | Recon on a target by modules (`ports`, `ip`, `web`, `all`): parallel port scan via `/dev/tcp`, DNS resolution with `dig` and HTTP status code with `curl` |
| [`port-service-monitor.sh`](port-service-monitor.sh) | Monitors local services by port every 3 seconds via `/dev/tcp`, counting consecutive failures per port with an associative array and flagging a service as down after 3 failed checks |
| [`ssh-auth-log-parser.sh`](ssh-auth-log-parser.sh) | Parses an SSH auth log in pure Bash: prints each failed or accepted login as `[time] user@ip:port` with parameter expansion, then a summary with failed attempts per IP and per user (associative arrays) |
| [`reverse-shell-payload-selector.sh`](reverse-shell-payload-selector.sh) | Takes `LHOST`, `LPORT` and a payload type (`bash`, `python` or `php`): required arguments with `${var:?}`, defaults with `${var:-}` and `: ${var:=}`, lists its settings with `${!prefix@}` + indirect expansion, and picks the payload with a case-insensitive `case` |
| [`brute-force-time-estimator.sh`](brute-force-time-estimator.sh) | Estimates how long a brute force attack would take on a password: walks it character by character with `${var:i:1}`, detects lowercase, uppercase, digits and symbols with `=~`, then uses `bc` for the huge numbers (charset ^ length) and shows the password masked with `${var//?/*}` |
| [`character-scene-finder-player.sh`](character-scene-finder-player.sh) | Module-based script (`find` / `execute`) over a list of video paths: `find` counts in which scenes a character appears (case-insensitive match, path trimming with `##*/` `%%_*`, counting with `((assoc[key]++))`); `execute` plays that character's clips of an event type in the terminal with `mpv --vo=tct --really-quiet`, showing how many are left |

> The scripts keep my original code and comments; only the file names were put in English.

> Some scripts need an input file; the test files are in [Helper Files](../Helper-Files/README.md).
