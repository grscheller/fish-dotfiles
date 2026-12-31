# Share one ssh-agent between all WSL sessions
#
# On Pop!OS the desktop session provides an agent, and Windows has an
# ssh-agent service. WSL has neither, so start one here if needed.
#
# Pairs with "AddKeysToAgent yes" in ~/.ssh/config, which hands a key
# to the agent the first time its passphrase is typed.
#
# Note: Not using keychain since it sets universal variables.

if set -q WSL_DISTRO_NAME; and status is-interactive
    set -gx SSH_AUTH_SOCK ~/.ssh/agent.sock

    # Status 2 means no agent is answering on that socket. It may be
    # left over from before WSL was last shut down.
    ssh-add -l &>/dev/null
    if test $status -eq 2
        rm -f $SSH_AUTH_SOCK
        ssh-agent -a $SSH_AUTH_SOCK >/dev/null
    end
end
