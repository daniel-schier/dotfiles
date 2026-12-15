set fish_greeting

if test -x /opt/homebrew/bin/brew
    /opt/homebrew/bin/brew shellenv fish | source
    set -gx HOMEBREW_NO_ENV_HINTS 1
end

fish_add_path --path --append "$HOME/.docker/bin"
fish_add_path --path --move "$HOME/.sliplane/bin" "$HOME/go/bin" "$HOME/.local/bin"

if status is-interactive

    if test -r "$HOME/.config/fish/secrets.fish"
        source "$HOME/.config/fish/secrets.fish"
    end

    alias vi vim
end
