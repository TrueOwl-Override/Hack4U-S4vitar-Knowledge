# 📦 Variables & Arithmetic

> Store values in variables, read them back and do math with them.

**Bash Scripting** · **13** commands · **101** parameters  ·  [⬅ Back to index](../README.md)

<a id="commands"></a>

| Command | What it does |
|:--|:--|
| [`variable="Hello"`](#cmd-variable-hello) | Declares a variable and assigns it some text (no spaces around the =) |
| [`$variable or ${variable}`](#cmd-variable-or-variable) | Reads a variable's value; the braces mark where the name ends when it's stuck to other text |
| [`${color_variable}`](#cmd-color-variable) | Variables that hold ANSI color codes; put one before the text to color it and close with the end-color variable |
| [`declare`](#cmd-declare) | Declares variables with attributes, for example making them integers |
| [`let`](#cmd-let) | Does arithmetic on variables |
| [`$(( ))`](#cmd-sym-36-40-40-41-41) | Arithmetic expansion: does the math inside and returns the result |
| [`array=(1 2 3)`](#cmd-array-1-2-3) | Declares an array (a list of values); in zsh indexes start at 1, so test it in bash |
| [`unset`](#cmd-unset) | Deletes a variable or an element of an array |
| [`read`](#cmd-read) | Saves what the user types into a variable |
| [`$RANDOM`](#cmd-random) | Returns a random number between 0 and 32767 each time it's read |
| [`IFS`](#cmd-ifs) | Variable that sets the separator Bash uses to split text (default: space) |
| [`(( ))`](#cmd-sym-40-40-41-41) | Arithmetic evaluation; handy to increment counters without $ |
| [`mapfile`](#cmd-mapfile) | Reads lines of input into an array, one element per line |

---

<a id="cmd-variable-hello"></a>

## `variable="Hello"`

Declares a variable and assigns it some text (no spaces around the =)

```bash
greeting="Hello"; echo $greeting
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `=$other_variable` | Copies another variable's value into this one | `backup_bet=$initial_bet` |
| `+="text"` | With text, appends a string to the end of the current value | `bad_plays+="$random_number "` |
| `=""` | Starts the variable empty, ready to fill it later | `bad_plays=""` |
| `${name:-default}` | Uses 'default' if the variable is empty, without assigning it | `echo ${name:-Marcelo}` |
| `${name:=default}` | Uses 'default' and also assigns it to the variable | `echo ${name:=Marcelo}` |
| `${var##*:}` | Removes the longest match from the start (here everything up to the last :) | `port=${addr##*:}` |
| `${#var}` | Length of the value (number of characters) | `echo ${#password}` |
| `${var:pos}` | Substring from position pos (starts at 0) to the end | `echo ${text:4}` |
| `${var:pos:len}` | Substring of len characters starting at pos | `echo ${text:0:3}` |
| `${var: -3}` | Last 3 characters (the space before - is required) | `echo ${text: -3}` |
| `${var: -5:2}` | 2 characters starting 5 from the end | `echo ${text: -5:2}` |
| `${var#pattern}` | Removes the shortest match of the pattern from the start | `echo ${path#*/}` |
| `${var##pattern}` | Removes the longest match of the pattern from the start | `echo ${path##*/}` |
| `${var%pattern}` | Removes the shortest match of the pattern from the end | `echo ${path%/*}` |
| `${var%%pattern}` | Removes the longest match of the pattern from the end | `echo ${url%%://*}` |
| `${var#*/}` | Removes everything up to the first / | `path="a/b/c"; echo ${path#*/}` |
| `${var##*/}` | Keeps only what's after the last / (like basename) | `echo ${file##*/}` |
| `${var%/*}` | Removes the last / and what follows (like dirname) | `echo ${file%/*}` |
| `${var##*.}` | Keeps only the file extension | `echo ${file##*.}` |
| `${var%.*}` | Removes the file extension | `echo ${file%.*}` |
| `${var%,}` | Removes a trailing comma | `echo ${list%,}` |
| `${var%%://*}` | Keeps only the URL scheme (http/https) | `echo ${url%%://*}` |
| `${var#*://}` | Removes the URL scheme | `echo ${url#*://}` |
| `${var#*\?}` | Keeps the query string after ? (\? escapes the ? wildcard) | `echo ${url#*\?}` |
| `${var/pattern/replacement}` | Replaces the first match | `echo ${text/cat/dog}` |
| `${var//pattern/replacement}` | Replaces every match | `echo ${text//a/A}` |
| `${var/#pattern/replacement}` | Replaces only if the match is at the start | `echo ${url/#http:/https:}` |
| `${var/%pattern/replacement}` | Replaces only if the match is at the end | `echo ${file/%.txt/.bak}` |
| `${var// /$'\n'}` | Turns every space into a line break | `echo "${list// /$'\n'}"` |
| `${var^^}` | Converts the whole value to uppercase | `echo ${name^^}` |
| `${var^}` | Capitalizes the first letter | `echo ${name^}` |
| `${var,,}` | Converts the whole value to lowercase | `echo ${name,,}` |
| `${var,}` | Lowercases the first letter | `echo ${name,}` |
| `${var:+value}` | Uses 'value' only if the variable has content, otherwise nothing | `echo ${debug:+--verbose}` |
| `${var:?message}` | Stops the script with 'message' if the variable is empty or unset | `target=${1:?Usage: $0 <ip>}` |
| `${var-value}` | Uses 'value' only if the variable is unset (an empty value is kept) | `echo ${name-guest}` |
| `${var=value}` | Assigns 'value' only if the variable is unset (an empty value is kept) | `echo ${name=guest}` |
| `${!var}` | Indirect expansion: reads the variable whose name is stored in var | `ref="HOME"; echo ${!ref}` |
| `${!prefix@}` | Lists the names of every variable that starts with prefix | `echo ${!SCAN_@}` |
| `${var@U}` | Converts the whole value to uppercase (like ^^) | `echo ${name@U}` |
| `${var@u}` | Capitalizes the first letter (like ^) | `echo ${name@u}` |
| `${var@Q}` | Prints the value quoted, ready to reuse as shell input | `echo ${text@Q}` |
| `${var@a}` | Shows the variable's attributes (i integer; r read-only; a array...) | `echo ${counter@a}` |
| `${var@A}` | Prints a declare command that recreates the variable | `echo ${counter@A}` |
| `${var//?/*}` | Replaces every character with * (masks a password) | `echo "${password//?/*}"` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-variable-or-variable"></a>

## `$variable or ${variable}`

Reads a variable's value; the braces mark where the name ends when it's stuck to other text

```bash
file="data"; echo "${file}_backup.txt"
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `"$variable text"` | Sticks fixed text right after a variable's value | `echo "$bad_plays]"` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-color-variable"></a>

## `${color_variable}`

Variables that hold ANSI color codes; put one before the text to color it and close with the end-color variable

```bash
greenColour="\e[0;32m\033[1m"; endColour="\033[0m\e[0m"; echo -e "${greenColour}[+] Hello${endColour}"
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-declare"></a>

## `declare`

Declares variables with attributes, for example making them integers

```bash
declare -i counter=0
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `-i` | Makes the variable an integer, so its value is treated as a number | `declare -i counter=0` |
| `-a` | Declares the variable as an array | `declare -a my_array=(1 2 3 4)` |
| `-r` | Makes the variable read-only; changing it gives a readonly variable error | `declare -r name="test"` |
| `-A` | Declares an associative array (keys are text instead of numbers) | `declare -A students; students[marcelo]=30; echo ${students[marcelo]}` |
| `-p` | Shows how a variable is declared (its attributes and value) | `declare -p my_array` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-let"></a>

## `let`

Does arithmetic on variables

```bash
let counter+=1
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `+=` | Adds a value to what the variable already holds | `let counter+=1` |
| `-=` | Subtracts a value from what the variable already holds; without let it gives an error | `let money-=$bet` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-sym-36-40-40-41-41"></a>

## `$(( ))`

Arithmetic expansion: does the math inside and returns the result

```bash
money=$(($money - $initial_bet))
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `+ - *` | Add, subtract and multiply inside the arithmetic expansion | `echo $((5 + 3)) $((5 - 3)) $((5 * 3))` |
| `%` | Modulo: the remainder of a division, for example to limit a random number to a range | `echo $(($RANDOM % 37))` |
| `**` | Raises to a power | `echo $((2 ** 8))` |
| `/` | Divides, keeping only the integer part | `echo $((10 / 3))` |
| `? :` | Ternary: condition ? value if true : value if false | `echo $(( port < 1024 ? 1 : 0 ))` |
| `&` | Bitwise AND (keeps the bits that are 1 in both) | `echo $(( 0xF0 & 0x3C ))` |
| `\|` | Bitwise OR (keeps the bits that are 1 in either) | `echo $(( 0xF0 \| 0x0F ))` |
| `^` | Bitwise XOR (keeps the bits that differ; not a power) | `echo $(( 0xFF ^ 0x0F ))` |
| `~` | Bitwise NOT (flips every bit) | `echo $(( ~0 ))` |
| `<< >>` | Shifts the bits left or right (<< 1 doubles; >> 1 halves) | `echo $(( 1 << 4 )) $(( 256 >> 2 ))` |
| `0xFF` | A leading 0x reads the number as hexadecimal | `echo $(( 0xFF ))` |
| `0777` | A leading 0 reads the number as octal | `echo $(( 0777 ))` |
| `base#number` | Reads a number in any base from 2 to 64 (16#FF; 8#777; 2#11111111) | `echo $(( 2#11111111 ))` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-array-1-2-3"></a>

## `array=(1 2 3)`

Declares an array (a list of values); in zsh indexes start at 1, so test it in bash

```bash
my_array=(1 2 3 4)
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `$array` | Without an index, shows only the first element | `echo $my_array` |
| `${array[@]}` | Shows all the elements | `echo ${my_array[@]}` |
| `${#array[@]}` | Gives the total number of elements | `echo ${#my_array[@]}` |
| `${array[0]}` | Gives the first element (the braces are required) | `echo ${my_array[0]}` |
| `${array[-1]}` | Gives the last element | `echo ${my_array[-1]}` |
| `+=(5)` | Adds an element to the end | `my_array+=(5)` |
| `=(${array[@]})` | Re-indexes the array after an unset, so positions don't stay shifted | `my_array=(${my_array[@]})` |
| `array[$key]=value` | Assigns a value to a key (or index) of the array | `alerts[$port]=0` |
| `${array[$key]:-0}` | Reads a key's value, or 0 if that key doesn't exist yet | `count=${alerts[$port]:-0}` |
| `${!array[@]}` | Gives all the keys (indexes) of the array | `for key in "${!alerts[@]}"; do echo $key; done` |
| `${#array[-1]}` | Length (number of characters) of the last element | `echo ${#my_array[-1]}` |
| `${array[i]}` | The index is arithmetic, so a variable works without $ | `for ((i=0; i<${#ports[@]}; i++)); do echo ${ports[i]}; done` |
| `${array[@]:start:count}` | Slice: count elements starting at index start | `echo ${my_array[@]:1:2}` |
| `${array[*]}` | All elements as a single string (joined by the first character of IFS) | `echo "${my_array[*]}"` |
| `((array[key]++))` | Adds 1 to a key's value (an empty key starts at 0) | `((attempts[$ip]++))` |
| `[[ " ${array[*]} " == *" $item "* ]]` | Checks whether the array contains an element (the spaces avoid partial matches) | `[[ " ${hosts[*]} " == *" $ip "* ]] && echo "already added"` |
| `${array[@]:start}` | Every element from index start to the end | `echo ${my_array[@]:2}` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-unset"></a>

## `unset`

Deletes a variable or an element of an array

```bash
unset my_array[0]
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `array[0]` | Deletes the first element of the array | `unset my_array[0]` |
| `array[-1]` | Deletes the last element of the array | `unset my_array[-1]` |
| `variable` | Removes a variable | `unset my_var` |
| `array[key]` | Removes one key from an associative array | `unset attempts[$ip]` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-read"></a>

## `read`

Saves what the user types into a variable

```bash
echo -n "Bet: "; read initial_bet
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `-ra ... <<<` | Reads text into an array; <<< (here-string) feeds the text to read | `IFS=',' read -ra ports <<< "$list"` |
| `-r` | Reads backslashes as literal text (raw) | `read -r line` |
| `-a` | Stores the input as an array | `read -a items` |
| `-p` | Shows a prompt before reading from the keyboard | `read -p "Type something: " answer` |
| `-rp` | Combines -r (raw) and -p (prompt) | `read -rp "Enter IP: " ip` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-random"></a>

## `$RANDOM`

Returns a random number between 0 and 32767 each time it's read

```bash
echo $RANDOM
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-ifs"></a>

## `IFS`

Variable that sets the separator Bash uses to split text (default: space)

```bash
IFS=',' read -ra ports <<< "21,22,80"
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `IFS=` | Empty IFS keeps leading and trailing spaces when reading lines | `while IFS= read -r line; do echo "$line"; done < file.txt` |
| `IFS=:` | Splits on : (e.g. the fields of /etc/passwd) | `while IFS=: read -r user _ uid _; do echo $user; done < /etc/passwd` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-sym-40-40-41-41"></a>

## `(( ))`

Arithmetic evaluation; handy to increment counters without $

```bash
((count++))
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `((var++))` | Increments a counter (same as var=$((var+1))) | `((up_hosts++))` |
| `(( a > b ))` | Arithmetic comparison without $ or quotes (>, <, >=, <=, ==, && ) | `(( port > 0 && port <= 65535 ))` |
| `((var+=5))` | Compound arithmetic assignment (+=, -=, **, ...) | `((counter += 5))` |
| `((var--))` | Decrements a counter (same as var=$((var-1))) | `((j--))` |
| `((var*=2))` | Other compound assignments: *=, /= and %= | `(( total *= 2 ))` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-mapfile"></a>

## `mapfile`

Reads lines of input into an array, one element per line

```bash
mapfile -t hosts < hosts.txt
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `-t` | Removes the trailing newline from each line it stores | `mapfile -t lines < <(cat /etc/hosts)` |
| `--help` | Shows mapfile's help (it's a builtin, so it has no man page of its own) | `mapfile --help` |

<sub>[⬆ Back to top](#commands)</sub>
