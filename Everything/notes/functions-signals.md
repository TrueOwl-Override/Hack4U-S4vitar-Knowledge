# 🧩 Functions & Signals

> Group commands into functions and react to signals like Ctrl+C.

**Bash Scripting** · **4** commands · **12** parameters  ·  [⬅ Back to index](../README.md)

<a id="commands"></a>

| Command | What it does |
|:--|:--|
| [`function name(){ commands }`](#cmd-function-name-commands) | Defines a custom function that groups several commands under one name |
| [`trap`](#cmd-trap) | Catches a signal (like Ctrl+C) and runs a function instead of stopping the script right away |
| [`return`](#cmd-return) | Leaves the function (optionally with an exit code) without ending the script |
| [`local`](#cmd-local) | Declares a variable that only exists inside the function, so it doesn't touch the global one |

---

<a id="cmd-function-name-commands"></a>

## `function name(){ commands }`

Defines a custom function that groups several commands under one name

```bash
function greet(){ echo "Hello $1"; }
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `ctrl_c(){}` | Defines the ctrl_c function that runs when trap catches Ctrl+C | `function ctrl_c(){ echo "Exiting..."; exit 1; }` |
| `local` | Creates a variable that only exists inside the function | `local file="$1"` |
| `name() { ...; }` | The function keyword is optional; call it just by its name | `my_function() { echo hi; }; my_function` |
| `function name { }` | Other syntax: with the function keyword the () are optional | `function check { echo "$1"; }` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-trap"></a>

## `trap`

Catches a signal (like Ctrl+C) and runs a function instead of stopping the script right away

```bash
trap ctrl_c INT
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `ctrl_c INT` | Catches the Ctrl+C signal and runs the ctrl_c function instead of stopping the script | `trap ctrl_c INT` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-return"></a>

## `return`

Leaves the function (optionally with an exit code) without ending the script

```bash
(( i == 3 )) && { echo "found 3"; return; }
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `0` | Ends the function with exit code 0 (success) | `return 0` |
| `1` | Ends the function with exit code 1 (failure), without closing the script | `[[ -z "$1" ]] && return 1` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-local"></a>

## `local`

Declares a variable that only exists inside the function, so it doesn't touch the global one

```bash
local ip="$1"
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `-n` | Nameref: the local variable points to another variable by its name, so a function can change an array passed to it | `fill(){ local -n ref=$1; ref+=(new); }; fill my_array` |
| `-i` | Local integer variable: its value is treated as a number | `local -i count=0` |
| `-r` | Local read-only variable: it can't be changed inside the function | `local -r hash="$1"` |
| `-a` | Local indexed array | `local -a ports=(22 80 443)` |
| `-A` | Local associative array (key=value) | `local -A users=([root]=0)` |

<sub>[⬆ Back to top](#commands)</sub>
