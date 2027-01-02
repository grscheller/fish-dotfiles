## Final fish configuration tweaks.
#
# Factoid: This file is NOT the initial starting point for
#          fish configuration. The files in conf.d get
#          sourced BEFORE config.fish in alphabetical order.
#
# Factoid: This file does give you the final say. Fish sources
#          configuration files in this order:
#
#              - ~/.config/fish/conf.d/*.fish
#              - /etc/fish/conf.d/*.fish
#              - Vendor conf.d
#              - /etc/fish/config.fish
#              - ~/.config/fish/config.fish
#
# Note: The file ~/.config/fish/conf.d/00-initial-environment.fish
#       plays the role that ~/.profile does in a POSIX compliant shell.
#

if status is-interactive

    # Enable vi keybindings and cursor shape
    fish_vi_key_bindings
    set -g fish_cursor_default block
    set -g fish_cursor_insert line
    set -g fish_cursor_replace_one underscore
    set -g fish_cursor_visual underscore blink

    # Set JDK_version managed Java environment
    if test "$OS_GRS" != linux_debian
        if set -q JDK_VERSION
            jdk_version $JDK_VERSION
        else
            jdk_version 21
        end
    end

end
