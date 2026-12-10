#!/bin/bash
# Ejecutar en el servidor Wazuh con: sudo bash aplicar_reglas.sh
ARCHIVO="/var/ossec/etc/rules/local_rules.xml"

if [ "$EUID" -ne 0 ]; then
  echo "Ejecuta con sudo"; exit 1
fi

if grep -q 'id="110101"' "$ARCHIVO"; then
  echo "Las reglas personalizadas ya existen en $ARCHIVO. No se agrega nada."
  exit 0
fi

cp "$ARCHIVO" "$ARCHIVO.bak"

cat >> "$ARCHIVO" << 'EOF_REGLAS'

<group name="ssh_custom, brute_force,">

  <!-- 1. DETECCIÓN BASE: Fallo de SSH en Servidor Núcleo (Admin) -->
  <rule id="110101" level="5">
    <if_sid>5710, 5760</if_sid>
    <description>SSH: Intento de acceso SSH fallido para el usuario $(dstuser) desde $(srcip).</description>
    <group>authentication_failed,ssh_failed,</group>
    <mitre>
      <id>T1078</id>
      <id>T1110</id>
    </mitre>
  </rule>

  <!-- 3. CORRELACIÓN: Fuerza Bruta contra el Núcleo (SSH Admin) -->
  <rule id="110103" level="12" frequency="5" timeframe="60">
    <if_matched_sid>110101</if_matched_sid>
    <same_srcip />
    <description>ALERTA CRÍTICA: Ataque de fuerza bruta SSH contra el Núcleo desde $(srcip).</description>
    <group>authentication_failures,brute_force_attack,</group>
    <mitre>
      <id>T1110.001</id>
    </mitre>
  </rule>

</group>
EOF_REGLAS

echo "Validando sintaxis..."
if /var/ossec/bin/wazuh-analysisd -t; then
  systemctl restart wazuh-manager
  echo "Reglas aplicadas y manager reiniciado."
else
  echo "Error de sintaxis. Restaurando respaldo."
  cp "$ARCHIVO.bak" "$ARCHIVO"
  exit 1
fi
