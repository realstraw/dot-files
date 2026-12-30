My Config Files
===============

**Note**: these dot files does not include vimrc or gvimrc, vim configs are in a
separate repo here: https://github.com/realstraw/dotvim

Install
-------

Uses [GNU Stow](https://www.gnu.org/software/stow/) to manage symlinks.

    cd dotfiles
    make install

To uninstall:

    make clean

If upgrading from an older version (before Stow-managed bin scripts), run
`make migrate` first (or just `make install`, which runs it automatically).

Themes
------

`theme` lists the themes and `theme <name>` switches Ghostty, tmux, borders,
Neovim (via the dot-nvim repo) and aerc together. The choice is the symlink
`~/.config/theme/current`, which is not tracked here.

To add one, copy `theme/dot-config/theme/themes/nord`, edit each file, and run
`make link`. Each file maps the theme to that app's own light/dark pair.

`nord` is the fallback for a missing `current` link or a file a theme leaves
out, so don't rename or remove it. tmux loads it before every theme, so a theme's
`tmux.conf` only needs what differs.

Prerequisites
-------------

- [GNU Stow](https://www.gnu.org/software/stow/)
- figlet
- rbenv

Other
-----

FoxyProxy settings are located in `other` folder, need to manually import the
settings.
