# confirm-extract

A simple plugin for showing a confirm dialog before extracting archives.
It uses Yazi's builtin extract plugin for handling the extraction itself.

## Installation

```sh
ya pkg add LucasNgTg/confirm-extract
```

Modify your `extract` opener in `~/.config/yazi/yazi.toml`:

```yazi.toml
[opener]
extract = [
	{ run = "ya emit plugin confirm-extract", desc = "Extract here" },
]
```
