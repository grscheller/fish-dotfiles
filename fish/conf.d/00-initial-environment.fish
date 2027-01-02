# Ensure a sane initial environment is set up for login shells.
#
# Note: This file plays the same role as does the
#       file ~/.profile in a POSIX compliant shell.
#
# Important: SCP connections invoke login shells and will gag
#            on extraneous output. Therefore for SCP to work
#            correctly, this file should not produce anything
#            to stdout.
#
# Factoid: COSMIC DE startup chain will invoke the user's
#          shell as a login shell at some point. That shell
#          lives until the user logs out.
#

set -q FISH_VIRGIN_PATH_GRS
or begin
    # Determine which OS fish is running on
    switch (uname -s)
        case 'MSYS*' 'MINGW*' 'CYGWIN*'
            set -gx OS_GRS windows
        case Linux
            if test -r /etc/os-release
                switch (string join ' ' '' (grep '^ID' /etc/os-release | sed 's/ID.*=//; s/"//g') '')
                    case '* debian *'
                        set -gx OS_GRS linux_debian
                    case '* rhel *' '* fedora *'
                        set -gx OS_GRS linux_redhat_untested
                    case '*'
                        set -gx OS_GRS linux_unknown_unsupported
                end
            else
                set -gx OS_GRS linux_unsupported
            end
            # nix Nix: pre-set its guard so /etc/fish/conf.d/nix.fish does nothing
            test -d /nix; and set -gx __ETC_PROFILE_NIX_SOURCED 1
        case Darwin
            set -gx OS_GRS darwin_unsupported
        case FreeBSD
            set -gx OS_GRS freebsd_unsupported
        case OpenBSD
            set -gx OS_GRS openbsd_unsupported
        case NetBSD
            set -gx OS_GRS netbsd_unsupported
        case DragonFly
            set -gx OS_GRS dragonflybsd_unsupported
        case '*'
            set -gx OS_GRS unknown_unsupported
    end

    set -gx FISH_VIRGIN_PATH_GRS $PATH

    # Set locale
    set -gx LANG en_US.utf8

    # Path to dotfile GitHub repo - set to defaults
    set -gx DOTFILE_GIT_REPOS ~/devel/dotfiles
    set -gx BASH_DOTFILES_GIT_REPO $DOTFILE_GIT_REPOS/bash-dotfiles
    set -gx FISH_DOTFILES_GIT_REPO $DOTFILE_GIT_REPOS/fish-dotfiles
    set -gx MISC_DOTFILES_GIT_REPO $DOTFILE_GIT_REPOS/misc-dotfiles
    set -gx NVIM_DOTFILES_GIT_REPO $DOTFILE_GIT_REPOS/nvim-dotfiles

    # Set up paging
    set -gx EDITOR nvim
    set -gx VISUAL nvim
    set -gx SUDO_EDITOR /usr/bin/nvim
    set -gx PAGER 'nvim -R'
    set -gx MANPAGER 'nvim +Man!'
    set -gx DIFFPROG 'nvim -d'

    # Configure JDK & Scala
    test -d ~/.local/share/coursier/bin
    and set -p PATH ~/.local/share/coursier/bin
    jdk_version 25

    # Haskell locations used by Stack and Cabal
    set -p PATH ~/.local/bin ~/.cabal/bin

    # Rust toolchain
    test -e ~/.cargo/bin
    and set -p PATH ~/.cargo/bin

    # Zig toolchain
    test -L ~/devel/zig_nightly/current
    and set -p PATH ~/devel/zig_nightly/current

    # Python configuration
    set -gx PIP_REQUIRE_VIRTUALENV true
    set -gx MYPY_CACHE_DIR ~/.cache/mypy
    set -gx RUFF_CACHE_DIR ~/.cache/ruff
    set -gx CUDA_HOME /usr/local/cuda-13.0
    set -p PATH ~/.local/bin $CUDA_HOME/bin

    # Mason's bin directory
    test -d ~/.local/share/nvim/mason/bin
    and set -p PATH ~/.local/share/nvim/mason/bin

    # For Windows, locations for git, nvim and openssh
    set -l prog_files '/c/Program Files'
    test -d "$prog_files"
    and begin
        set -l git_path $prog_files/Git/cmd
        set -l nvim_path $prog_files/Neovim/bin
        set -l win_openssh_path /c/Windows/System32/OpenSSH
        test -e "$git_path/git.exe"
        and set -a PATH $git_path
        test -e "$nvim_path/nvim.exe"
        and set -a PATH $nvim_path
        test -e "$win_openssh_path/ssh.exe"
        and set -p PATH $win_openssh_path
    end

    # Add ~/bin at end of PATH
    set -a PATH ~/bin

    # Cleanup PATH: remove duplicate & nonexistent entries, resolve symlinks
    set PATH (pathtrim $PATH)

end
