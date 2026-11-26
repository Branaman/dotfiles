if status is-interactive
# Commands to run in interactive sessions can go here
end
# Auto-start ssh-agent on login
if test -z "$SSH_AUTH_SOCK"
    eval (ssh-agent -c)
    echo "ssh-agent started"
end

# Auto-add key if not already loaded
if ! ssh-add -l | grep -q "codeberg_id"
    echo "Adding SSH key..."
    # You may want to prompt for passphrase here if needed
    ssh-add ~/.ssh/codeberg_id 2>/dev/null || true
end
