# Disable file completions for cheat command
complete -c cheat -f

# Function to get cached or fetch topics
function __cheat_get_topics
    set -l cache_file "$HOME/.cache/cheat-fish/topics"
    set -l cache_age 86400  # 24 hours in seconds
    
    # Check if cache exists and is fresh
    if test -f "$cache_file"
        set -l cache_time (path mtime "$cache_file")
        set -l current_time (date +%s)
        set -l age (math "$current_time - $cache_time")
        
        if test "$age" -lt "$cache_age"
            cat "$cache_file"
            return 0
        end
    end
    
    # Fetch fresh topics if curl is available
    if command -q curl
        set -l topics (curl -s --max-time 5 cheat.sh/:list 2>/dev/null)
        if test $status -eq 0 -a -n "$topics"
            mkdir -p (dirname "$cache_file")
            printf "%s\n" $topics > "$cache_file"
            printf "%s\n" $topics
            return 0
        end
    end
    
    # Fallback to static list if fetch fails
    printf "%s\n" python go rust javascript git vim bash docker kubernetes regex sql
end

# Dynamic completion
complete -c cheat -a '(__cheat_get_topics)' -d 'Cheat sheet topic'