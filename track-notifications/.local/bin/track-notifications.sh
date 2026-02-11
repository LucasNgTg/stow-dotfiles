#!/usr/bin/sh

ART_PATH=$(dirname $0)/art.png
ART_URL_PATH=$(dirname $0)/art_url

while read line
do
  activePlayer=$(playerctl metadata --format "{{playerName}}")

  artUrl="$(playerctl metadata -p ${activePlayer} mpris:artUrl)"
  IFS="," read -rA line_arr <<< $line

  if [[ $line_arr[1] != "Advertisement" ]]; then

    if [[ $artUrl != $(cat $ART_URL_PATH) ]]; then
      if [[ $artUrl =~ ^http.*  ]]; then
        echo "Downloading from web"
        wget $artUrl -O $ART_PATH --quiet
      elif [[ -f $artUrl ]]; then
        echo "Copying from local"
        cp "$(echo $artUrl | sed -e "s.file://..")" $ART_PATH
      fi
      echo $artUrl > $ART_URL_PATH
    fi

    if [[ -n $(cat $ART_URL_PATH) ]]; then
      notify-send $line_arr[1] $line_arr[2] -i $ART_PATH -t 5000 -r 2 -a "track-notification"
    else
      notify-send $line_arr[1] $line_arr[2] -t 5000 -r 2 -a "track-notification"
    fi

  fi
done
