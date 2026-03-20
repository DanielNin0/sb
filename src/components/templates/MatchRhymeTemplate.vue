<template>
  <div class="simple-container direction-column gap-16">
    <!-- Three columns: images, words, rhymes -->
    <div class="simple-container gap-12 justify-center">
      <!-- Image/placeholder column -->
      <div class="simple-container direction-column gap-8">
        <span class="label-medium outline-text text-center">Imagen</span>
        <button
          v-for="(item, i) in shuffledImages"
          :key="'img-' + item.index"
          class="style-3 rhyme-card image-card"
          :class="{
            selected: selectedImage === item.index,
            matched: completedSet.has(item.index)
          }"
          :disabled="completedSet.has(item.index) || phase !== 'image'"
          @click="onImageClick(item.index)"
        >
          <img v-if="getImageUrl(item.word)" :src="getImageUrl(item.word)" :alt="item.word" class="rhyme-image" />
          <span v-else-if="getWordEmoji(item.word)" class="rhyme-emoji">{{ getWordEmoji(item.word) }}</span>
          <span v-else>{{ item.placeholder }}</span>
        </button>
      </div>

      <!-- Word-name column -->
      <div class="simple-container direction-column gap-8">
        <span class="label-medium outline-text text-center">Palabra</span>
        <button
          v-for="(item, i) in shuffledWords"
          :key="'word-' + item.index"
          class="style-3 rhyme-card word-card"
          :class="{
            selected: linkedWord === item.index,
            matched: completedSet.has(item.index),
            disabled: usedWords.has(item.index)
          }"
          :disabled="completedSet.has(item.index) || usedWords.has(item.index) || phase !== 'word'"
          @click="onWordClick(item.index)"
        >
          {{ item.word }}
        </button>
      </div>

      <!-- Rhyme column -->
      <div class="simple-container direction-column gap-8">
        <span class="label-medium outline-text text-center">Rima</span>
        <button
          v-for="(item, i) in shuffledRhymes"
          :key="'rhyme-' + item.index"
          :ref="el => rhymeRefs[i] = el"
          class="style-3 rhyme-card rhyme-card-col"
          :class="{
            matched: completedSet.has(item.index),
            disabled: usedRhymes.has(item.index)
          }"
          :disabled="completedSet.has(item.index) || usedRhymes.has(item.index) || phase !== 'rhyme'"
          @click="onRhymeClick(item.index, i)"
        >
          {{ item.rhyme }}
        </button>
      </div>
    </div>

    <!-- Phase hint -->
    <span class="body-medium outline-text text-center">
      {{ phaseHint }}
    </span>
  </div>
</template>

<script setup>
import { ref, computed, watch } from 'vue'
import { shuffle, getLastSyllable } from '@/engine/textUtils'
import { getImageUrl, getWordEmoji } from '@/engine/imageResolver'
import gsap from 'gsap'

const props = defineProps({
  activity: { type: Object, required: true },
  attemptsUsed: { type: Number, required: true }
})

const emit = defineEmits(['submit'])

const items = ref([])
const shuffledImages = ref([])
const shuffledWords = ref([])
const shuffledRhymes = ref([])

// Interaction state
const phase = ref('image') // 'image' → 'word' → 'rhyme' → 'image' (cycle)
const selectedImage = ref(null)
const linkedWord = ref(null)
const completedSet = ref(new Set())
const usedWords = ref(new Set())
const usedRhymes = ref(new Set())
const errors = ref(0)
const rhymeRefs = ref([])

const phaseHint = computed(() => {
  if (completedSet.value.size === items.value.length) return ''
  switch (phase.value) {
    case 'image': return 'Selecciona una imagen'
    case 'word': return 'Selecciona la palabra que corresponde'
    case 'rhyme': return 'Selecciona la palabra que rima'
    default: return ''
  }
})

watch(
  () => props.activity.id,
  () => initActivity(),
  { immediate: true }
)

function initActivity() {
  items.value = props.activity.interaction.items
  phase.value = 'image'
  selectedImage.value = null
  linkedWord.value = null
  completedSet.value = new Set()
  usedWords.value = new Set()
  usedRhymes.value = new Set()
  errors.value = 0

  shuffledImages.value = shuffle(
    items.value.map((it, i) => ({ index: i, placeholder: it.image_placeholder, word: it.word }))
  )
  shuffledWords.value = shuffle(
    items.value.map((it, i) => ({ index: i, word: it.word }))
  )
  shuffledRhymes.value = shuffle(
    items.value.map((it, i) => ({ index: i, rhyme: it.rhyme }))
  )
}

function onImageClick(index) {
  selectedImage.value = index
  phase.value = 'word'
}

function onWordClick(index) {
  // Check if this word matches the selected image
  if (index === selectedImage.value) {
    linkedWord.value = index
    usedWords.value = new Set([...usedWords.value, index])
    phase.value = 'rhyme'
  } else {
    errors.value++
    // Shake feedback
    phase.value = 'image'
    selectedImage.value = null
  }
}

function onRhymeClick(index, refIndex) {
  // Validate rhyme: last syllable of word should match last syllable of rhyme
  const wordItem = items.value[selectedImage.value]
  const rhymeItem = items.value[index]
  const wordSyllable = getLastSyllable(wordItem.word)
  const rhymeSyllable = getLastSyllable(rhymeItem.rhyme)

  if (wordSyllable === rhymeSyllable) {
    // Correct rhyme match — complete this trio
    const newCompleted = new Set(completedSet.value)
    newCompleted.add(selectedImage.value)
    completedSet.value = newCompleted
    usedRhymes.value = new Set([...usedRhymes.value, index])

    selectedImage.value = null
    linkedWord.value = null
    phase.value = 'image'

    if (completedSet.value.size === items.value.length) {
      setTimeout(() => {
        emit('submit', {
          answer: `${items.value.length}/${items.value.length} trios`,
          attemptsUsed: props.attemptsUsed + 1,
          correct: true
        })
      }, 500)
    }
  } else {
    errors.value++
    // Shake the rhyme card
    const el = rhymeRefs.value[refIndex]
    if (el) {
      gsap.to(el, { x: [-5, 5, -5, 5, 0], duration: 0.4 })
    }
  }
}
</script>

<style scoped>
.rhyme-card {
  min-width: 100px;
  padding: 10px 14px;
  font-size: 14px;
  font-weight: 500;
  text-align: center;
  transition: background 0.2s, border-color 0.2s, opacity 0.2s;
}

.rhyme-card.selected {
  background: var(--md-sys-color-secondary-container) !important;
  border: 2px solid var(--md-sys-color-secondary);
  color: var(--md-sys-color-on-secondary-container);
}

.rhyme-card.matched {
  background: var(--md-sys-color-primary-container) !important;
  border: 2px solid var(--md-sys-color-primary);
  color: var(--md-sys-color-on-primary-container);
  opacity: 0.6;
}

.rhyme-card.disabled {
  opacity: 0.4;
}

.image-card {
  font-weight: 700;
  font-size: 16px;
}

.rhyme-image {
  max-height: 70px;
  max-width: 100%;
  object-fit: contain;
  border-radius: 8px;
}

.rhyme-emoji {
  font-size: 2.2rem;
  line-height: 1;
}

.text-center {
  text-align: center;
}
</style>
