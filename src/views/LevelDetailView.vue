<script setup>
import { useRoute, useRouter } from 'vue-router'
import { useUnits } from '@/composables/useUnits'
import { useLevelsByUnit } from '@/composables/useActivities'
import { useLevelCompletions } from '@/composables/useLevelCompletions'
import { computed } from 'vue'

const route = useRoute()
const router = useRouter()
const unitId = Number(route.params.unitId)

const { data: units } = useUnits()
const { data: levels, isLoading } = useLevelsByUnit(unitId)
const { completions } = useLevelCompletions()

const unitInfo = computed(() =>
    units.value?.find(u => u.id === unitId)
)
</script>

<template>
    <div class="view simple-container direction-column gap-24">

        <!-- Header -->
        <div class="simple-container direction-column gap-8">
            <div class="z-index-1">
                <button
                    class="style-7 small variant-glass rounded weight-500 hover-scale-small"
                    @click="router.push({ name: 'home' })"
                >
                    <md-icon>arrow_back</md-icon>
                    Volver
                </button>
            </div>
            <div class="simple-container direction-column gap-8">
                <span class="display-large text-gradient-primary line-height-1 weight-600">{{ unitInfo?.label ?? 'Unidad' }}</span>
                <span v-if="unitInfo?.description" class="body-large outline-text">{{ unitInfo.description }}</span>
            </div>
        </div>

        <!-- Skeleton -->
        <div v-if="isLoading" class="simple-container flex-wrap gap-16">
            <div v-for="n in 4" :key="n" class="level-card level-card--skeleton"></div>
        </div>

        <!-- Niveles -->
        <div v-else-if="levels?.length" class="levels-container">
            <div
                v-for="lvl in levels"
                :key="lvl.level"
                class="level-card"
                @click="router.push({ name: 'play', params: { unitId, level: lvl.level } })"
            >
                <div class="simple-container justify-between width-100">
                    <span class="display-small weight-600">Nivel {{ lvl.level }}</span>
                    <div>
                        <span
                            v-if="completions[lvl.level]"
                            class="score-badge label-medium weight-500"
                        >
                            {{ completions[lvl.level].score_percentage }}%
                        </span>
                    </div>
                </div>
                <span class="body-medium outline-text">{{ lvl.activityCount }} actividades</span>
                <span v-if="completions[lvl.level]" class="label-small outline-text">
                    Mejor intento
                </span>
            </div>
        </div>

        <!-- Sin niveles -->
        <div v-else class="simple-container direction-column gap-8">
            <span class="body-large outline-text">No hay niveles en esta unidad.</span>
        </div>

    </div>
</template>

<style scoped>
.levels-container{
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
    gap: 24px;
}

.level-card {
    display: flex;
    flex-direction: column;
    align-items: flex-start;
    gap: 4px;
    text-align: left;

    padding: 32px;
    border-radius: 32px;

    cursor:pointer;

    /* Color por defecto (amarillo) */
    background: linear-gradient(0deg, #FED709 0%, #FEF61C 100%);
    color: #3d3000;
    box-shadow:
        0 0 0 2px rgba(255, 255, 255, 0.14) inset,
        0 0 12px 2px rgba(255, 255, 255, 0.55)
    ;
    transition: transform 0.3s ease;
}
/* Variación de rotación por tarjeta (pseudo-random con patrón) */
.level-card:nth-child(6n + 1) { --hover-rotate: -2deg; }
.level-card:nth-child(6n + 2) { --hover-rotate: 1.5deg; }
.level-card:nth-child(6n + 3) { --hover-rotate: -1deg; }
.level-card:nth-child(6n + 4) { --hover-rotate: 2.2deg; }
.level-card:nth-child(6n + 5) { --hover-rotate: -1.8deg; }
.level-card:nth-child(6n + 6) { --hover-rotate: 1deg; }

.level-card:hover {
    transform: scale(1.2) translateY(-4px) rotate(var(--hover-rotate, 0deg));
}

.level-card .outline-text {
    color: inherit;
    opacity: 0.85;
}

/* 1ro... Amarillo */
.level-card:nth-child(12n + 1) {
    background: linear-gradient(0deg, #FED709 0%, #FEF61C 100%);
    color: #3d3000;
}

/* 2do... Azul */
.level-card:nth-child(12n + 2) {
    background: linear-gradient(0deg, #1E88E5 0%, #42A5F5 100%);
    color: #eaf4ff;
}

/* 3ro... Rojo */
.level-card:nth-child(12n + 3) {
    background: linear-gradient(0deg, #E53935 0%, #FF5252 100%);
    color: #fff1f1;
}

/* 4to... Verde */
.level-card:nth-child(12n + 4) {
    background: linear-gradient(0deg, #43A047 0%, #66BB6A 100%);
    color: #f2fff2;
}

/* 5to... Morado */
.level-card:nth-child(12n + 5) {
    color: #f8f0ff;
}

/* 6to... Naranja */
.level-card:nth-child(12n + 6) {
    color: #3f2300;
}

/* 7mo... Turquesa */
.level-card:nth-child(12n + 7) {
    color: #e9fffb;
}

/* 8vo... Rosa */
.level-card:nth-child(12n + 8) {
    color: #fff0f6;
}

/* 9no... Índigo */
.level-card:nth-child(12n + 9) {
    color: #eef0ff;
}

/* 10mo... Ámbar */
.level-card:nth-child(12n + 10) {
    color: #3d2a00;
}

/* 11vo... Cian */
.level-card:nth-child(12n + 11) {
    color: #073a40;
}

/* 12vo... Lima */
.level-card:nth-child(12n + 12) {
    color: #24380f;
}
.level-card:nth-child(12n + 5) {
    background: linear-gradient(0deg, #8E24AA 0%, #BA68C8 100%);
}

/* 6to, 18vo, 30mo... Naranja */
.level-card:nth-child(12n + 6) {
    background: linear-gradient(0deg, #FB8C00 0%, #FFB74D 100%);
}

/* 7mo, 19no, 31ro... Turquesa */
.level-card:nth-child(12n + 7) {
    background: linear-gradient(0deg, #00897B 0%, #4DB6AC 100%);
}

/* 8vo, 20mo, 32do... Rosa */
.level-card:nth-child(12n + 8) {
    background: linear-gradient(0deg, #D81B60 0%, #F06292 100%);
}

/* 9no, 21ro, 33ro... Índigo */
.level-card:nth-child(12n + 9) {
    background: linear-gradient(0deg, #3949AB 0%, #7986CB 100%);
}

/* 10mo, 22do, 34to... Ámbar */
.level-card:nth-child(12n + 10) {
    background: linear-gradient(0deg, #FFB300 0%, #FFD54F 100%);
}

/* 11vo, 23ro, 35to... Cian */
.level-card:nth-child(12n + 11) {
    background: linear-gradient(0deg, #00ACC1 0%, #4DD0E1 100%);
}

/* 12vo, 24to, 36to... Lima */
.level-card:nth-child(12n + 12) {
    background: linear-gradient(0deg, #7CB342 0%, #AED581 100%);
}

.level-card--skeleton {
    min-width: 160px;
    height: 72px;
    border-radius: 24px;
    background: var(--md-sys-color-surface-variant);
    opacity: 0.5;
    animation: pulse 1.4s ease-in-out infinite;
}

@keyframes pulse {
    0%, 100% { opacity: 0.5; }
    50% { opacity: 0.25; }
}

.score-badge {
    padding: 2px 8px;
    border-radius: 24px;
    background: var(--md-sys-color-primary-container);
    color: var(--md-sys-color-on-primary-container);
}

.align-self-start {
    align-self: flex-start;
}
</style>
