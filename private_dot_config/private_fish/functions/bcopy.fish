function bcopy --description "Copy file contents to clipboard using bat (osc52/pbcopy/wl-copy/xsel/xclip)"
    if test (count $argv) -eq 0
        echo "Usage: bcopy <file_path>"
        return 1
    end

    set -l clip_cmd
    if set -q SSH_CONNECTION; or set -q SSH_CLIENT; or set -q SSH_TTY
        type -q osc52; and set clip_cmd osc52 copy
    end

    if test (count $clip_cmd) -eq 0
        if test (uname) = Darwin; and type -q pbcopy
            set clip_cmd pbcopy
        else if set -q WAYLAND_DISPLAY; and type -q wl-copy
            set clip_cmd wl-copy
        else if set -q DISPLAY; and type -q xsel
            set clip_cmd xsel --clipboard --input
        else if set -q DISPLAY; and type -q xclip
            set clip_cmd xclip -selection clipboard
        else if type -q osc52
            set clip_cmd osc52 copy
        else
            echo "bcopy: no supported clipboard tool found" >&2
            return 1
        end
    end

    bat -p --paging=never $argv | $clip_cmd
end
