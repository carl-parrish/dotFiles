function gh-radar --description "Fuzzy-search GitHub repos and preview READMEs"
    set -l query (string join " " $argv)
    if test -z "$query"
        set query "helix neovim language:Lua"
    end

    gh search repos "$query" --sort updated --limit 40 \
        --json fullName,stargazersCount,updatedAt,description,url \
        --jq '.[] | "\(.fullName)\t★ \(.stargazersCount)\t\(.updatedAt[0:10])\t\(.description // "No description")"' \
    | fzf --delimiter='\t' \
          --with-nth=1,2,3,4 \
          --preview 'gh repo view {1} | bat --style=plain --color=always -l markdown' \
          --preview-window='right:60%:wrap' \
          --bind 'enter:execute(gh repo view --web {1})' \
          --bind 'ctrl-s:execute-silent(gh api -X PUT /user/starred/{1})+change-prompt(★ Starred > )'
end
