# Reverse Proxy - Nginx + Docker

## Estrutura

```
proxy/
├── docker-compose.yml          # Nginx + Certbot
├── nginx/
│   ├── nginx.conf              # Config principal
│   ├── conf.d/
│   │   └── default.conf        # Sites/servicos (edite aqui)
│   └── ssl/                    # Certificados SSL (gerados automaticamente)
├── scripts/
│   ├── setup-ssl.sh            # Gerar certificado SSL
│   └── duckdns-update.sh       # Atualizar DDNS
└── .env.example                # Variaveis de ambiente
```

## Inicio rapido

### 1. Subir o proxy

```bash
cd proxy
docker compose up -d
```

Teste: `curl http://localhost` deve retornar `{"status":"ok"}`

### 2. (Opcional) Configurar dominio gratuito

1. Va em https://www.duckdns.org e crie uma conta
2. Crie um subdominio (ex: `meuprojeto.duckdns.org`)
3. Edite `scripts/duckdns-update.sh` com seu token
4. Adicione ao crontab: `*/5 * * * * /caminho/duckdns-update.sh`

### 3. (Opcional) SSL com Let's Encrypt

```bash
chmod +x scripts/setup-ssl.sh
./scripts/setup-ssl.sh meuprojeto.duckdns.org seuemail@gmail.com
```

### 4. Adicionar servicos

Edite `nginx/conf.d/default.conf` - ha exemplos comentados para:
- API Go (porta 8080)
- App Python Flask/FastAPI (porta 5000)

Depois de editar: `docker compose restart nginx`

## Acesso via Tailscale (sem dominio)

Se o objetivo e acessar apenas voce de qualquer lugar, o Tailscale ja instalado
resolve isso sem precisar de proxy. Acesse pelo IP do Tailscale:

```bash
# Ver seu IP Tailscale
tailscale ip -4

# Acessar de outro dispositivo na sua rede Tailscale
curl http://100.x.x.x:8080
```

## Expor para internet publica

Para acesso publico voce precisa de:
1. **Dominio** (DuckDNS gratuito ou proprio)
2. **Porta 80/443 aberta** no roteador (port forwarding)
3. **Certificado SSL** (Let's Encrypt gratuito)

## Comandos uteis

```bash
# Ver logs do nginx
docker compose logs -f nginx

# Recarregar config sem downtime
docker compose exec nginx nginx -s reload

# Testar config antes de aplicar
docker compose exec nginx nginx -t

# Renovar certificado SSL
docker compose run --rm certbot renew
```
