# Questão 1 — Fundamentos de Tarefas (`task`) e Sincronização em Ada

Implementações em **Ada 95 (GNAT)** para a disciplina **PGENE503 — Sistemas de Tempo Real** (`PPGEE / UFAM`), abordando criação e ativação de tarefas com discriminantes, temporização relativa (`delay`) e sincronização explícita (*rendezvous*) via `entry` / `accept`.

---

## 1. `one_task.adb` — Tarefa básica com discriminante

Criação e ativação automática de uma tarefa parametrizada por discriminante (`Character`), imprimindo a mensagem da tarefa em execução.

    gnatmake one_task.adb && ./one_task

![Compilação e execução de one_task.adb](prints/one_task.png)

---

## 2. `item_a.adb` — Discriminantes de mensagem e quantidade

Parametrização de tarefas via discriminantes (mensagem e quantidade/repetições) na declaração das instâncias.

    gnatmake item_a.adb && ./item_a

![Compilação e execução de item_a.adb](prints/item_a.png)

---

## 3. `item_b.adb` — Temporização periódica com `delay`

Uso de `delay` relativo entre iterações para observar o ritmamento temporal da tarefa.

    gnatmake item_b.adb && ./item_b

![Compilação e execução de item_b.png](prints/item_b.png)

---

## 4. `item_c.adb` — Sincronização explícita via `entry` / `accept`

Coordenação por *rendezvous* (`entry start` e `accept start`), fazendo a tarefa aguardar o sinal explícito antes de prosseguir.

    gnatmake item_c.adb && ./item_c

![Compilação e execução de item_c.png](prints/item_c.png)
