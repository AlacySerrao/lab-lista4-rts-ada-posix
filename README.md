# Laboratório Lista 4 - Sistemas de Tempo Real (Ada e POSIX)

Repositório de implementações práticas da **Lista 4** da disciplina de **Sistemas de Tempo Real** (`PPGEE / UFAM`), abordando concorrência e sistemas de tempo real em **Ada (GNAT)** e **C/POSIX (`pthreads`)**.

## Contexto e Especificação

- **Instituição / Disciplina:** PPGEE / UFAM — Sistemas de Tempo Real
- **Autor:** M.Sc. Alacy Serrão
- **Especificação da atividade (PDF):** [`Docs/lista-04-sistemas-tempo-real.pdf`](Docs/LE04-STR-PGENE503.pdf)

---

## Estrutura do Repositório

```text
lab-lista4-rts-ada-posix/
├── .gitignore
├── README.md
├── Docs/
│   └── lista-04-sistemas-tempo-real.pdf        # Enunciados em PDF da Lista 4
├── Questao-01-ada-task-basics/
|   ├── README.md
│   ├── one_task.adb                            # Tarefa básica com discriminante Character
│   ├── item_a.adb                              # Tarefas com discriminantes (mensagem e Amount)
│   ├── item_b.adb                              # Execução com delay periódico
│   └── item_c.adb                              # Sincronização explícita via entry/accept start
|   └── prints
|       ├── one_task.png
|       ├── item_a.png
├       ├── item_b.png
|       └── item_c.png
├── Questao-02-ada-producer-select/
|   ├── README.md
│   ├── item_a.adb                              # Especificação da task type Producer (Order e Control)
│   ├── item_b.adb                              # Corpo com accept Order, delay e select/terminate
│   └── item_c.adb                              # Process_Frame coordenando ordens e parada
|   └── prints
|       └── item_c.png
├── Questao-03-ada-process-control/
|   ├── README.md
│   ├── datatypes.ads                           # Tipos de domínio de temperatura, pressão e atuadores
│   ├── io.ads / io.adb                         # Sensores, atuadores e exibição simulados
│   ├── controlalgorithms.ads / .adb            # Algoritmos de controle de aquecimento e válvula
│   ├── estilo_1_sequencial.adb                 # Estilo 1: ciclo sequencial (T -> P -> S)
│   └── estilo_2_concorrente.adb                # Estilo 2: tarefas concorrentes com objeto protegido
|   └── prints
|       ├── estilo_1_sequencial.png
|       └── estilo_2_concorrente.png
└── Questao-04-posix-bike-computer/
    ├── README.md
    ├── bike_computer.c                         # Computador de bicicleta com pthreads, mutex e interrupções
    └── prints
        └── bike_computer.png
