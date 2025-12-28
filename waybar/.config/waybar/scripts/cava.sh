#! /bin/bash

bar="▁▂▃▄▅▆▇█"
dict="s/;//g;"
nr_bars=10

# creating "dictionary" to replace char with bar
i=0
while [ $i -lt ${#bar} ]
do
  dict="${dict}s/$i/${bar:$i:1}/g;"
  i=$((i=i+1))
done

bar_val_str=""
for j in $(seq 1 $nr_bars); do
  bar_val_str=$bar_val_str"0;"
done

# write cava config
config_file="/tmp/waybar_cava_config"
echo "
[general]
bars = $nr_bars
sleep_timer = 5
sensitivity = 150

[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 7
" > $config_file

default_frames=200
frames=0
# read stdout from cava
cava -p $config_file | while read -r line; do
  if [[ $line == $bar_val_str && $frames -gt 0 ]]; then
    frames=$((frames=frames-1))
  elif [[ $line != $bar_val_str && $frames != $default_frames ]]; then
    frames=$default_frames
  fi

  if [[ $frames == 0 ]]; then
    echo ""
  else
    echo $line | sed $dict
  fi
done
