if status is-interactive
    and command -sq starship
    starship init fish | source
end
