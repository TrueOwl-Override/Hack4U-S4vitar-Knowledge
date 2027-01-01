# 🔍 Searching

> Find files anywhere on the system and locate where commands live.

**Linux Commands** · **7** commands · **68** parameters  ·  [⬅ Back to index](../README.md)

<a id="commands"></a>

| Command | What it does |
|:--|:--|
| [`which`](#cmd-which) | Shows where a command or program is installed |
| [`grep`](#cmd-grep) | Searches and filters lines of text that match a pattern |
| [`find`](#cmd-find) | Searches for files and folders by criteria (name, type, permissions, date, etc.) |
| [`xargs`](#cmd-xargs) | Takes a command's output and uses it as the arguments of another command |
| [`locate`](#cmd-locate) | Finds files by name using a prebuilt database; fast (refresh it with updatedb) |
| [`command`](#cmd-command) | With -v, shows the path of a command, similar to which |
| [`egrep`](#cmd-egrep) | Old alias of grep -E (deprecated, prefer grep -E) |

---

<a id="cmd-which"></a>

## `which`

Shows where a command or program is installed

```bash
which python3
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `/usr/bin/bash /bin/bash /usr/bin/zsh /bin/zsh` | Typical paths where the shells live | `which bash` |
| `tool &>/dev/null` | Checks quietly whether a tool is installed (exit code 0 if found) | `which nmap &>/dev/null && echo "installed"` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-grep"></a>

## `grep`

Searches and filters lines of text that match a pattern

```bash
grep "error" log.txt
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `-v` | Excludes the lines that match | `cat /etc/passwd \| grep -v "nologin"` |
| `-E` | Extended regex: lets you search several words separated by \| | `cat /etc/passwd \| grep -vE "nologin\|false"` |
| `-vE` | Excludes lines matching several patterns separated by \| ([ is escaped with \) | `grep -vE "local\|\["` |
| `^pattern$` | ^ anchors the start of the line and $ the end; together they match exactly | `grep "^test$" rockyou.txt` |
| `-oE` | Shows only the match, with extended regex (good for extracting emails) | `grep -oE '[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}' file.txt` |
| `-q` | Quiet: shows nothing, only sets the exit code | `grep -q "root" /etc/passwd && echo found` |
| `-qE` | Quiet + extended regex; good to validate formats like an IP | `echo "$ip" \| grep -qE '^[0-9]{1,3}(\.[0-9]{1,3}){3}$'` |
| `-oP` | -o shows only the matching part and -P enables Perl regex (\K drops what came before, (?=...) checks what comes after); this one extracts what's between brackets | `grep -oP '\[\K.*?(?=\])' output.txt` |
| `-i` | Ignores uppercase and lowercase when looking for matches | `grep -i "error" log.txt` |
| `[0-9]{1,3}` | Regex quantifier: a digit repeated 1 to 3 times (one IP octet) | `grep -oE '[0-9]{1,3}(\.[0-9]{1,3}){3}' file.txt` |
| `\.` | Escaped dot: matches a literal . (a bare . means any character) | `grep '192\.168' hosts.txt` |
| `"inet "` | Matches the IPv4 lines of ip a (the space leaves out inet6) | `ip a \| grep "inet " \| awk '{print $2}'` |
| `-c` | Counts the matching lines instead of printing them | `grep -c "Failed password" /var/log/auth.log` |
| `--help` | Shows every grep option with a short description | `grep --help \| grep -- '-o'` |
| `-o` | Shows only the matching part, not the whole line | `grep -o "root" /etc/passwd` |
| `-P` | Perl regex: enables \d, \s, \K and lookarounds | `grep -P '\d{3}' file.txt` |
| `--color` | Highlights the match (--color=always keeps it through pipes) | `grep --color=always "root" /etc/passwd \| less -R` |
| `.` | Regex: any single character | `grep 'r..t' /etc/passwd` |
| `*` | Regex: the previous item 0 or more times | `grep 'ro*t' file.txt` |
| `+` | Regex: the previous item 1 or more times (needs -E) | `grep -E '[0-9]+' file.txt` |
| `?` | Regex: the previous item is optional (0 or 1 times; needs -E) | `grep -E 'https?://' urls.txt` |
| `{n}` | Regex: the previous item exactly n times (needs -E) | `grep -E '^[0-9]{4}$' file.txt` |
| `{n,}` | Regex: the previous item n or more times (needs -E) | `grep -E '[a-z]{8,}' words.txt` |
| `{n,m}` | Regex: the previous item between n and m times (needs -E) | `grep -E '^[a-z]{3,8}$' users.txt` |
| `[0-9] [a-z] [A-Z]` | Regex ranges: a digit, a lowercase letter, an uppercase letter | `grep -E '[A-Z][a-z]+' file.txt` |
| `[a-zA-Z]` | Several ranges in one class: any letter | `grep -oE '[a-zA-Z]+' file.txt` |
| `[a-fA-F0-9]` | A hexadecimal character (good for hashes) | `grep -oE '[a-fA-F0-9]{32}' hashes.txt` |
| `[abc]` | Regex: any one of the characters inside the brackets | `grep 'gr[ae]y' file.txt` |
| `[^abc]` | Regex: any character EXCEPT those (^ inside [ ] negates) | `grep -E '^[^#]' config.conf` |
| `[[:alpha:]]` | POSIX class: any letter | `grep -E '^[[:alpha:]]+$' words.txt` |
| `[[:digit:]]` | POSIX class: any digit (same as [0-9]) | `grep -E '[[:digit:]]{3}' file.txt` |
| `[[:alnum:]]` | POSIX class: any letter or digit | `grep -oE '[[:alnum:]]+' file.txt` |
| `[[:upper:]]` | POSIX class: any uppercase letter | `grep -E '^[[:upper:]]' file.txt` |
| `[[:lower:]]` | POSIX class: any lowercase letter | `grep -E '^[[:lower:]]+$' users.txt` |
| `[[:space:]]` | POSIX class: a space, tab or other whitespace | `grep -E '[[:space:]]+$' file.txt` |
| `[[:punct:]]` | POSIX class: any punctuation character | `grep -E '[[:punct:]]' passwords.txt` |
| `[[:xdigit:]]` | POSIX class: any hexadecimal character | `grep -oE '[[:xdigit:]]{32}' hashes.txt` |
| `(...)` | Groups part of a regex so a quantifier or \| applies to it, and captures it | `grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' file.txt` |
| `(...)?` | Makes the whole group optional | `grep -E 'https?://(www\.)?' urls.txt` |
| `(?<=...)` | Lookbehind (-P): the match must come right after ... (which isn't shown) | `grep -oP '(?<=from )[0-9.]+' auth.log` |
| `\d` | Perl regex (-P): any digit | `grep -oP '\d+' file.txt` |
| `\s` | Perl regex (-P): a whitespace character (space, tab) | `grep -oP 'port\s\d+' auth.log` |
| `-n` | Shows the line number of each match | `grep -n "root" /etc/passwd` |
| `-A 5` | Shows the match and the 5 lines that come after it (After) | `grep -A 5 "root" /etc/passwd` |
| `-B 5` | Shows the match and the 5 lines that come before it (Before) | `grep -B 5 "root" /etc/passwd` |
| `-C 5` | Shows the match with 5 lines of context before and after it (Context) | `grep -C 5 "root" /etc/passwd` |
| `-l` | Shows only the names of the files that match | `grep -l "phrase" recup_dir*/*.txt` |
| `-r` | Searches every file inside a folder and its subfolders | `grep -r "password" /var/www/` |
| `-R` | Like -r, but also follows symbolic links | `grep -R "password" /etc/` |
| `-w` | Matches whole words only (root, not rootkit) | `grep -w root /etc/passwd` |
| `-F` | Fixed string: no regex; special characters are taken literally | `grep -F "1.2.3.4" access.log` |
| `\\|` | OR in basic regex (without -E) | `grep "root\\|admin" /etc/passwd` |
| `\b` | Word boundary: the start or end of a word | `grep -P '\bport\b' sshd_config` |
| `(?=...)` | Lookahead (-P): the match must be followed by ... (which isn't shown) | `grep -oP '\w+(?=:x:0:)' /etc/passwd` |
| `-vE '^(#\|$)'` | Hides comments and empty lines (clean view of a config file) | `grep -vE '^(#\|$)' /etc/ssh/sshd_config` |
| `"[p]attern"` | Trick: the grep process doesn't match its own pattern, so it doesn't show in ps | `ps aux \| grep '[s]shd'` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-find"></a>

## `find`

Searches for files and folders by criteria (name, type, permissions, date, etc.)

```bash
find /home -name "*.txt"
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `-perm` | Filters by the file's specific permissions | `find / -perm -4000 2>/dev/null` |
| `-type` | Filters by type: file (f) or directory (d) | `find /home -type f` |
| `-perm -o+w` | Finds files that others can write to | `find / -type f -name "*.sh" -user root -perm -o+w 2>/dev/null` |
| `-perm -2000` | Finds files with the SGID permission | `find / -perm -2000 2>/dev/null` |
| `-name` | Searches for files by exact name or with wildcards | `find -name '*xampl*.sh'` |
| `-user` | Filters by owning user | `find /home -user john` |
| `-writable` | Shows only files you have write permission on | `find /etc -writable 2>/dev/null` |
| `.` | Lists every file and folder in the current directory, including subdirectories | `find .` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-xargs"></a>

## `xargs`

Takes a command's output and uses it as the arguments of another command

```bash
find . -name "*.log" | xargs ls -l
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `(join lines)` | With no command, joins all the lines into a single one | `cat ips.txt \| xargs` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-locate"></a>

## `locate`

Finds files by name using a prebuilt database; fast (refresh it with updatedb)

```bash
locate seclists
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-command"></a>

## `command`

With -v, shows the path of a command, similar to which

```bash
command -v python3
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `-v` | Shows the path of a command, similar to which | `command -v python3` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-egrep"></a>

## `egrep`

Old alias of grep -E (deprecated, prefer grep -E)

```bash
egrep 'root|admin' /etc/passwd
```

<sub>[⬆ Back to top](#commands)</sub>
