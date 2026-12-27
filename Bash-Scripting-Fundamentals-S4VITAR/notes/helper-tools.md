# 🛠️ Helper Tools

> Handy tools for reading and prettifying code while you script.

**Bash Scripting** · **3** commands · **3** parameters  ·  [⬅ Back to index](../README.md)

<a id="commands"></a>

| Command | What it does |
|:--|:--|
| [`bat`](#cmd-bat) | Like cat, but with syntax highlighting and line numbers (called batcat on Debian/Parrot) |
| [`python`](#cmd-python) | Runs Python code or scripts from the terminal |
| [`php`](#cmd-php) | Runs PHP code or scripts from the terminal |

---

<a id="cmd-bat"></a>

## `bat`

Like cat, but with syntax highlighting and line numbers (called batcat on Debian/Parrot)

```bash
bat example.sh
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-python"></a>

## `python`

Runs Python code or scripts from the terminal

```bash
python3 -c 'print(2**10)'
```

| Parameter | What it does | Example |
|:--|:--|:--|
| `hashlib.md5(b'...').hexdigest()` | Python: MD5 hash of a bytes string in hexadecimal | `python3 -c "import hashlib; print(hashlib.md5(b'hola').hexdigest())"` |
| `hashlib.sha1(b'...').hexdigest()` | Python: SHA1 hash of a bytes string in hexadecimal | `python3 -c "import hashlib; print(hashlib.sha1(b'hola').hexdigest())"` |
| `-c` | Runs the Python code given in quotes and exits | `python3 -c 'print(2**10)'` |

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-php"></a>

## `php`

Runs PHP code or scripts from the terminal

```bash
php -r 'echo base64_encode("hola");'
```

<sub>[⬆ Back to top](#commands)</sub>
