last_track=$(cat ~/.config/hypr/scripts/song_album/.last_song.id)
current_track=$(playerctl metadata mpris:trackid)
track_title=$(playerctl metadata title)
arturl_string=$(playerctl metadata mpris:artUrl)


if [[ "$current_track" != "$last_track" && $current_track != "" ]]; then 
  rm -rf "~/.config/hypr/scripts/song_album/image.jpeg"
  echo $(playerctl metadata mpris:trackid) > ~/.config/hypr/scripts/song_album/.last_song.id
  if [[ ${arturl_string:0:4} == "http" ]]; then
    curl -s -o $HOME/.config/hypr/scripts/song_album/image.jpeg "$(playerctl metadata mpris:artUrl)"
    echo "/home/main/.config/hypr/scripts/song_album/image.jpeg"
  elif [[ ${arturl_string:0:4} == "file" ]]; then
    echo ""
  else
    echo ""
  fi
elif [[ "$current_track" == "" ]]; then
  echo ""
fi

#fuck my life 

#curl -s -o $HOME/.config/hypr/scripts/song_album/image.png "$(playerctl metadata mpris:artUrl)"
