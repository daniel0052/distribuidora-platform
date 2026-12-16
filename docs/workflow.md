# Fluxo de Trabalho (Git & GitHub Issues)

Este projeto segue fluxo profissional de desenvolvimento: **`main` limpa para deploy** e desenvolvimento por **issues + branches + Pull Requests**.

---

## 1. Estrutura de branches
- `main`: código estável pronto para produção/release. Recebe apenas merges da `develop` quando uma sprint/marco fecha.
- `develop`: branch principal de desenvolvimento onde as tasks da sprint são integradas.
- `feat/<nome>` ou `chore/<nome>`: branch curta de uma única issue, criada sempre a partir da `develop`.

## 2. Passo a passo para cada task (Issue)

1. **Escolha a próxima issue aberta no GitHub** (em ordem: Task 01 → Task 05) ou liste pelo terminal:
   ```bash
   gh issue list
   ```
2. **Garanta que você está na `develop` atualizada:**
   ```bash
   git checkout develop
   git pull origin develop
   ```
3. **Crie uma branch para a task:**
   ```bash
   git checkout -b feat/task-02-product-entity
   ```
4. **Implemente na mão** seguindo os critérios de aceite da issue e a [`docs/spec.md`](spec.md).
   - Travou? Pergunte ao tutor no Backend Atlas (se precisar, fazemos um micro-exercício antes de voltar).
5. **Faça commits pequenos no padrão Conventional Commits:**
   - `chore: ...` (configuração, composer, gitignore)
   - `feat: ...` (nova funcionalidade ou classe)
   - `fix: ...` (correção de bug)
   - `docs: ...` (documentação)
   ```bash
   git add <arquivos>
   git commit -m "feat: implementar entidade Product com regras de estoque"
   ```
6. **Suba a branch e abra um Pull Request para a `develop`:**
   ```bash
   git push -u origin feat/task-02-product-entity
   gh pr create --base develop --fill
   ```
7. **Peça Code Review ao Sênior (`/tutor php`)** antes de dar merge na `develop`.
8. Ao final da sprint, quando todas as tasks estiverem revisadas na `develop`, abrimos um PR da `develop` para a `main`.

## 3. Referência oficial
- [Pro Git (2ª edição, PT-BR) — cap. 2 e 3](https://git-scm.com/book/pt-br/v2)
- [Git — documentação de referência](https://git-scm.com/docs)
