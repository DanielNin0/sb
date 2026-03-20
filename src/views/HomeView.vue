<script setup>
import { useRouter } from 'vue-router'
import { useAuth } from '@/composables/useAuth'
import { useUnits } from '@/composables/useUnits'
import unit1Icon from '@/assets/images/units/unit-1-icon.png'
import unit2Icon from '@/assets/images/units/unit-2-icon.png'
import unit3Icon from '@/assets/images/units/unit-3-icon.png'
import unit4Icon from '@/assets/images/units/unit-4-icon.png'

const router = useRouter()
const { user, signOut } = useAuth()
const { data: units, isLoading: unitsLoading } = useUnits()

const unitIcons = {
    1: unit1Icon,
    2: unit2Icon,
    3: unit3Icon,
    4: unit4Icon,
}

async function handleSignOut() {
    await signOut()
    router.push({ name: 'landing' })
}
</script>

<template>
    <div class="view simple-container direction-column gap-24 justify-center">

        

        <!-- Skeleton mientras carga -->
        <div v-if="unitsLoading" class="unit-grid">
            <div v-for="n in 4" :key="n" class="unit-card unit-card--skeleton"></div>
        </div>

        <!-- Units desde DB -->
        <div v-else class="unit-grid">
            <button
                v-for="unit in units"
                :key="unit.id"
                class="style-3 unit-card"
                @click="router.push({ name: 'unit-detail', params: { unitId: unit.id } })"
            >
                <img
                    v-if="unitIcons[unit.id]"
                    :src="unitIcons[unit.id]"
                    :alt="`Icono de ${unit.label}`"
                    class="unit-icon"
                >
                <!-- <span class="title-medium weight-500">{{ unit.label }}</span>
                <span class="body-medium outline-text">{{ unit.description }}</span> -->
            </button>
        </div>

    </div>
</template>

<style scoped>
.unit-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(400px, 1fr));
    gap: 24px;
    width: min(100%, 980px);
    margin-inline: auto;
    justify-items: center;
}

.unit-card {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 8px;
    width: 100%;
    max-width: 420px;
    text-align: center;
    background: transparent;
    padding:0;
    transition: transform 0.3s ease;
}
.unit-card:hover{
    transform: scale(1.1);
}

.unit-icon {
    width: 100%;
    height: auto;
    max-width: 420px;
    border-radius: 16px;
    object-fit: contain;
}

.unit-card--skeleton {
    width: 100%;
    max-width: 420px;
    height: 180px;
    border-radius: 24px;
    background: var(--md-sys-color-surface-variant);
    opacity: 0.5;
    animation: pulse 1.4s ease-in-out infinite;
}

@media only screen and (max-width: 680px) {
    .unit-grid {
        grid-template-columns: 1fr;
    }
}

@keyframes pulse {
    0%, 100% { opacity: 0.5; }
    50% { opacity: 0.25; }
}
</style>
