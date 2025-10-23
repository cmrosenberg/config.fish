# Silence the greeting - fish is our friend, but we have work to do
set fish_greeting


/opt/homebrew/bin/brew shellenv | source
if status is-interactive
    # Commands to run in interactive sessions can go here
end


[ -f /opt/homebrew/share/autojump/autojump.fish ]; and source /opt/homebrew/share/autojump/autojump.fish

if test -G ~/.config/fish/config.fish.local
    source ~/.config/fish/config.fish.local
end

if type -q nvim
    set -x EDITOR nvim
    alias vim=nvim
end

function proto
        mkdir -p $HOME/protocol
        $EDITOR $HOME/protocol/(date "+%Y-%m-%d").md
end

source (brew --prefix asdf)/libexec/asdf.fish


# Define a generic clipboard function that's system-agnostic
if type -q pbcopy
    function toClipboard
        pbcopy
    end
else if type -q xsel
    function toClipboard
        xsel --clipboard --input
    end
else if type -q xclip
    function toClipboard
        xclip -selection clipboard
    end
else if type -q wl-copy
    function toClipboard
        wl-copy
    end
end

function jr
        cd (git rev-parse --show-toplevel)
end

function gpo
        git push origin (git branch --show-current)
end

function gpof
        git push origin (git branch --show-current) --force-with-lease
end


function gs
        git status --untracked-files=no
end

function gsu
        git status
end

if type -q fzf
    function gau
        git log --pretty="%an <%ae>" | sort -u | fzf | tr -d '\n' | toClipboard
    end
end

# Thanks to Odin Standal for sharing this with me
if type -q jq
    function jwt-decode
        echo -n $argv | jq -R 'split(".") ".[0.2] | map(@base64d) | map(fromjson)'
    end
end

if type -q bat
    export MANPAGER="sh -c 'col -bx | bat -l man -p'"
end

if type -q osascript
    function poweroff
        osascript -e 'tell app "System Events" to shut down'
    end
    function restart
        osascript -e 'tell app "System Events" to restart'
    end
end

set -x LANG "en_US.UTF-8"

set -x LC_CTYPE "en_US.UTF-8"
set -x LC_COLLATE "en_US.UTF-8"
set -x LC_MESSAGES "en_US.UTF-8"
set -x LC_MONETARY "en_US.UTF-8"
set -x LC_NUMERIC "en_US.UTF-8"
set -x LC_TIME "en_US.UTF-8"
set -x LC_ALL "en_US.UTF-8"
