source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting / disable fastfetch
function fish_greeting
    # Leave this completely empty
end

zoxide init fish | source

# Dotfiles (bare repo in ~/.cfg): config status, config add -u, config commit, config push
alias config "git --git-dir=$HOME/.cfg/ --work-tree=$HOME"

# Quick config editing
alias nhypr "nvim ~/.config/hypr/hyprland.lua"        # Hyprland (auto-reloads on save)
alias nnoct "nvim ~/.config/noctalia/config.toml"     # Noctalia shell
alias nkitty "nvim ~/.config/kitty/kitty.conf"        # terminal
alias nnvim "nvim ~/.config/nvim"                     # nvim's own config folder

# fish config: reloads itself after you close nvim
function nfish
    nvim ~/.config/fish/config.fish
    and source ~/.config/fish/config.fish
    and echo "fish config reloaded"
end

# Greeter: edit, then install it automatically if you saved a change
function ngreeter
    set -l f ~/.config/noctalia-greeter/greeter.toml
    set -l before (md5sum < $f)
    nvim $f
    if test (md5sum < $f) != "$before"
        ~/scripts/greeter-apply.sh
    else
        echo "No changes, greeter not reinstalled."
    end
end

# Play the audio of a YouTube link or "ytsearch:..." query.
# YouTube refuses (403) a fresh audio link for ~2 seconds. mpv's own retry
# waits 1s, then 3s more, so it often starts ~3s late; checking every 0.25s
# starts as soon as YouTube allows it.
function _ytaudio
    set -l info (yt-dlp -f bestaudio/best --no-playlist --print title --print urls $argv[1] 2>/dev/null)
    if test (count $info) -ne 2
        # Playlist or something yt-dlp couldn't handle alone: let mpv do it
        mpv --no-video --stream-lavf-o=reconnect=1,reconnect_on_http_error=403,reconnect_delay_max=10 --term-playing-msg="🎵 NOW PLAYING: \${media-title}" $argv[1]
        return
    end
    set -l title $info[1]
    set -l url $info[2]
    for i in (seq 40) # up to 10 seconds
        string match -q '2*' (curl -s -o /dev/null -w '%{http_code}' -r 0-0 $url); and break
        sleep 0.25
    end
    mpv --no-video --stream-lavf-o=reconnect=1,reconnect_on_http_error=403,reconnect_delay_max=10 --force-media-title=$title --term-playing-msg="🎵 NOW PLAYING: \${media-title}" $url
end

# Smart Play: Accepts either a URL or a search term
function play
    echo "🎶 Loading: $argv"
    # Check if the input contains "http"
    if string match -q "*http*" $argv
        _ytaudio "$argv"
    else
        # Use ytsearch for text queries so it actually searches YouTube
        _ytaudio "ytsearch:$argv"
    end
end

# YouTube Search: Fetch top 5 results like an API request
function ytfind
    echo "🔍 Fetching top 5 results for: $argv..."
    echo --------------------------------------
    # Use yt-dlp to scrape 5 results and format the output beautifully
    yt-dlp "ytsearch5:$argv" --print "🎵 %(title)s | 📺 %(channel)s" --print "   🔗 https://youtu.be/%(id)s" --print ""
end

# Interactive YouTube search and player
function ytplay
    if test -z "$argv"
        echo "Usage: ytplay <search terms >"
        return 1
    end

    echo "🔍 Searching YouTube for: $argv..."
    echo "========================================"

    # Grab the top 5 titles and video IDs quickly
    set -l results (yt-dlp --flat-playlist --print "🎵 %(title)s | 📺 %(channel)s###%(id)s" "ytsearch5:$argv" 2>/dev/null)

    if test (count $results) -eq 0
        echo "❌ No results found."
        return 1
    end

    set -l index 1
    set -l ids

    # Loop through and print the numbered menu
    for item in $results
        set -l parts (string split "###" $item)
        set -l title $parts[1]
        set -l id $parts[2]
        set -a ids $id

        echo "[$index] $title"
        set index (math $index + 1)
    end

    echo "========================================"
    # Ask the user for a choice
    read -P "Select a track (1-5) or q to cancel: " choice

    if test "$choice" = q -o -z "$choice"
        echo "Canceled."
        return 0
    end

    # Validate choice and play
    if test "$choice" -ge 1 -a "$choice" -le (count $ids)
        set -l chosen_id $ids[$choice]
        echo ""
        echo "🎶 Now Playing selection [$choice]..."
        _ytaudio "https://youtu.be/$chosen_id"
    else
        echo "❌ Invalid number."
    end
end
