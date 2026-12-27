# 🧬 Binary, Encoding & Compression

> Inspect binary data, convert between formats, hash files and work with archives.

**Linux Commands** · **9** commands · **9** parameters  ·  [⬅ Back to index](../README.md)

<a id="commands"></a>

| Command | What it does |
|:--|:--|
| [`bc`](#cmd-bc) | Terminal calculator; does arithmetic and converts numbers between bases (hexadecimal, decimal) |
| [`strings`](#cmd-strings) | Shows the readable text strings (ASCII) inside a binary file; useful for finding hidden info |
| [`dd`](#cmd-dd) | Copies and converts data block by block (create files, images, wipe) |
| [`hexedit`](#cmd-hexedit) | Opens a file in a hex editor to view and change its bytes |
| [`xxd`](#cmd-xxd) | Shows a file's contents in hexadecimal |
| [`md5sum`](#cmd-md5sum) | Calculates the MD5 hash of a file or input, useful to check whether its content has changed |
| [`hashid`](#cmd-hashid) | Guesses which algorithm produced a hash |
| [`hash-identifier`](#cmd-hash-identifier) | Interactive tool that lists the possible types of a hash |
| [`base64`](#cmd-base64) | Encodes text or a file to Base64, or decodes it back to its original form, depending on the flag |

---

<a id="cmd-bc"></a>

## `bc`

Terminal calculator; does arithmetic and converts numbers between bases (hexadecimal, decimal)

```bash
echo "obase=10; ibase=16; FF" | bc
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `scale=2` | Sets how many decimals bc uses | `echo "scale=2; 10/3" \| bc` |
| `sqrt()` | Square root (add scale for decimals) | `echo "scale=2; sqrt(2)" \| bc` |
| `^` | Power in bc (in Bash it's ** instead) | `echo "2^10" \| bc` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-strings"></a>

## `strings`

Shows the readable text strings (ASCII) inside a binary file; useful for finding hidden info

```bash
strings program.bin
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-dd"></a>

## `dd`

Copies and converts data block by block (create files, images, wipe)

```bash
dd if=/dev/zero of=file.txt bs=1M count=1
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `if= of=` | Input file (if) and output file (of) | `dd if=/dev/zero of=file.txt` |
| `bs= count=` | Block size (bs) and number of blocks (count) | `dd if=/dev/zero of=file.txt bs=1M count=1` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-hexedit"></a>

## `hexedit`

Opens a file in a hex editor to view and change its bytes

```bash
hexedit file.txt
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-xxd"></a>

## `xxd`

Shows a file's contents in hexadecimal

```bash
xxd file.bin
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `-l` | Limits the output to N bytes | `xxd -p -l 32 /dev/urandom` |
| `-p` | Shows plain hexadecimal output, without addresses or text alongside | `xxd -p file.bin` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-md5sum"></a>

## `md5sum`

Calculates the MD5 hash of a file or input, useful to check whether its content has changed

```bash
md5sum file.txt
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-hashid"></a>

## `hashid`

Guesses which algorithm produced a hash

```bash
hashid 5d41402abc4b2a76b9719d911017c592
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-hash-identifier"></a>

## `hash-identifier`

Interactive tool that lists the possible types of a hash

```bash
hash-identifier
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-base64"></a>

## `base64`

Encodes text or a file to Base64, or decodes it back to its original form, depending on the flag

```bash
echo "hello" | base64
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `-d` | Decodes Base64 text back to its original form | `echo "aG9sYQ==" \| base64 -d` |
| `-w0` | Doesn't wrap the output: the whole Base64 string on one line | `cat file.bin \| base64 -w0` |

<sub>[⬆ Back to top](#commands)</sub>
