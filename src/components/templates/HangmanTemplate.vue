<template>
  <div class="simple-container direction-column gap-16">
    <!-- Hidden input for mobile keyboard -->
    <input
      ref="hiddenInputRef"
      class="hidden-input"
      autocomplete="off"
      autocapitalize="off"
    />

    <!-- Hangman SVG -->
    <div class="simple-container justify-center">
      <svg viewBox="0 0 200 200" class="hangman-svg">
        <!-- Base -->
        <line v-if="errorCount >= 1" x1="20" y1="180" x2="100" y2="180" stroke="currentColor" stroke-width="3" stroke-linecap="round" />
        <!-- Pole -->
        <line v-if="errorCount >= 2" x1="60" y1="180" x2="60" y2="30" stroke="currentColor" stroke-width="3" stroke-linecap="round" />
        <!-- Top bar -->
        <line v-if="errorCount >= 3" x1="60" y1="30" x2="140" y2="30" stroke="currentColor" stroke-width="3" stroke-linecap="round" />
        <!-- Rope -->
        <line v-if="errorCount >= 4" x1="140" y1="30" x2="140" y2="50" stroke="currentColor" stroke-width="3" stroke-linecap="round" />
        <!-- Head -->
        <circle v-if="errorCount >= 5" cx="140" cy="65" r="15" fill="none" stroke="currentColor" stroke-width="3" />
        <!-- Body -->
        <line v-if="errorCount >= 6" x1="140" y1="80" x2="140" y2="120" stroke="currentColor" stroke-width="3" stroke-linecap="round" />
        <!-- Left arm -->
        <line v-if="errorCount >= 7" x1="140" y1="90" x2="120" y2="110" stroke="currentColor" stroke-width="3" stroke-linecap="round" />
        <!-- Right arm -->
        <line v-if="errorCount >= 8" x1="140" y1="90" x2="160" y2="110" stroke="currentColor" stroke-width="3" stroke-linecap="round" />
        <!-- Left leg -->
        <line v-if="errorCount >= 9" x1="140" y1="120" x2="120" y2="150" stroke="currentColor" stroke-width="3" stroke-linecap="round" />
        <!-- Right leg -->
        <line v-if="errorCount >= 10" x1="140" y1="120" x2="160" y2="150" stroke="currentColor" stroke-width="3" stroke-linecap="round" />
      </svg>
    </div>

    <!-- Word slots -->
    <div class="simple-container gap-8 justify-center flex-wrap">
      <div
        v-for="(slot, i) in wordSlots"
        :key="i"
        class="letter-slot"
        :class="{ revealed: slot.revealed }"
      >
        {{ slot.revealed ? slot.char : '' }}
      </div>
    </div>

    <!-- Used letters -->
    <div class="simple-container gap-4 justify-center flex-wrap">
      <span
        v-for="letter in usedLetters"
        :key="letter.char"
        class="used-letter"
        :class="{ correct: letter.correct, wrong: !letter.correct }"
      >
        {{ letter.char.toUpperCase() }}
      </span>
    </div>

    <!-- Error counter -->
    <span class="body-medium outline-text text-center">
      Errores: {{ errorCount }} / {{ maxErrors }}
    </span>
  </div>
</template>

<script setup>
import { ref, watch } from 'vue'
import { useKeyboardCapture } from '@/composables/useKeyboardCapture'
import { removeAccents } from '@/engine/textUtils'

const props = defineProps({
  activity: { type: Object, required: true },
  attemptsUsed: { type: Number, required: true }
})

const emit = defineEmits(['submit'])

const word = ref('')
const maxErrors = ref(10)
const wordSlots = ref([])
const usedLetters = ref([])
const usedSet = ref(new Set())
const errorCount = ref(0)
const finished = ref(false)

watch(
  () => props.activity.id,
  () => initActivity(),
  { immediate: true }
)

function initActivity() {
  word.value = props.activity.interaction.word
  maxErrors.value = props.activity.interaction.max_errors || 10
  errorCount.value = 0
  usedLetters.value = []
  usedSet.value = new Set()
  finished.value = false

  wordSlots.value = word.value.split('').map(c => ({
    char: c.toUpperCase(),
    revealed: false
  }))
}

function onKey(key) {
  if (finished.value) return
  if (key.length !== 1 || !/[a-záéíóúñü]/i.test(key)) return

  const normalizedKey = removeAccents(key).toLowerCase()

  // Already used?
  if (usedSet.value.has(normalizedKey)) return
  usedSet.value.add(normalizedKey)

  // Check if letter exists in word
  let found = false
  wordSlots.value.forEach(slot => {
    const normalizedSlotChar = removeAccents(slot.char).toLowerCase()
    if (normalizedSlotChar === normalizedKey) {
      slot.revealed = true
      found = true
    }
  })

  usedLetters.value.push({ char: key, correct: found })

  if (found) {
    // Check win
    if (wordSlots.value.every(s => s.revealed)) {
      finished.value = true
      setTimeout(() => {
        emit('submit', {
          answer: word.value,
          attemptsUsed: props.attemptsUsed + 1,
          correct: true
        })
      }, 500)
    }
  } else {
    errorCount.value++

    // Check lose
    if (errorCount.value >= maxErrors.value) {
      finished.value = true
      // Reveal the word
      wordSlots.value.forEach(s => { s.revealed = true })
      setTimeout(() => {
        emit('submit', {
          answer: usedLetters.value.map(l => l.char).join(','),
          attemptsUsed: props.attemptsUsed + 1,
          correct: false
        })
      }, 1000)
    }
  }
}

const { hiddenInputRef } = useKeyboardCapture(onKey)
</script>

<style scoped>
.hidden-input {
  position: absolute;
  opacity: 0;
  pointer-events: none;
  height: 0;
  width: 0;
}

.hangman-svg {
  width: 180px;
  height: 180px;
  color: var(--md-sys-color-on-surface);
}

.letter-slot {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 44px;
  height: 52px;
  border-radius: 12px;
  background: var(--md-sys-color-surface-container);
  border-bottom: 3px solid var(--md-sys-color-outline);
  font-size: 24px;
  font-weight: 600;
  color: var(--md-sys-color-on-surface);
  transition: background 0.2s;
}

.letter-slot.revealed {
  background: var(--md-sys-color-primary-container);
  border-bottom-color: var(--md-sys-color-primary);
  color: var(--md-sys-color-on-primary-container);
}

.used-letter {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 32px;
  height: 32px;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 600;
}

.used-letter.correct {
  background: var(--md-sys-color-primary-container);
  color: var(--md-sys-color-on-primary-container);
}

.used-letter.wrong {
  background: var(--md-sys-color-error-container);
  color: var(--md-sys-color-on-error-container);
}

.text-center {
  text-align: center;
}
</style>
