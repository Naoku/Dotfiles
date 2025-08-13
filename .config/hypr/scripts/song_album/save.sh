last_track=$(cat ~/.config/hypr/scripts/song_album/.last_song.metadata)
track_title=$(playerctl metadata title)
arturl_string=$(playerctl metadata mpris:artUrl)


if [[ "$(playerctl metadata)" != "$last_track" && $(playerctl metadata) != "" ]]; then 
  rm -rf "$HOME/.config/hypr/scripts/song_album/image.jpeg"
  echo $(playerctl metadata) > ~/.config/hypr/scripts/song_album/.last_song.metadata
  if [[ ${arturl_string:0:4} == "http" ]]; then
    curl -s -o $HOME/.config/hypr/scripts/song_album/image.jpeg "$(playerctl metadata mpris:artUrl)"
    echo "$HOME/.config/hypr/scripts/song_album/image.jpeg"
  elif [[ ${arturl_string:0:4} == "file" ]]; then
    echo ${arturl_string:7:100} 
  else
    echo ""
  fi
elif [[ "$(playerctl metadata)" == "" ]]; then
  echo ""
fi
