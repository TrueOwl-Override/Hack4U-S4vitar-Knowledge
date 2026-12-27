# ✂️ Text Processing

> Filter, cut, transform and sort text coming from files or other commands.

**Linux Commands** · **11** commands · **52** parameters  ·  [⬅ Back to index](../README.md)

<a id="commands"></a>

| Command | What it does |
|:--|:--|
| [`echo`](#cmd-echo) | Prints text or a variable's value to the terminal |
| [`awk`](#cmd-awk) | Processes and filters text by columns |
| [`tr`](#cmd-tr) | Translates or replaces characters of the incoming text with others |
| [`sort`](#cmd-sort) | Sorts the lines of a file or text, alphabetically or numerically |
| [`uniq`](#cmd-uniq) | Removes consecutive duplicate lines; usually used after sort |
| [`tee`](#cmd-tee) | Shows a command's output on screen and saves it to a file at the same time |
| [`cut`](#cmd-cut) | Extracts parts of a line of text, splitting it by a delimiter |
| [`column`](#cmd-column) | Arranges incoming text into aligned columns, like a table |
| [`wc`](#cmd-wc) | Counts the lines, words or characters of a text |
| [`sed`](#cmd-sed) | Finds, replaces, deletes or modifies text in a file or stream, usually with regular expressions |
| [`printf`](#cmd-printf) | Prints formatted text with placeholders (%s, %d, %x...); adds no line break by itself |

---

<a id="cmd-echo"></a>

## `echo`

Prints text or a variable's value to the terminal

```bash
echo "Hello world"
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `$SHELL` | Variable holding the path of the shell in use (bash, zsh) | `echo $SHELL` |
| `$ZSH_VERSION` | Variable holding the zsh version (empty if you're not in zsh) | `echo $ZSH_VERSION` |
| `$BASH_VERSION` | Variable holding the bash version | `echo $BASH_VERSION` |
| `$?` | Exit code of the last command (0 = success, anything else = error) | `ls /doesnotexist ; echo $?` |
| `$PATH` | Variable holding the folders where the system looks for commands | `echo $PATH` |
| `\$ \" \\` | Backslash escapes a character so it's taken literally (\$, \", \\) | `echo "string \$test"; echo "C:\\Users\\user"` |
| `$'...'` | $'...' interprets \t and \n without needing -e | `echo $'hello\tbye'` |
| `-e` | Enables special characters (\n, \t) in the printed text | `echo -e "line1\nline2"` |
| `$a+$b` | Concatenates the text of both variables; it does NOT add (use $((a+b)) for that) | `echo $a+$b` |
| `$USER` | Variable with the current user | `echo $USER` |
| `$PWD` | Variable with the current directory | `echo $PWD` |
| `$OLDPWD` | Variable with the previous directory | `echo $OLDPWD` |
| `$TERM` | Variable with the terminal type | `echo $TERM` |
| `$HOSTNAME` | Variable with the machine name (may be empty in zsh) | `echo $HOSTNAME` |
| `-e "\n"` | \n is a line break; it needs the -e flag | `echo -e "Hello\nWorld"` |
| `-e "\t"` | \t is a tab; it needs the -e flag | `echo -e "Name\tAge"` |
| `\e[1;34m` | ANSI code: bold blue text (needs -e or $'...') | `echo -e "\e[1;34mInfo\e[0m"` |
| `\e[33m` | ANSI code: yellow text | `echo -e "\e[33mWarning\e[0m"` |
| `\e[1;45m` | ANSI code: bold text on a magenta background | `echo -e "\e[1;45m Title \e[0m"` |
| `\e[0m` | Resets colors and styles to normal; close every color with it | `echo -e "\e[31mError\e[0m"` |
| `-n` | Doesn't add the final line break, so whatever comes next stays on the same line | `echo -n "Bet: "; read initial_bet` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-awk"></a>

## `awk`

Processes and filters text by columns

```bash
awk '{print $2}' data.txt
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `-F` | Sets the field separator | `awk -F: '{print $2}' /etc/passwd` |
| `'{print $1}'` | Prints the first column of each line | `ls -l \| awk '{print $1}'` |
| `NR>1 {print $N}` | Skips the first line (the header) and prints a field | `ss -tn \| awk 'NR>1 {print $5}'` |
| `'$N ~ /regex/'` | Prints the lines whose field N matches the regex | `awk -F: '$7 ~ /bash/' /etc/passwd` |
| `'$N !~ /regex/'` | Prints the lines whose field N does NOT match the regex | `awk -F: '$7 !~ /nologin/' /etc/passwd` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-tr"></a>

## `tr`

Translates or replaces characters of the incoming text with others

```bash
echo "a:b:c" | tr ':' ' '
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `' ' ','` | Replaces spaces with commas | `echo "a b c" \| tr ' ' ','` |
| `':' ' '` | Replaces every ":" with a space in the processed text | `echo "a:b:c" \| tr ':' ' '` |
| `' ' '\n'` | Turns spaces into newlines | `echo "a b c" \| tr ' ' '\n'` |
| `-dc` | Deletes everything that's NOT in the given set (delete complement) | `cat /dev/urandom \| tr -dc 'a-zA-Z0-9' \| head -c 16` |
| `-d '\r'` | Deletes carriage returns (\r) left by Windows line endings | `curl -sI http://site \| tr -d '\r'` |
| `-d ' '` | Deletes every space from the processed text | `echo "h o l a" \| tr -d ' '` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-sort"></a>

## `sort`

Sorts the lines of a file or text, alphabetically or numerically

```bash
sort names.txt
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `-u` | Sorts and removes repeated lines | `sort -u output.txt` |
| `-rn` | Sorts numerically, highest to lowest | `sort -rn counts.txt` |
| `-n` | Sorts numerically instead of alphabetically | `sort -n numbers.txt` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-uniq"></a>

## `uniq`

Removes consecutive duplicate lines; usually used after sort

```bash
sort names.txt | uniq
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `-c` | Counts how many times each line repeats | `sort ips.txt \| uniq -c` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-tee"></a>

## `tee`

Shows a command's output on screen and saves it to a file at the same time

```bash
ls | tee list.txt
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `-a` | Shows the output and appends it to the file without overwriting | `command \| tee -a output.txt` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-cut"></a>

## `cut`

Extracts parts of a line of text, splitting it by a delimiter

```bash
cut -d ":" -f 1 /etc/passwd
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `-f1,7` | Extracts several fields at once (here 1 and 7) | `cut -d: -f1,7 /etc/passwd` |
| `-d` | Sets the delimiter used to split the text into columns | `cut -d ":" -f 1 /etc/passwd` |
| `-f` | Selects the field (column) number to extract | `cut -d ":" -f 3 /etc/passwd` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-column"></a>

## `column`

Arranges incoming text into aligned columns, like a table

```bash
cat /etc/passwd | column -t -s ':'
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-wc"></a>

## `wc`

Counts the lines, words or characters of a text

```bash
cat file.txt | wc
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `-l` | Counts the lines | `find / -perm -4000 2>&1 \| wc -l` |
| `-c` | Counts the characters (including the line break) | `echo "$line" \| wc -c` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-sed"></a>

## `sed`

Finds, replaces, deletes or modifies text in a file or stream, usually with regular expressions

```bash
sed 's/old/new/g' file.txt
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `s/old/new/` | Substitutes text (s/^/ / adds spaces at the start of each line) | `sed 's/HTTP/s4vitar/'` |
| `'/^$/d'` | Deletes empty lines (^$ is a line with nothing between start and end) | `sed '/^$/d' file.txt` |
| `-E` | Extended regex in sed: + ? {} () \| without backslashes | `sed -E 's/[0-9]+/N/' file.txt` |
| `s///g` | The g flag replaces every match on the line (not only the first) | `sed 's/a/A/g' file.txt` |
| `\1 \2 \3` | Back-references: put back what groups 1, 2, 3 captured | `sed -E 's/(\w+) (\w+)/\2 \1/' file.txt` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-printf"></a>

## `printf`

Prints formatted text with placeholders (%s, %d, %x...); adds no line break by itself

```bash
printf "%s is %d years old\n" Ashton 20
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `'%x'` | Prints a number in lowercase hexadecimal | `printf '%x\n' 255` |
| `'%X'` | Prints a number in uppercase hexadecimal | `printf '%X\n' 255` |
| `'%02X'` | Uppercase hex padded with zeros to 2 digits (one byte, e.g. 0A) | `printf '%02X\n' 10` |
| `'%08X'` | Uppercase hex padded with zeros to 8 digits | `printf '%08X\n' 3735928559` |
| `'%o'` | Prints a number in octal | `printf '%o\n' 511` |

<sub>[⬆ Back to top](#commands)</sub>
