# 🛠️ Helper Tools

> Handy tools for reading and prettifying code while you script.

**Bash Scripting** · **4** commands · **3** parameters  ·  [⬅ Back to index](../README.md)

<a id="commands"></a>

| Command | What it does |
|:--|:--|
| [`batcat`](#cmd-batcat) | Shows a file like cat, but with syntax highlighting and line numbers |
| [`js-beautify`](#cmd-js-beautify) | Formats minified JavaScript or JSON so it's readable (line breaks and indentation) |
| [`python`](#cmd-python) | Runs Python code or scripts from the terminal |
| [`php`](#cmd-php) | Runs PHP code or scripts from the terminal |

---

<a id="cmd-batcat"></a>

## `batcat`

Shows a file like cat, but with syntax highlighting and line numbers

```bash
batcat script.sh
```

<sub>[⬆ Back to top](#commands)</sub>

---

<a id="cmd-js-beautify"></a>

## `js-beautify`

Formats minified JavaScript or JSON so it's readable (line breaks and indentation)

```bash
curl -s -X GET https://example.com/bundle.js | js-beautify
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
