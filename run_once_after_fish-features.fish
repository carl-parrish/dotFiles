#!/usr/bin/env fish
set -eg fish_features
if not contains -- no-query-term $fish_features
    set -Ua fish_features no-query-term
end
