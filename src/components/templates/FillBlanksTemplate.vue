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
        :class="{
          filled: slot.filled,
          locked: slot.locked,
          blank: !slot.filled && !slot.locked
        }"
      >
        {{ slot.char || '_' }}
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

const slots = ref([])
const blankIndices = ref([])
const currentBlankPos = ref(0)
const slotRefs = reactive([])
const graphemes = ref([])

watch(
  () => props.activity.id,
  () => initActivity(),
  { immediate: true }
)

function initActivity() {
  const word = props.activity.interaction.word
  const handleDigraphs = props.activity.interaction.handle_digraphs ?? false

  graphemes.value = handleDigraphs ? splitIntoGraphemes(word) : word.split('')

  let mask
  do {
    mask = graphemes.value.map(() => Math.random() < 0.5)
    const shown = mask.filter(Boolean).length
    const hidden = mask.filter(v => !v).length
    if (shown >= 1 && hidden >= 2) break
  } while (true)

  slots.value = graphemes.value.map((g, i) => ({
    char: mask[i] ? g.toUpperCase() : '',
    filled: mask[i],
    locked: mask[i]
  }))

  blankIndices.value = mask.reduce((acc, shown, i) => {
    if (!shown) acc.push(i)
    return acc
  }, [])

  currentBlankPos.value = 0
}

function onKey(key) {
  if (currentBlankPos.value >= blankIndices.value.length) return

  const slotIndex = blankIndices.value[currentBlankPos.value]
  const expected = graphemes.value[slotIndex]

  if (expected.length === 2) {
    if (charsMatch(key, expected[0])) {
      fillSlot(slotIndex, expected)
    }
  } else {
    if (charsMatch(key, expected)) {
      fillSlot(slotIndex, expected)
    }
  }
}

function fillSlot(slotIndex, grapheme) {
  slots.value[slotIndex] = { char: grapheme.toUpperCase(), filled: true, locked: false }

  const el = slotRefs[slotIndex]
  if (el) {
    gsap.from(el, { scale: 0, duration: 0.3, ease: 'back.out(1.7)' })
  }

  currentBlankPos.value++

  if (currentBlankPos.value >= blankIndices.value.length) {
    setTimeout(() => {
      emit('submit', {
        answer: props.activity.interaction.word,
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
  font-size: 24px;
  font-weight: 600;
  color: var(--md-sys-color-on-surface);
  transition: background 0.2s, border-color 0.2s;
}

.letter-slot.locked {
  background: var(--md-sys-color-surface-container-highest);
  border: 2px solid var(--md-sys-color-outline-variant);
  opacity: 0.8;
}

.letter-slot.blank {
  background: var(--md-sys-color-surface-container);
  border: 2px dashed var(--md-sys-color-outline);
  color: var(--md-sys-color-outline);
}

.letter-slot.filled:not(.locked) {
  background: var(--md-sys-color-primary-container);
  border: 2px solid var(--md-sys-color-primary);
  color: var(--md-sys-color-on-primary-container);
}
</style>
