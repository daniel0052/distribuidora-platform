# Especificação — Sprint 1 (Núcleo em PHP puro CLI)

## 1. Objetivo
Construir o núcleo de domínio do sistema de **Estoque e Pedidos da Distribuidora** em PHP 8.6 puro rodando no terminal, sem framework e sem banco de dados nesta fase, garantindo tipagem estrita, regras de negócio isoladas em classes e carregamento via autoload PSR-4.

## 2. Escopo da Sprint 1
### Dentro do escopo
- Setup do projeto com Composer (`App\` → `src/`).
- Entidade `Product` com controle de entrada, saída e alerta de estoque mínimo.
- Enum `OrderStatus` e entidade `Order` com itens e cálculo de total.
- Serviço `OrderService` para confirmar pedidos, baixar estoque e listar alertas.
- Script CLI de demonstração (`bin/demo.php`) exercitando cenário de sucesso e cenário de erro com `try`/`catch`.

### Fora do escopo (entra nas próximas etapas)
- Rotas HTTP / JSON (Etapa 2).
- Persistência em MySQL / PDO (Etapa 3).
- Framework Laravel e Migrations (Etapa 4).
- Suíte PHPUnit automatizada (Etapa 5).

## 3. Regras de negócio e invariantes

### 3.1 `App\Domain\Product`
- Campos: `id` (`int`), `name` (`string`), `priceInCents` (`int`), `stock` (`int`), `minStock` (`int`).
- Dinheiro sempre representado em **centavos** (`int`) para evitar imprecisão de ponto flutuante.
- **Invariantes:**
  - `name` não pode ser vazio.
  - `priceInCents` não pode ser negativo (`< 0`).
  - `stock` e `minStock` não podem ser negativos (`< 0`).
  - `addStock(int $quantity)` e `removeStock(int $quantity)` devem recusar quantidades `<= 0`.
  - `removeStock(int $quantity)` deve recusar se `$quantity > $stock` (sem deixar estoque negativo).
  - `isLowStock(): bool` retorna `true` quando `$stock <= $minStock`.
- Violações devem lançar `\InvalidArgumentException` (ou exceção de domínio específica).

### 3.2 `App\Domain\OrderStatus`
- *Backed enum* (`string`) com os estados:
  - `Pending = 'pending'`
  - `Confirmed = 'confirmed'`
  - `Cancelled = 'cancelled'`

### 3.3 `App\Domain\Order`
- Um pedido começa com status `OrderStatus::Pending` e lista de itens inicialmente vazia (ou recebida na criação).
- Permite adicionar itens (`Product` + `quantity > 0`).
- `totalInCents(): int` calcula a soma de `priceInCents * quantity` de todos os itens.
- Não é permitido confirmar um pedido sem itens (`confirm()`).
- Não é permitido cancelar um pedido que já está cancelado (`cancel()`).

### 3.4 `App\Application\OrderService`
- Coordena a confirmação de um pedido:
  - Valida antes se **todos** os itens têm estoque suficiente para não deixar baixa parcial em caso de erro.
  - Dá baixa no estoque de cada produto e muda o status do pedido para `OrderStatus::Confirmed`.
- Lista os produtos que estão em alerta de estoque mínimo (`isLowStock() === true`).

## 4. Fontes oficiais de referência
- [PHP Manual — Language Reference](https://www.php.net/manual/en/langref.php)
- [PHP Manual — Types](https://www.php.net/manual/en/language.types.php)
- [PHP Manual — Classes and Objects](https://www.php.net/manual/en/language.oop5.php)
- [PHP Manual — Enumerations](https://www.php.net/manual/en/language.enumerations.php)
- [PHP Manual — Exceptions](https://www.php.net/manual/en/language.exceptions.php)
- [Composer — Basic Usage (PSR-4)](https://getcomposer.org/doc/01-basic-usage.md)
