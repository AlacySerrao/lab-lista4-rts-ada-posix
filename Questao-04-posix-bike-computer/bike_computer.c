/*
 * Instituição : PPGEE / UFAM
 * Disciplina  : Sistemas de Tempo Real
 * Autor       : Alacy Serrão
 * Data        : 07/11/2026
 * Arquivo     : bike_computer.c
 * Descrição   : Simula um computador de bicicleta concorrente com pthreads,
 *               mutex, modos de exibição e interrupções (roda, modo e reset).
 */

#include <pthread.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

#define WHEEL_CIRCUMFERENCE_M 2.10
#define RUN_DURATION_SEC      12

typedef enum {
    MODE_VIAGEM = 0,
    MODE_VELOCIDADE,
    MODE_TOTAL,
    MODE_TEMPO,
    MODE_COUNT
} DisplayMode;

typedef struct {
    double trip_distance_m;
    double total_distance_m;
    double elapsed_seconds;
    double speed_kmh;
    unsigned long wheel_pulses;
    unsigned long last_pulse_snapshot;
    DisplayMode mode;
    bool running;
    pthread_mutex_t lock;
} BikeState;

static const char *mode_name(DisplayMode m) {
    switch (m) {
        case MODE_VIAGEM:     return "VIAGEM";
        case MODE_VELOCIDADE: return "VELOCIDADE";
        case MODE_TOTAL:      return "TOTAL";
        case MODE_TEMPO:      return "TEMPO";
        default:              return "DESCONHECIDO";
    }
}

/* Simulacao de interrupcao WHEEL_INT */
static void isr_wheel_int(BikeState *st) {
    pthread_mutex_lock(&st->lock);
    st->wheel_pulses++;
    st->trip_distance_m += WHEEL_CIRCUMFERENCE_M;
    st->total_distance_m += WHEEL_CIRCUMFERENCE_M;
    pthread_mutex_unlock(&st->lock);
}

/* Simulacao de interrupcao MODE_INT */
static void isr_mode_int(BikeState *st) {
    pthread_mutex_lock(&st->lock);
    st->mode = (DisplayMode)((st->mode + 1) % MODE_COUNT);
    printf("\n[ISR MODE_INT] Modo alterado para: %s\n", mode_name(st->mode));
    pthread_mutex_unlock(&st->lock);
}

/* Simulacao de interrupcao RESET_INT */
static void isr_reset_int(BikeState *st) {
    pthread_mutex_lock(&st->lock);
    st->trip_distance_m = 0.0;
    st->elapsed_seconds = 0.0;
    st->speed_kmh = 0.0;
    printf("\n[ISR RESET_INT] Dados de viagem e tempo zerados (TOTAL preservado).\n");
    pthread_mutex_unlock(&st->lock);
}

static void *wheel_thread_fn(void *arg) {
    BikeState *st = (BikeState *)arg;
    while (true) {
        pthread_mutex_lock(&st->lock);
        bool active = st->running;
        pthread_mutex_unlock(&st->lock);
        if (!active) {
            break;
        }

        /* Simula cadencia de ~4 pulsos/seg (~30 km/h com roda de 2.10m) */
        usleep(250000);
        isr_wheel_int(st);
    }
    return NULL;
}

static void *timer_thread_fn(void *arg) {
    BikeState *st = (BikeState *)arg;
    const double dt = 0.5;

    while (true) {
        usleep(500000);

        pthread_mutex_lock(&st->lock);
        if (!st->running) {
            pthread_mutex_unlock(&st->lock);
            break;
        }

        st->elapsed_seconds += dt;
        unsigned long delta_pulses = st->wheel_pulses - st->last_pulse_snapshot;
        st->last_pulse_snapshot = st->wheel_pulses;

        double delta_meters = (double)delta_pulses * WHEEL_CIRCUMFERENCE_M;
        double speed_mps = delta_meters / dt;
        st->speed_kmh = speed_mps * 3.6;
        pthread_mutex_unlock(&st->lock);
    }
    return NULL;
}

static void *button_thread_fn(void *arg) {
    BikeState *st = (BikeState *)arg;
    int tick = 0;

    while (true) {
        sleep(1);

        pthread_mutex_lock(&st->lock);
        if (!st->running) {
            pthread_mutex_unlock(&st->lock);
            break;
        }
        pthread_mutex_unlock(&st->lock);

        tick++;
        if (tick % 3 == 0) {
            isr_mode_int(st);
        }
        if (tick == 7) {
            isr_reset_int(st);
        }
    }
    return NULL;
}

static void *display_thread_fn(void *arg) {
    BikeState *st = (BikeState *)arg;

    while (true) {
        sleep(1);

        pthread_mutex_lock(&st->lock);
        if (!st->running) {
            pthread_mutex_unlock(&st->lock);
            break;
        }

        DisplayMode m = st->mode;
        double trip_km = st->trip_distance_m / 1000.0;
        double total_km = st->total_distance_m / 1000.0;
        double elapsed = st->elapsed_seconds;
        double speed = st->speed_kmh;
        unsigned long pulses = st->wheel_pulses;
        pthread_mutex_unlock(&st->lock);

        switch (m) {
            case MODE_VIAGEM:
                printf("[LCD - VIAGEM]     Distancia: %.3f km | Pulsos: %lu\n", trip_km, pulses);
                break;
            case MODE_VELOCIDADE:
                printf("[LCD - VELOCIDADE] Atual: %.1f km/h\n", speed);
                break;
            case MODE_TOTAL:
                printf("[LCD - TOTAL]      Acumulado: %.3f km\n", total_km);
                break;
            case MODE_TEMPO:
                printf("[LCD - TEMPO]      Tempo: %.1f s\n", elapsed);
                break;
            default:
                break;
        }
    }
    return NULL;
}

int main(void) {
    BikeState state = {
        .trip_distance_m = 0.0,
        .total_distance_m = 12500.0, /* 12.5 km iniciais no odometro total */
        .elapsed_seconds = 0.0,
        .speed_kmh = 0.0,
        .wheel_pulses = 0,
        .last_pulse_snapshot = 0,
        .mode = MODE_VIAGEM,
        .running = true,
        .lock = PTHREAD_MUTEX_INITIALIZER
    };

    pthread_t t_wheel, t_timer, t_button, t_display;

    printf("=== Computador de Bicicleta (C / POSIX pthreads) ===\n");

    pthread_create(&t_wheel, NULL, wheel_thread_fn, &state);
    pthread_create(&t_timer, NULL, timer_thread_fn, &state);
    pthread_create(&t_button, NULL, button_thread_fn, &state);
    pthread_create(&t_display, NULL, display_thread_fn, &state);

    sleep(RUN_DURATION_SEC);

    pthread_mutex_lock(&state.lock);
    state.running = false;
    pthread_mutex_unlock(&state.lock);

    pthread_join(t_wheel, NULL);
    pthread_join(t_timer, NULL);
    pthread_join(t_button, NULL);
    pthread_join(t_display, NULL);

    pthread_mutex_destroy(&state.lock);

    printf("\n=== Encerramento limpo das threads ===\n");
    return EXIT_SUCCESS;
}