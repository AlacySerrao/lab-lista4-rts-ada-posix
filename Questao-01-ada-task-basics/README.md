# Questão 1 — Fundamentos de Tarefas (`task`) e Sincronização em Ada

Implementações em **Ada 95 (GNAT)** abordando criação e ativação de tarefas com discriminantes, temporização relativa (`delay`) e sincronização explícita (*rendezvous*) via `entry` / `accept`.

---

## 1. Tarefa Básica com Discriminante (`one_task.adb`)

Declaração e instanciação de uma `task` parametrizada por um discriminante (`Character`), ativada automaticamente no início do bloco declarativo do procedimento principal.

* **Compilação e execução:**
  ```bash
  gnatmake one_task.adb && ./one_tas
gnatmake item_a.adb && ./item_a
gnatmake item_b.adb && ./item_b
gnatmake item_c.adb && ./item_c
