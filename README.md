# Distribuidora Platform (`J1`)

Sistema de controle de **estoque e pedidos de uma distribuidora**, construído de forma incremental como projeto único de portfólio (evoluindo do núcleo em PHP puro até Laravel, API REST, MySQL, testes, autenticação, Docker e deploy).

## Stack atual (Sprint 1 — Núcleo)
- **Linguagem:** PHP 8.6 (CLI, `strict_types=1`)
- **Gerenciador de pacotes / Autoload:** Composer 2 (PSR-4)
- **Ambiente:** Docker (`labs/php/`)

## Fluxo de branches
- `main`: branch estável e pronta para release/deploy. **Nunca commite direto na `main`.**
- `develop`: branch de integração das entregas da sprint.
- `feat/*` / `chore/*`: branches curtas criadas a partir da `develop` para cada issue.

Veja o passo a passo completo em [`docs/workflow.md`](docs/workflow.md) e a especificação técnica da Sprint 1 em [`docs/spec.md`](docs/spec.md).

## Como rodar no ambiente do lab
Na pasta `labs/php/` do Backend Atlas (com o container ligado via `docker compose up -d`):

```powershell
docker compose exec php bash
cd projects/j1
php -v
```

*(Os comandos de execução da demo serão adicionados conforme as tasks da Sprint 1 forem entregues.)*

## Documentação
- [Briefing do Cliente (Contexto de Negócio)](docs/business-brief.md)
- [Especificação da Sprint 1](docs/spec.md)
- [Fluxo de trabalho e Git](docs/workflow.md)
- [Issues no GitHub](https://github.com/daniel0052/distribuidora-platform/issues)
