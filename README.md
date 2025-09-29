# Junction.sh

Simple CMD utility for quick actions. It's designed to be opened in a terminal using a system-wide shortcut

<!-- vim-markdown-toc GFM -->

* [Installation](#installation)
* [Configuration](#configuration)
    * [Example](#example)

<!-- vim-markdown-toc -->

# Installation

Dependencies: `fzf (fuzzy finder)`

Install the `junction` file into `$PATH` or call it using the full path

Run the script, it will inform if anything else needs to be done on your system.

# Configuration

**Junction.sh** works inside of one of the following directories:

```
1. $HOME/.local/share/junction/
2. $HOME/.config/junction/
```

Junction lists the directory, whenever the user picks an item:

1. If it's an executable: close junction and run it
1. If it's a directory: re-open junction inside of that directory
1. If it's anything else: uses `xdg-open`

## Example

```bash
# This is a snippet of my setup. Yes, I am using nerd emoji in file names because my file system supports it
$ tree
~/.local/share/junction/
├──   filesystem
│   └──   unpack_zip_files.sh  # Uses my unpacker program that automatically manages zip files in Downloads/
├── 󰏗  package
│   ├── 󱧘  install.sh  # adapted code from omarchy to install using yay
│   ├── 󱧗  remove.sh  # adapted code from omarchy
│   └── 󰏓  update.sh  # runs yay -Syu --noconfirm
└── 󰿂  vpn
    ├── 󱘖  connect_global.sh  # Runs wg-quick up ...
    ├── 󱘖  connect_<app specific>.sh
    ├──   disconnect_global.sh  # Runs wg-quick down ...
    └──   disconnect_<app specific>.sh
```

Example screenshot, showcasing inside of "package"

![](./docs/example.jpeg)
