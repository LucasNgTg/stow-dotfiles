#!/bin/sh

check_brightness(){
  br_percent=$(brightnessctl | grep -Po "(?<=\()[0-9]*(?=%\))")
}

notify_brightness(){
  notify-send "Brightness: ${br_percent}%" -i "display-brightness-${img_lvl}-symbolic" -h int:value:${br_percent} -t 1000 -r 3 -a "brightness"
}

choose_img(){
  if (( "${br_percent}" >= 67 )); then
    img_lvl="high"
  elif (( "${br_percent}" >= 33 )); then
    img_lvl="medium"
  elif (( "${br_percent}" >= 0 )); then
    img_lvl="low"
  fi
}

check_brightness

if (( $# == 2 )); then
  case $2 in
    up)
      br_percent=$(($br_percent+$1))
      ;;
    down)
      br_percent=$(($br_percent-$1))
      ;;
  esac

  brightnessctl s $br_percent% -n
  check_brightness
  choose_img
  notify_brightness
fi
