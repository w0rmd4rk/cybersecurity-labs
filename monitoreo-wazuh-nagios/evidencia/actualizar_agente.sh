#!/bin/bash
# Uso: sudo actualizar_agente.sh IP_DEL_WAZUH

CONF="/var/ossec/etc/ossec.conf"
MANAGER_IP="$1"

if [ "$EUID" -ne 0 ]; then
  echo "Ejecuta con sudo"
  exit 1
fi

if [ -z "$MANAGER_IP" ]; then
  echo "Uso: sudo actualizar_agente.sh IP_DEL_WAZUH"
  echo "IP actual configurada:"
  grep -m1 "address" "$CONF"
  exit 1
fi

IP_ACTUAL=$(grep -m1 -oP '(?<=<address>)[^<]+' "$CONF")

if [ "$IP_ACTUAL" == "$MANAGER_IP" ]; then
  echo "La IP ya es $MANAGER_IP, no se cambia nada."
  exit 0
fi

cp "$CONF" "$CONF.bak"
sed -i "s|<address>.*</address>|<address>$MANAGER_IP</address>|" "$CONF"

echo "IP del manager actualizada: $IP_ACTUAL -> $MANAGER_IP"
systemctl restart wazuh-agent
sleep 2
systemctl status wazuh-agent --no-pager
