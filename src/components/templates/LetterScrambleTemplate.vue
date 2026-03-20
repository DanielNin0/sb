<template>
  <div class="simple-container direction-column gap-16">
    <!-- Destination slots -->
    <div class="simple-container gap-8 justify-center flex-wrap">
      <div
        v-for="(slot, i) in destSlots"
        :key="'dest-' + i"
        :ref="el => destRefs[i] = el"
        class="letter-slot"
        :class="{ filled: slot.filled }"
      >
        {{ slot.char || '' }}
      </div>
    </div>

    <!-- Letter tiles -->
    <div class="simple-container gap-8 justify-center flex-wrap">
      <button
        v-for="(tile, i) in tiles"
        :key="'tile-' + i"
        :ref="el => tileRefs[i] = el"
        class="style-3 letter-tile"
        :class="{ used: tile.used }"
        :disabled="tile.used"
        @click="onTileClick(i)"
      >
        {{ tile.char.toUpperCase() }}
      </button>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, watch } from 'vue'
import { charsMatch, generateDistractors, shuffle } from '@/engine/textUtils'
import gsap from 'gsap'

const props = defineProps({
  activity: { type: Object, required: true },
  attemptsUsed: { type: Number, required: true }
})

const emit = defineEmits(['submit'])

const word = ref('')
const currentIndex = ref(0)
const destSlots = ref([])
const tiles = ref([])
const destRefs = reactive([])
const tileRefs = reactive([])

watch(
  () => props.activity.id,
  () => initActivity(),
  { immediate: true }
)

function initActivity() {
  word.value = props.activity.interaction.word
  const tileCount = props.activity.interaction.tile_count || 10

  currentIndex.value = 0
  destSlots.value = word.value.split('').map(() => ({ char: '', filled: false }))

  const wordLetters = word.value.split('').map(c => ({ char: c, used: false }))
  const distractorCount = Math.max(0, tileCount - wordLetters.length)
  const distractors = generateDistractors(word.value, distractorCount).map(c => ({ char: c, used: false }))

  tiles.value = shuffle([...wordLetters, ...distractors])
}

function onTileClick(tileIndex) {
  if (currentIndex.value >= word.value.length) return

  const tile = tiles.value[tileIndex]
  const expected = word.value[currentIndex.value]

  if (charsMatch(tile.char, expected)) {
    // Place letter in destination
    destSlots.value[currentIndex.value] = { char: tile.char.toUpperCase(), filled: true }
    tile.used = true

    // Animate destination slot
    const destEl = destRefs[currentIndex.value]
    if (destEl) {
      gsap.from(destEl, { scale: 0, duration: 0.3, ease: 'back.out(1.7)' })
    }

    // Animate tile out
    const tileEl = tileRefs[tileIndex]
    if (tileEl) {
      gsap.to(tileEl, { opacity: 0.3, scale: 0.9, duration: 0.3 })
    }

    currentIndex.value++

    if (currentIndex.value >= word.value.length) {
      setTimeout(() => {
        emit('submit', {
          answer: word.value,
          attemptsUsed: props.attemptsUsed + 1,
          correct: true
        })
      }, 400)
    }
  }
}
</script>

<style scoped>
.letter-slot {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 48px;
  height: 56px;
  border-radius: 12px;
  background: var(--md-sys-color-surface-container);
  border: 2px solid var(--md-sys-color-outline-variant);
  font-size: 24px;
  font-weight: 600;
  color: var(--md-sys-color-on-surface);
  transition: background 0.2s, border-color 0.2s;
}

.letter-slot.filled {
  background: var(--md-sys-color-primary-container);
  border-color: var(--md-sys-color-primary);
  color: var(--md-sys-color-on-primary-container);
}

.letter-tile {
  width: 52px;
  height: 52px;
  font-size: 22px;
  font-weight: 600;
  transition: opacity 0.3s, transform 0.3s;
}

.letter-tile.used {
  opacity: 0.3;
  transform: scale(0.9);
}
</style>
