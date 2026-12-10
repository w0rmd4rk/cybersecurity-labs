#!/bin/bash
echo "=== IP(s) de este servidor Wazuh ==="
ip -4 -o addr show | awk '{print $2, $4}' | grep -v "lo "
echo ""
echo "=== Estado de agentes conectados ==="
/var/ossec/bin/agent_control -l
