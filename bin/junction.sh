#!/usr/bin/bash

if [ -z "$1" ]; then
    #region Prelude
    if ! command -v fzf &>/dev/null; then
        echo "ERROR: fzf (Fuzzy finder) : dependency not found"
    fi

    DIR=$HOME/.local/share/junction
    if ! test -d "$DIR"; then
        DIR_OLD=$DIR
        DIR=$HOME/.config/junction
        if ! test -d "$DIR"; then
            echo -e "ERROR: None of configuration directories exist. Must be one of the following (in order of priority):\n1. $DIR_OLD\n2. $DIR"
            exit 1
        fi
    fi
    #endregion
else
    DIR="$1"
    if ! test -d "$DIR"; then
        echo -e "ERROR: Can't list a non-existant directory: $DIR"
        exit 1
    fi
fi

fzf_args=(
    --header "junction.sh / $(basename "$DIR")"
    --color 'pointer:yellow,marker:yellow'
    --border rounded
    --layout reverse-list
    --margin 6
)

selected=$(ls "$DIR" | fzf "${fzf_args[@]}")
if [ -z "$selected" ]; then
    exit 0
fi

ENTRY=$DIR/$selected

if test -d "$ENTRY"; then
    # Is a directory
    "$0" "$ENTRY"
    exit 0
elif [ -x "$ENTRY" ]; then
    # Is executable
    "$ENTRY"
else
    # Let the system decide
    xdg-open "$ENTRY"
fi

exit 0
