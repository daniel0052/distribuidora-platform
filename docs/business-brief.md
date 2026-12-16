# Briefing do Cliente — Distribuidora Vale Sul (Fictícia)

> Este documento é o **Discovery / Briefing de Negócio** (a conversa do PO/Tech Lead com o cliente) para você entender **por que** as regras técnicas de [`spec.md`](spec.md) existem antes de escrever código.

---

## 1. O que é uma distribuidora na prática?
Diferente de uma loja de varejo comum (que vende 1 unidade por vez no balcão), uma **distribuidora** compra em grande quantidade de fábricas e revende em lotes/caixas para mercados, padarias e restaurantes.

O coração do negócio gira em torno de **3 momentos**:
1. **Entrada de mercadoria:** chega caminhão do fornecedor → a equipe confere e soma no estoque.
2. **Venda (Pedido):** um mercado faz um pedido de vários itens (ex.: 20 caixas de café + 10 fardos de açúcar) → o sistema confere se tem tudo no galpão e dá baixa no estoque.
3. **Reposição:** se algum produto ficar abaixo do estoque mínimo de segurança, o comprador precisa receber um alerta antes de faltar mercadoria para os clientes.

---

## 2. O que o cliente falou na reunião (Dores reais)

> **Dono da distribuidora (Seu Marcos):**
> *"Hoje a gente controla tudo em planilha e no WhatsApp. Toda semana dá problema e eu perco dinheiro por 4 motivos:*
>
> *1. **Venda fantasma (estoque negativo):** o vendedor fecha um pedido de 50 caixas de óleo, mas no galpão só tinha 30. Quando vai carregar o caminhão, não tem mercadoria e eu fico queimado com o mercado.*
>
> *2. **Pedido cortado pela metade:** ontem um cliente pediu Café e Açúcar. O sistema baixou o Café do estoque, mas na hora do Açúcar viu que não tinha saldo e deu erro. Ficou o Café sumido do estoque para um pedido que nem foi fechado!*
>
> *3. **Erro de centavos no fechamento:** na planilha antiga tinha soma quebrada de centavos (R$ 19,90 × 300 unidades dava diferença no fim do mês por arredondamento).*
>
> *4. **Falta de aviso de reposição:** eu só descubro que acabou o sal quando o vendedor tenta vender e já zerou. Se o estoque bater o mínimo combinado, eu preciso ver um alerta na hora."*

---

## 3. Traduzindo a fala do cliente para Histórias de Usuário e Código

| Fala do cliente (Dor) | Regra de negócio no código (`docs/spec.md`) |
|---|---|
| *"Não pode vender sem ter no galpão"* | `Product::removeStock()` bloqueia retirada se `$quantity > $stock` e não aceita estoque negativo. |
| *"Não pode baixar um item e falhar no outro"* | `OrderService` valida o saldo de **todos** os itens do pedido *antes* de dar baixa em qualquer produto. |
| *"Pedido sem produto ou cancelar duas vezes não faz sentido"* | `Order` começa como `OrderStatus::Pending`, só confirma com itens e não cancela duas vezes. |
| *"Não quero diferença de centavos no fim do mês"* | Preços e totais são guardados como **inteiros em centavos** (`priceInCents`, `totalInCents`), nunca `float`. |
| *"Preciso saber o que está acabando"* | `Product::isLowStock()` (`stock <= minStock`) e listagem de alertas no `OrderService`. |

---

## 4. Visão de futuro (como esse mesmo problema cresce)
- **Agora (Sprint 1 — PHP puro CLI):** garantimos que as regras acima funcionam em memória no terminal, sem depender de framework ou banco.
- **Próximas etapas do J1:** expor isso via HTTP + MySQL + Laravel + tela em React + login + Docker + deploy.
- **Pleno e Sênior (`P1` e `S1`):** pagamentos assíncronos, filas para não travar pedidos simultâneos de dois vendedores ao mesmo tempo, cache de catálogo, AWS e observabilidade.
