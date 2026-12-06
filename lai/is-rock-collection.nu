#!/usr/bin/env -S nu --no-std-lib -n

niri msg -j windows
| from json
| where is_focused == true
| where app_id == firefox or app_id == com.discord.libdiscord
| where title like 'Discord'
| where title has ' | The Rock Collection'
| is-not-empty
| if not $in { exit 1 }
