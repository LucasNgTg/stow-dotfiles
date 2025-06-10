#!/bin/sh

# function to check current volume level
check_vol(){
  vol=$(wpctl get-volume ${vol_io})
  int_vol=$(echo ${vol:8:12} 100 | awk '{ printf "%."0"f", $1 * $2 }')
}

# function to send a notification with the current volume and a progress bar
notify_vol(){
  notify-send "Volume: ${int_vol}%" -i "${img_path}/${img_io}-${img_vol}.svg" -h int:value:${int_vol} -t 1000 -r 1
}

# function to select which image to use
choose_img(){
  if (( "${int_vol}" >= 67 )); then
    img_vol="high"
  elif (( ${int_vol} >= 33 )); then
    img_vol="medium"
  elif (( ${int_vol} >= 0 )); then
    img_vol="low"
  fi
}

img_path=~/.icons/volume

# check if the script is called with the right number of arguments
if [ $# == 2 ]; then
  # check which device to change the volume
  case $1 in
    "sink")
      vol_io="@DEFAULT_AUDIO_SINK@"
      img_io="sink"
      ;;
    "source")
      vol_io="@DEFAULT_AUDIO_SOURCE@"
      img_io="source"
      ;;
  esac

  # check whether to raise or lower the volume or to toggle mute
  case $2 in
    "up")
      sign="+"
      ;;
    "down")
      sign="-"
      ;;
    "toggle")
      $(wpctl set-mute ${vol_io} toggle)
      check_vol
      if grep -q "MUTED" <<< "$vol"; then
        $(notify-send " MUTED" -i "${img_path}/${img_io}-muted.svg" -t 1000 -r 1)
      else
        choose_img
        notify_vol
      fi
      exit
  esac
fi

$(wpctl set-mute ${vol_io} 0)
$(wpctl set-volume ${vol_io} 2%${sign} --limit 1)

check_vol
choose_img
notify_vol
