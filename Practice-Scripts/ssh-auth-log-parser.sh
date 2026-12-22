#!/usr/bin/env bash

echo -e "\n================================"
echo " Auth Parser LOG ( Bash Puro )"
echo -e "================================\n"

declare -A ip_count
declare -A user_count

failed=0; accepted=0; total=0

while IFS= read -r linea; do

  hora="${linea:7:8}"
  ip="${linea#*from }"; ip="${ip% port*}"
  port="${linea#*port }"; port="${port% ssh2}"

  if [[ "$linea" == *"Failed password"* ]]; then
    ((failed++)); ((total++))
    user="${linea#*for }"; user="${user% from*}"; user=${user#invalid user }
    echo -e "[$hora]\t-\tFailed\t\t-\t$user@$ip:$port"
    ip_count[$ip]=$(( ${ip_count[$ip]:-0} + 1 ))
    user_count[$user]=$(( ${user_count[$user]:-0} + 1 ))
  elif [[ "$linea" == *"Accepted password"* ]]; then 
    ((accepted++)); ((total++))
    user="${linea#*for }"; user="${user% from*}"
    echo -e "[$hora]\t-\tOk\t\t-\t$user@$ip:$port"
  fi

done < sample.log

echo -e "\n--- Summary ---\n"
echo "Total Credentials: $total"
echo "Accepted Credentials: $accepted"
echo -e "Failed Credentials: $failed\n"
echo -e "--- USER AND IP Failed Attempts ---\n"
for ip in ${!ip_count[@]}; do echo "$ip - ${ip_count[$ip]}" ; done
echo
for user in ${!user_count[@]}; do echo "$user - ${user_count[$user]}"; done 
