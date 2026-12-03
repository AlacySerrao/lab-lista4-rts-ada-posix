# Questão 4 — Bike Computer com POSIX em C

Implementação em **C com API POSIX (`pthreads`)** para a disciplina **PGENE503 — Sistemas de Tempo Real** (`PPGEE / UFAM`), modelando as tarefas e threads de um *bike computer* (aquisição/simulação de sensores, processamento/cálculo de métricas e atualização de exibição/estado).

---

## Compilação e execução

    gcc -Wall -Wextra -pthread bike_computer.c -o bike_computer && ./bike_computer

![Compilação e execução da Questão 4](prints/bike_computer.png)     
