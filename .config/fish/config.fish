if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Set the default editor
set -x EDITOR nvim

# Set the default visual editor
set -x VISUAL nvim

# Set github sshkey
set -x GIT_SSH_COMMAND "ssh -i ~/.ssh/github2_key"

function con_git
    eval (ssh-agent -c)
    ssh-add ~/.ssh/github2_key
end

# cryptage
alias decrypt "gocryptfs ~/encrypted_dir/ ~/decrypted_dir/"

alias crypt "fusermount -u ~/decrypted_dir"

starship init fish | source
