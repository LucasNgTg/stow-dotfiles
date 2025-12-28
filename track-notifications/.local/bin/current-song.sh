#!/usr/bin/sh

MY_PATH="$(dirname $0)"/track-notifications.sh
playerctl metadata -p spotify,vlc,de --follow --format "{{title}},{{artist}}" | zsh $MY_PATH
