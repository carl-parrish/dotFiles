function ghf-readme --description 'Open a GitHub README: ghf-readme owner/repo [nvim|viewer]'
    set -l repo $argv[1]
    set -l how nvim
    set -q argv[2]; and set how $argv[2]
    set -l dir ~/.cache/ghf/readmes
    mkdir -p $dir
    set -l file $dir/(string replace / __ $repo).md

    if not gh api repos/$repo/readme -H 'Accept: application/vnd.github.raw' >$file
        echo "No README found for $repo" >&2
        sleep 1
        return 1
    end

    switch $how
        case nvim
            nvim -R $file
        case viewer
            if set -q GHF_MD_VIEWER
                $GHF_MD_VIEWER $file
            else
                echo "Set GHF_MD_VIEWER first" >&2
                sleep 1
            end
    end
end
