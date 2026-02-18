#!/bin/bash
# ============================================================
# Script para atualizar IP no DuckDNS (DDNS gratuito)
# Registre-se em https://www.duckdns.org e pegue seu token
#
# Para rodar automaticamente, adicione ao crontab:
#   crontab -e
#   */5 * * * * /caminho/para/duckdns-update.sh >> /var/log/duckdns.log 2>&1
# ============================================================

# CONFIGURE AQUI
DUCKDNS_DOMAIN="seusubdominio"   # ex: meuprojeto (sera meuprojeto.duckdns.org)
DUCKDNS_TOKEN="seu-token-aqui"

if [ "$DUCKDNS_TOKEN" = "seu-token-aqui" ]; then
    echo "ERRO: Configure DUCKDNS_DOMAIN e DUCKDNS_TOKEN antes de executar"
    exit 1
fi

RESPONSE=$(curl -s "https://www.duckdns.org/update?domains=${DUCKDNS_DOMAIN}&token=${DUCKDNS_TOKEN}&ip=")

echo "$(date): DuckDNS update para ${DUCKDNS_DOMAIN}.duckdns.org - Resposta: ${RESPONSE}"
