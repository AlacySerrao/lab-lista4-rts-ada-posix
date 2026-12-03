# Questão 3 — Controle Sequencial vs. Concorrente em Ada

Implementação em **Ada (GNAT)** para a disciplina **PGENE503 — Sistemas de Tempo Real** (`PPGEE / UFAM`), comparando uma versão **sequencial** (`estilo_1_sequencial`) e uma versão **concorrente** (`estilo_2_concorrente`) sobre os mesmos módulos de tipos de dados, algoritmos de controle e entrada/saída.

---

## Módulos compartilhados

* `datatypes.ads` — Definição dos tipos de dados do sistema de controle.
* `controlalgorithms.ads` / `controlalgorithms.adb` — Especificação e implementação dos algoritmos de controle.
* `io.ads` / `io.adb` — Rotinas de entrada/saída e exibição de estados.

---

## 1. `estilo_1_sequencial.adb` — Execução sequencial

Execução do laço/fluxo de controle de forma sequencial.

    gnatmake estilo_1_sequencial.adb && ./estilo_1_sequencial

![Compilação e execução de estilo_1_sequencial.adb](prints/estilo_1_sequencial.png)

---

## 2. `estilo_2_concorrente.adb` — Execução concorrente

Execução do controle estruturado com concorrência em Ada (tarefas/sincronização).

    gnatmake estilo_2_concorrente.adb && ./estilo_2_concorrente

![Compilação e execução de estilo_2_concorrente.adb](prints/estilo_2_concorrente.png)
