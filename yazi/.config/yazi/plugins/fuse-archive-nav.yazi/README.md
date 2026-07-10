# fuse-archive-nav.yazi

A modernized fork of `fuse-archive.yazi` with persistent archive mounts.

> This is a fork of
> [fuse-archive.yazi](https://github.com/dawsers/fuse-archive.yazi) that:
>
> - updates the plugin to the current [Yazi](https://github.com/sxyazi/yazi) API and conventions, and
> - **adds persistence for archive mount points between Yazi sessions**
>
> If you quit Yazi without unmounting an archive, it can still be unmounted later
> by navigating to the mount point and leaving the directory. This makes it easier
> to recover from crashes or accidental exits without leaving stale mounts behind.

## Who is this for?

As the original `fuse-archive.yazi` repository is archived and no longer
maintained, this fork is intended for users running recent versions of Yazi who want:

- compatibility with the current Yazi plugin API
- persistent archive mounts across Yazi sessions

If you are using an older Yazi version or do not need mount persistence,
the original `fuse-archive.yazi` may be sufficient.

## Changes from upstream

### API and convention updates

- `ya.manager_emit` → `ya.emit`
- `init.lua` → `main.lua`
- In `keymap.toml`, `--args` is no longer required to pass arguments

### Behavioral changes

- Archive mount points persist between Yazi sessions
- Unmounting now uses lazy unmounts (`fusermount -uz`)

---

[fuse-archive-nav.yazi](https://github.com/LucasNgTg/fuse-archive-nav.yazi)
uses [fuse-archive](https://github.com/google/fuse-archive) to
transparently mount and unmount archives in read-only mode, allowing you to
navigate inside, view, and extract individual or groups of files.

There is another plugin on which this one is based,
[archivemount.yazi](https://github.com/AnirudhG07/archivemount.yazi). It
mounts archives with read and and write permissions. The main problem is it uses
[archivemount](https://github.com/cybernoid/archivemount) which is much slower
than [fuse-archive](https://github.com/google/fuse-archive).
It also supports very few file types compared to this plugin, and you need to
mount and unmount the archives manually.

[fuse-archive-nav.yazi](https://github.com/LucasNgTg/fuse-archive-nav.yazi) supports
mounting the following file extensions: `.zip`, `.gz`, `.bz2`, `.tar`, `.tgz`,
`.tbz2`, `.txz`, `.xz`, `.tzs`, `.zst`, `.iso`, `.rar`, `.7z`, `.cpio`, `.lz`,
`.lzma`, `.shar`, `.a`, `.ar`, `.apk`, `.jar`, `.xpi`, `.cab`.

## Requirements

1. A relatively modern (>= 0.3) version of
   [Yazi](https://github.com/sxyazi/yazi).

2. This plugin only supports Linux, and requires having
   [fuse-archive](https://github.com/google/fuse-archive) installed. It should be
   available in most Linux distributions.

## Installation

```sh
ya pkg add LucasNgTg/fuse-archive-nav
```

Modify your `~/.config/yazi/init.lua` to include:

```lua
require("fuse-archive-nav"):setup()
```

### Options

The plugin supports the following options, which can be assigned during setup:

1. `smart_enter`: If `true`, when _entering_ a file it will be _opened_, while
   directories will always be _entered_. The default value is `false`.

2. `mount_dir`: An absolute path. If set, archives will be mounted to that
   directory instead of the default one. If not set, the default directory is
   chosen by testing, in this order: `$XDG_STATE_HOME`, `$HOME/.local/state`
   and `/tmp`. `fuse-archive-nav.yazi` will append `yazi/fuse-archive` to the chosen
   directory.

> [!NOTE]
> The mount directory name remains `fuse-archive` for compatibility.

3. `mount_log`: An optional absolute path. Sets the location of the log file,
   i.e. the file containing the session's mount points. If not set, the default
   directory is chosen in the same order as `mount_dir` (`$XDG_STATE_HOME`, `/tmp`,
   `$HOME/.local/state`), appending `/yazi` to the chosen directory.

```lua
-- Example
require("fuse-archive-nav"):setup({
  smart_enter = true,
  mount_dir = "/tmp",
  mount_log = "/tmp",
})
```

### Possible Conflicts

> [!NOTE]
> Probably not an issue anymore

You may run into trouble with certain archives if `yazi.toml` has an opener
that extracts archives (the default opener defined as preset does that):

```toml
extract = [
	{ run = 'ya pub extract --list "$@"', desc = "Extract here", for = "unix" },
	{ run = 'ya pub extract --list %*',   desc = "Extract here", for = "windows" },
]
```

The plugin still works, but the UI may be confusing.
In that case, modify your `yazi.toml` to contain:

```toml
extract = [
]
```

and now _fuse-archive-nav_ will be the one mounting and showing the contents of the
archive.

## Usage

The plugin works transparently, so for the best effect, remap your navigation
keys assigned to `enter` and `leave` to the plugin. This way you will be able
to "navigate" compressed archives as if they were part of the file system.

When you _enter_ an archive, the plugin mounts it and takes you to the mounted
directory, and when you _leave_, it unmounts the archive and takes you back to
the original location of the archive.

Add this to your `~/.config/yazi/keymap.toml`:

```toml
[manager]
prepend_keymap = [
    { on   = [ "<Right>" ], run = "plugin fuse-archive-nav mount", desc = "Enter or Mount selected archive" },
    { on   = [ "<Left>" ], run = "plugin fuse-archive-nav unmount", desc = "Leave or Unmount selected archive" },
]
```

When the current file is not a supported archive type, the plugin simply calls
_enter_, and when there is nothing to unmount, it calls _leave_, so it works
transparently.

In case you run into any problems and need to unmount something manually, or
delete any temporary directories, the location of the mounts is one of the
following three in order of preference:

1. `$XDG_STATE_HOME/yazi/fuse-archive/...`
2. `$HOME/.local/state/yazi/fuse-archive/...`
3. `/tmp/yazi/fuse-archive/...`

or the directory you set in `mount_dir`, if any.
