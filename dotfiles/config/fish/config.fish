if status is-interactive
    # Commands to run in interactive sessions can go here
    fastfetch

    export EDITOR=nvim
    export TERMINAL=kitty
    export PATH="$HOME/.local/bin:$PATH"
    export PATH="$HOME/.cargo/bin/:$PATH"

    alias gitsave='~/dotfiles/bin/gitSave.sh'
    alias hyprcfg='nvim ~/.config/hypr'
    alias niridots='y ~/dotfiles/.config/niri/'
    alias dots='y ~/dotfiles'
    alias hyprdots='y ~/dotfiles/.config/hypr'
    alias pa='paru'
    alias ua='update-all'

end

# yazi
function y
    set tmp (mktemp -t "yazi-cwd.XXXXXX")
    yazi $argv --cwd-file="$tmp"
    if read -z cwd <"$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
        builtin cd -- "$cwd"
    end
    rm -f -- "$tmp"
end

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

fish_add_path /home/furrociuos/.spicetify
