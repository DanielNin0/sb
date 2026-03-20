<template>
  <div class="simple-container direction-column gap-16">
    <!-- Hidden input for mobile keyboard -->
    <input
      ref="hiddenInputRef"
      class="hidden-input"
      autocomplete="off"
      autocapitalize="off"
    />

    <!-- Letter slots -->
    <div class="simple-container gap-8 justify-center flex-wrap">
      <div
        v-for="(slot, i) in slots"
        :key="i"
        :ref="el => slotRefs[i] = el"
        class="letter-slot"
        :class="{ filled: slot.filled }"
      >
        {{ slot.char || '' }}
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, watch } from 'vue'
import { useKeyboardCapture } from '@/composables/useKeyboardCapture'
import { charsMatch, splitIntoGraphemes } from '@/engine/textUtils'
import gsap from 'gsap'

const props = defineProps({
  activity: { type: Object, required: true },
  attemptsUsed: { type: Number, required: true }
})

const emit = defineEmits(['submit'])

const word = ref('')
const graphemes = ref([])
const currentIndex = ref(0)
const slots = ref([])
const slotRefs = reactive([])

watch(
  () => props.activity.id,
  () => {
    word.value = props.activity.interaction.word
    graphemes.value = splitIntoGraphemes(word.value)
    currentIndex.value = 0
    slots.value = graphemes.value.map(() => ({ char: '', filled: false }))
  },
  { immediate: true }
)

function onKey(key) {
  if (currentIndex.value >= graphemes.value.length) return

  const expected = graphemes.value[currentIndex.value]

  // For digraphs (ll, rr, ch): match the first character
  if (expected.length === 2) {
    if (charsMatch(key, expected[0])) {
      placeGrapheme(currentIndex.value, expected)
    }
  } else {
    if (charsMatch(key, expected)) {
      placeGrapheme(currentIndex.value, expected)
    }
  }
}

function placeGrapheme(index, grapheme) {
  slots.value[index] = { char: grapheme.toUpperCase(), filled: true }

  const el = slotRefs[index]
  if (el) {
    gsap.from(el, { scale: 0, duration: 0.3, ease: 'back.out(1.7)' })
  }

  currentIndex.value++

  if (currentIndex.value >= graphemes.value.length) {
    setTimeout(() => {
      emit('submit', {
        answer: word.value,
        attemptsUsed: props.attemptsUsed + 1,
        correct: true
      })
    }, 400)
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
</style>
