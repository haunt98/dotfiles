#!/usr/bin/env bash

brew install \
    neovim vim \
    bash less xz curl telnet \
    git git-filter-repo tree-sitter-cli \
    fzf fd bat ripgrep git-delta eza zoxide starship sd \
    rsync rclone restic ncdu fclones f2 tlrc totp-cli \
    ffmpeg yt-dlp vips jpeg-xl exiftool handbrake \
    qpdf poppler fastfetch bottom mdcat scrcpy gnirehtet lcdf-typetools \
    uv fnm just clang-format shfmt prettier stylua sqlfluff taplo typos-cli lua-language-server \
    jq yq fx jd xan gitleaks betterleaks gh glab tbls k6

brew install --cask \
    android-platform-tools
