function cheat --description "Interactive cheat sheet browser"
    # Check dependencies
    if not command -q curl
        echo "Error: cheat requires curl to be installed" >&2
        return 1
    end
    
    if test -z "$argv"
        # Interactive mode with fzf
        if not command -q fzf
            echo "Error: Interactive mode requires fzf to be installed" >&2
            echo "Install fzf or provide a topic directly: cheat <topic>" >&2
            return 1
        end
        
        curl -s --max-time 10 cheat.sh/:list 2>/dev/null | \
            fzf --preview 'curl -s --max-time 5 cheat.sh/{}' \
                --preview-window=right:70% | \
            read -l selection
        
        if test -n "$selection"
            curl -s --max-time 10 "cheat.sh/$selection" 2>/dev/null
            or begin
                echo "Error: Failed to fetch cheat sheet for '$selection'" >&2
                return 1
            end
        end
    else
        # Direct query
        set -l query (string join '/' $argv)
        curl -s --max-time 10 "cheat.sh/$query" 2>/dev/null
        or begin
            echo "Error: Failed to fetch cheat sheet for '$query'" >&2
            return 1
        end
    end
end