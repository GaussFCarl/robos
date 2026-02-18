#!/bin/bash
# ============================================================
# Script para gerar certificado SSL com Let's Encrypt
# Uso: ./setup-ssl.sh seudominio.com email@exemplo.com
# ============================================================

set -e

DOMAIN=$1
EMAIL=$2

if [ -z "$DOMAIN" ] || [ -z "$EMAIL" ]; then
    echo "Uso: $0 <dominio> <email>"
    echo "Exemplo: $0 api.meusite.com meuemail@gmail.com"
    exit 1
fi

echo ">> Gerando certificado SSL para: $DOMAIN"

# Garante que o container nginx esta rodando
docker compose up -d nginx

# Solicita certificado via certbot
docker compose run --rm certbot certonly \
    --webroot \
    --webroot-path=/var/www/certbot \
    --email "$EMAIL" \
    --agree-tos \
    --no-eff-email \
    -d "$DOMAIN"

echo ">> Certificado gerado com sucesso!"
echo ">> Agora edite proxy/nginx/conf.d/default.conf para adicionar o bloco HTTPS do seu dominio"
echo ">> Depois reinicie o nginx: docker compose restart nginx"
