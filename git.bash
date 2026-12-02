#!/bin/bash

# ////////////////| Git |////////////////

alias gs='git status'

alias gd='git diff'
alias gds='git diff --stat'

alias ga='git add'
alias gaa='git add -A'

alias gc='git commit'
alias gca='git commit --amend'
alias gcm='git commit -m'
alias gcam='git commit --amend -m'
alias gcan='git commit --amend --no-edit'

alias gundo='git reset --soft HEAD~1'
alias gunstage='git reset HEAD'

alias gp='git push'
alias gpfl='git push --force-with-lease'
alias gpl='git pull'
alias gf='git fetch'
alias gfa='git fetch --all'
alias gfp='git fetch --prune'
alias gfap='git fetch --all --prune'

alias gb='git branch'
alias gba='git branch -a'
alias gco='git checkout'
alias gsw='git switch'
alias gswc='git switch -c'

alias glog='git log --oneline --graph --decorate --all'

alias gstash='git stash'
alias gpop='git stash pop'

alias gr='git remote'
alias grv='git remote -v'
alias gra='git remote add'
alias grs='git remote set-url'
alias grg='git remote get-url'
alias gru='git remote update'
alias grr='git remote remove'
alias grn='git remote rename'
alias grshow='git remote show'
alias grp='git remote prune'

# Download a specific GitHub directory
git-download-dir() {
    if [[ $# -lt 2 ]]; then
        echo "Usage: git-download-dir <repo-url> <directory> [branch]"
        return 1
    fi

    local repo="$1"
    local dir="${2%/}"
    local branch="${3:-}"
    local tmp
    local output="${dir##*/}"
    local branch_args=()

    if [[ -e "$output" ]]; then
        echo "Error: '$output' already exists."
        return 1
    fi

    if [[ -n "$branch" ]]; then
        branch_args=(-b "$branch")
    fi

    tmp=$(mktemp -d) || return 1

    if git clone "${branch_args[@]}" --depth 1 --filter=blob:none \
        --sparse "$repo" "$tmp" &&
        git -C "$tmp" sparse-checkout set -- "$dir" &&
        [[ -d "$tmp/$dir" ]] &&
        cp -a "$tmp/$dir" "$output"; then

        rm -rf "$tmp"
        echo "Successfully downloaded: $output"
    else
        rm -rf "$tmp"
        echo "Download failed."
        return 1
    fi
}

alias gdd='git-download-dir'

# ////////////////| End |////////////////
