# Guia rápido de Docker para rodar o J1

Como você roda o PHP pelo Docker (sem PHP instalado na máquina), use os comandos abaixo **dentro da pasta do repositório (`labs/php/projects/j1/`)**.

---

## 1. Subir o container e deixar rodando (sem `--rm`)
```powershell
docker compose up -d
```
- O `-d` (*detach*) sobe o container em segundo plano e devolve o terminal.
- Como o `compose.yaml` tem `stdin_open: true` e `tty: true`, o container fica ligado pronto para receber comandos.

## 2. Entrar no `bash` do container
```powershell
docker compose exec php bash
```
Dentro do container (`/app`), rode PHP e Composer direto, sem prefixo do Docker:
```bash
php -v
composer --version
php bin/demo.php
```
Para sair do `bash` mantendo o container ligado:
```bash
exit
```

## 3. Lista de comandos úteis do dia a dia

| Comando | Para que serve |
|---|---|
| `docker compose up -d` | Cria e inicia o container em segundo plano. |
| `docker compose up -d --build` | Reconstrói a imagem se o `Dockerfile` mudar. |
| `docker compose ps` | Mostra o status dos containers do projeto. |
| `docker compose exec php bash` | Abre um terminal interativo dentro do container. |
| `docker compose exec php php -v` | Roda um comando pontual sem entrar no `bash`. |
| `docker compose stop` | Pausa o container sem removê-lo. |
| `docker compose start` | Liga de novo o container parado com `stop`. |
| `docker compose down` | Para e remove container e rede (seus arquivos continuam salvos). |

**Fonte oficial:** [Docker Docs — Learn & Docker Compose](https://docs.docker.com/learn/)
