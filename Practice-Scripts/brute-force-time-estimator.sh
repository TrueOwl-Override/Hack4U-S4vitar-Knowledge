#!/usr/bin/env bash

# This is a script which lets us estimate the time of a brute force attack

password="${1:?Se necesita una contraseña para poder evaluar}"
speed="${2:-1000}"
length="${#password}"

has_digit=0; has_special=0; has_lower=0; has_upper=0

for (( i=0; i<$length; i++ )); do

  character="${password:$i:1}"

  if [[ "$character" =~ [a-z] ]] ; then
    has_lower=1
  elif [[ "$character" =~ [A-Z] ]]; then
    has_upper=1
  elif [[ "$character" =~ [0-9] ]]; then
    has_digit=1
  else
    has_special=1
  fi
done

character_set=$(( 26*has_lower + 26*has_upper + 10*has_digit + 32*has_special ))

combinations=$(echo "$character_set ^ $length" | bc)
secs=$(echo "$combinations / $speed" | bc)
minutes=$(echo "$secs / 60" | bc)
hours=$(echo "$minutes / 60" | bc)
days=$(echo "$hours / 24" | bc)
years=$(echo "$days / 365" | bc)

echo -e "\n[=============================]"
echo " Brute Force Attack Estimation"
echo -e "[=============================]\n"
echo "Password: ${password//?/*} (${length} Characters)"
echo "Speed: $speed"
echo "Characters_to_Evaluate: $character_set"
echo "---------------------------------------------------"
(( has_digit )) && echo "[0-9] - Has_Digit - 10 Characters"
(( has_lower )) && echo "[a-z] - Has_Lower - 26 Characters"
(( has_upper )) && echo "[A-Z] - Has_Upper - 26 Characters"
(( has_special )) && echo "Has_Digit - 32 Characters"
echo "---------------------------------------------------"
echo "Combinations: $combinations"
echo "Segundos: $secs"
echo "Minutos: $minutes"
echo "Horas: $hours"
echo "Dias: $days"
echo "Años: $years"

