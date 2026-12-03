# Questão 2 — Tipo de Tarefa `Producer` e Seleção Seletiva (`select`) em Ada

Implementações em **Ada 95 (GNAT)** para a disciplina **PGENE503 — Sistemas de Tempo Real** (`PPGEE / UFAM`), explorando a definição de `task type`, múltiplas entradas (`Order` e `Control`), espera seletiva com `select` / `or terminate` e coordenação a partir do procedimento principal (`Process_Frame`).

---

## 1. `item_a.adb` — Especificação do `task type Producer`

Declaração do tipo de tarefa `Producer` parametrizado por discriminante, definindo as entradas `Order` e `Control` e sua estrutura base (sem saída de execução visível no terminal nesta etapa).

    gnatmake item_a.adb

---

## 2. `item_b.adb` — Estrutura de espera seletiva com `select` / `or terminate`

Refinamento do comportamento interno do `Producer` com temporização e aceitação seletiva de entradas (`select` / `or terminate`), sem saída de execução completa isolada antes da integração final.

    gnatmake item_b.adb

---

## 3. `item_c.adb` — Execução e coordenação pelo `Process_Frame`

Execução integrada em que o procedimento `Process_Frame` instancia o produtor, envia ordens e comandos de controle e apresenta a saída completa no terminal.

    gnatmake item_c.adb && ./item_c

![Compilação e execução de item_c.adb](prints/item_c.png)
