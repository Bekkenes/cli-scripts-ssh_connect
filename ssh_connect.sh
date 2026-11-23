#!/bin/bash
# Interactive picker for the hosts in your SSH config.

config="${SSH_CONFIG:-$HOME/.ssh/config}"

if [ ! -r "$config" ]; then
    echo "Cannot read $config"
    exit 1
fi

# Collect every alias on "Host" lines (also indented ones and lines with several
# aliases), plus files pulled in with "Include". Skip wildcard and negated patterns.
collect_hosts() {
    local file="$1" inc pattern
    [ -r "$file" ] || return
    while read -r key rest; do
        case "${key,,}" in
            host)
                for pattern in $rest; do
                    case "$pattern" in
                        *'*'* | *'?'* | '!'*) ;;
                        *) echo "$pattern" ;;
                    esac
                done
                ;;
            include)
                for inc in $rest; do
                    case "$inc" in
                        /* | '~'*) ;;
                        *) inc="$HOME/.ssh/$inc" ;;
                    esac
                    inc="${inc/#\~/$HOME}"
                    for f in $inc; do collect_hosts "$f"; done
                done
                ;;
        esac
    done < "$file"
}

mapfile -t hosts < <(collect_hosts "$config" | awk '!seen[$0]++')

if [ "${#hosts[@]}" -eq 0 ]; then
    echo "No hosts found in $config"
    exit 1
fi

PS3="Select a server to connect: "
select host in "${hosts[@]}"; do
    if [ -n "$host" ]; then
        echo "Connecting to $host..."
        exec ssh "$host"
    else
        echo "Invalid selection."
    fi
done
