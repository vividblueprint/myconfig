#!/bin/bash

# ////////////////| System |////////////////

alias open='xdg-open'
alias update='sudo apt update'
alias upgrade='sudo apt upgrade'

#!/bin/bash

setup_symlinks() {
    local drive="$LOCALDISK2"
    local base="$drive/shamim-pc"

    if ! mountpoint -q "$drive"; then
        echo "❌ Disk 2 is not mounted!"
        return 1
    fi

    make_link() {
        local target="$1"
        local link="$2"

        if [[ ! -d "$target" ]]; then
            echo "⚠️ Target missing: $target"
            return 1
        fi

        if [[ -L "$link" ]]; then
            ln -sfnT "$target" "$link" || return 1

        elif [[ -e "$link" ]]; then
            if [[ -e "$link.backup" || -L "$link.backup" ]]; then
                echo "⚠️ Backup already exists: $link.backup"
                return 1
            fi

            mv "$link" "$link.backup" || return 1

            if ! ln -s "$target" "$link"; then
                mv "$link.backup" "$link"
                return 1
            fi

        else
            ln -s "$target" "$link" || return 1
        fi

        echo "✅ $link -> $target"
    }

    mkdir -p "$HOME/.cache"

    # Personal directories
    for name in Desktop Documents Downloads Music Pictures Videos playground; do
        make_link "$base/$name" "$HOME/$name"
    done

    # Application caches
    for name in uv ov pip vscode-cpptools codex-runtimes; do
        make_link "$base/.config/$name" "$HOME/.cache/$name"
    done

    echo "Finished setting up symbolic links."
}

reset_user_dirs() {
    xdg-user-dirs-update --set DESKTOP "$HOME/Desktop"
    xdg-user-dirs-update --set DOCUMENTS "$HOME/Documents"
    xdg-user-dirs-update --set DOWNLOAD "$HOME/Downloads"
    xdg-user-dirs-update --set PICTURES "$HOME/Pictures"
    xdg-user-dirs-update --set MUSIC "$HOME/Music"
    xdg-user-dirs-update --set VIDEOS "$HOME/Videos"

    echo "Default user directories restored."
}

alias symlink-setup='setup_symlinks'
alias symlink-list='find "$HOME" -maxdepth 2 -type l -printf "%p -> %l\n"'
alias fix-desktop='xdg-user-dirs-update --set DESKTOP "$HOME/Desktop"'
alias fix-user-dirs='reset_user_dirs'

# ////////////////| End |////////////////
