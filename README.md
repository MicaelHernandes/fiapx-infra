# fiapx-infra

Infraestrutura local da FIAP X com Docker Compose: um comando sobe bancos, mensageria, storage, e-mail, observabilidade e os quatro serviços.

Documentação completa da arquitetura: repositório `fiapx-docs`.

## Pré-requisito

Os repositórios dos serviços precisam estar ao lado deste:

```text
fiapx-infra/  fiapx-web/  fiapx-video-service/  fiapx-processor-service/  fiapx-notification-service/
```

## Subir

```bash
docker compose up -d --build
```

| Serviço | URL | Credenciais |
| --- | --- | --- |
| Aplicação | http://localhost:8000 | cadastre-se, ou `docker compose exec web ./app db:seed --force` |
| Mailpit | http://localhost:8025 | — |
| Grafana | http://localhost:3000 | admin / admin |
| Prometheus | http://localhost:9090 | — |
| RabbitMQ | http://localhost:15672 | fiapx / fiapx |
| SeaweedFS filer | http://localhost:8888 | — |
| video-service | http://localhost:8080 | JWT: `cd scripts && go run ./token` |

## Conteúdo

```text
docker-compose.yml
postgres/init/            scripts de criação dos bancos e tabelas
rabbitmq/enabled_plugins  management, prometheus, shovel
seaweedfs/s3.json         credenciais do gateway S3
prometheus/               alvos de coleta
grafana/                  datasource e dashboard provisionados
scripts/replay-dlq.sh     reenvia mensagens de uma DLQ para a fila original
scripts/token             gera um JWT para chamar o video-service direto
```

## Variáveis opcionais

| Variável | Padrão | Efeito |
| --- | --- | --- |
| `PROCESSOR_REPLICAS` | `2` | Réplicas do processor |
| `PROCESSOR_CONCURRENCY` | `2` | Vídeos em paralelo por réplica |
| `VIDEO_SERVICE_JWT_SECRET` | `local-dev-video-secret` | Segredo do JWT entre web e video-service |
| `WEB_APP_KEY` | chave local | `APP_KEY` do web |

> Os segredos deste arquivo servem só para o ambiente local.

## Operação

```bash
PROCESSOR_REPLICAS=4 docker compose up -d processor-service   # escalar workers
./scripts/replay-dlq.sh notification.video-events             # reprocessar DLQ
docker compose down -v                                        # apagar tudo, inclusive dados
```
