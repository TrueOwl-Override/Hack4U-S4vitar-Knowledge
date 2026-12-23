#!/usr/bin/env bash

LHOST="${1:?You need to specify a LHOST}"
LPORT="${2:?You need to specify a LPORT}"
TIPO="${3:-bash}"
: "${SHELL_PATH:=/bin/bash}"
: "${ENCODE:=false}"

for var in ${!L@} ${!TIPO@} ${!SHELL_@} ${!ENCODE@}; do
  [[ "$var" == "LANG" || "$var" == "LINENO" || "$var" == "LOGNAME" ]] && continue
  echo "$var: ${!var}"
done

case "${TIPO,,}" in
  bash)
      payload="BASH Payload"
    ;;
  python)
      payload="PYTHON Payload"
    ;;
  php)
      payload="PHP Payload"
    ;;
  *)
      echo "INVALID PAYLOAD"
      exit 1
    ;;
esac

echo "Payload: $payload"
