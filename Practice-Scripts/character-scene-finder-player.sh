#!/usr/bin/env bash

ok() { echo "[+] $*" ; }
die() { echo "[!] $*"; exit 1  ; }

mod_find(){
  local name types filename scene_name

  declare -A scene_times

  name="${1:?Se necesita especificar un personaje}"
  filename="${2:?Se necesita un archivo}"

  while IFS= read line; do
    if [[ "${line,,}" == *${name,,}* ]]; then
      scene_name="${line##*\/}"
      scene_name="${scene_name%\.mp4}"
      scene_name="${scene_name%%_*}"
      all_scenes+="$scene_name,"
    fi
  done < "$filename"

  IFS="," read -ra scenes <<< $all_scenes

  for scene_line in ${scenes[@]}; do
    ((scene_times[$scene_line]++))
  done

  for scene in "${!scene_times[@]}"; do
    ok "$scene: ${scene_times[$scene]}"
  done
}

mod_execute(){

  name="${1:?Se necesita especificar un personaje}"
  filename="${2:?Se necesita un archivo}"
  type="${3:?Se necesita un tipo de evento}"

  while IFS= read line; do 
    if [[ "${line,,}" == *${name,,}* ]] && [[ "${line,,}" =~ .*${type,,}[^\/]+ ]]; then
      : ${AMOUNT:=0}
      ((AMOUNT++))
      files_to_execute+="$line,"
    fi
  done < $filename

  IFS="," read -ra files <<< "$files_to_execute"

  tput civis
  for file in "${files[@]}"; do
    ((AMOUNT--))
    echo "Playing: [${file##*/}] - [Amount Left: $AMOUNT]..."
    sleep 2
    mpv --vo=tct --really-quiet "$file"
  done
  tput cnorm
}

module="$1"
shift

case "$module" in
  find) mod_find "$@" ;;
  execute) mod_execute "$@" ;;
  *) die "Module Not Found";;
esac
