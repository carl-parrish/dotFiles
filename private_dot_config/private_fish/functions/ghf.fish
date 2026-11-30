function _ghf_pick --description 'fzf picker for tab-separated "owner/repo<TAB>description"'
    set -l copy wl-copy
    command -q pbcopy; and set copy pbcopy

    fzf --delimiter \t --with-nth 1,2 \
        --header 'enter: README (nvim) | ctrl-v: viewer | ctrl-o: w3m | ctrl-b: browser | ctrl-g: clone | ctrl-y: copy' \
        --preview 'gh repo view {1}' --preview-window 'right:60%:wrap' \
        --bind 'enter:execute(fish -c "ghf-readme {1} nvim")' \
        --bind 'ctrl-v:execute-silent(fish -c "ghf-readme {1} viewer" &)' \
        --bind 'ctrl-o:execute(w3m https://github.com/{1})' \
        --bind 'ctrl-b:execute-silent(gh repo view -w {1})' \
        --bind 'ctrl-g:become(gh repo clone {1})' \
        --bind "ctrl-y:execute-silent(echo -n {1} | $copy)"
end

function ghf --description 'Browse GitHub repos with fzf: mine | stars [-r] | search <terms>'
    set -l mode $argv[1]
    set -e argv[1]

    switch $mode
        case mine
            gh repo list --limit 1000 --json nameWithOwner,description \
                --jq '.[] | [.nameWithOwner, (.description // "")] | @tsv' | _ghf_pick

        case stars
            set -l cache ~/.cache/ghf/stars.tsv
            mkdir -p (dirname $cache)
            set -l stale (find $cache -mmin +60 2>/dev/null)
            if not test -f $cache; or test -n "$stale"; or contains -- -r $argv
                gh api --paginate user/starred \
                    --jq '.[] | [.full_name, (.description // "")] | @tsv' >$cache
            end
            _ghf_pick <$cache

        case search
            gh search repos $argv --limit 100 --json fullName,description \
                --jq '.[] | [.fullName, (.description // "")] | @tsv' | _ghf_pick

        case '*'
            echo "usage: ghf mine | stars [-r] | search <terms>" >&2
            return 1
    end
end
