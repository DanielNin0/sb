<template>
  <div class="match-pairs-container simple-container direction-column gap-16">
    <!-- Pairs grid: images left, words right -->
    <div class="simple-container gap-16 justify-center">
      <!-- Image/placeholder column -->
      <div class="simple-container direction-column gap-8">
        <button
          v-for="(item, i) in shuffledImages"
          :key="'img-' + item.index"
          :ref="el => imageRefs[i] = el"
          class="style-3 match-card image-card"
          :class="{
            selected: selectedImage === item.index,
            matched: matchedSet.has(item.index)
          }"
          :disabled="matchedSet.has(item.index)"
          @click="onImageClick(item.index)"
        >
          <img v-if="getImageUrl(item.word)" :src="getImageUrl(item.word)" :alt="item.word" class="pair-image" />
          <span v-else-if="getWordEmoji(item.word)" class="pair-emoji">{{ getWordEmoji(item.word) }}</span>
          <span v-else>{{ item.placeholder }}</span>
        </button>
      </div>

      <!-- Word column -->
      <div class="simple-container direction-column gap-8">
        <button
          v-for="(item, i) in shuffledWords"
          :key="'word-' + item.index"
          :ref="el => wordRefs[i] = el"
          class="style-3 match-card word-card"
          :class="{
            selected: selectedWord === item.index,
            matched: matchedSet.has(item.index)
          }"
          :disabled="matchedSet.has(item.index)"
          @click="onWordClick(item.index)"
        >
          {{ item.word }}
        </button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, watch } from 'vue'
import { shuffle } from '@/engine/textUtils'
import { getImageUrl, getWordEmoji } from '@/engine/imageResolver'
import gsap from 'gsap'

const props = defineProps({
  activity: { type: Object, required: true },
  attemptsUsed: { type: Number, required: true }
})

const emit = defineEmits(['submit'])

const pairs = ref([])
const shuffledImages = ref([])
const shuffledWords = ref([])
const selectedImage = ref(null)
const selectedWord = ref(null)
const matchedSet = ref(new Set())
const errors = ref(0)
const imageRefs = ref([])
const wordRefs = ref([])

watch(
  () => props.activity.id,
  () => initActivity(),
  { immediate: true }
)

function initActivity() {
  pairs.value = props.activity.interaction.pairs
  selectedImage.value = null
  selectedWord.value = null
  matchedSet.value = new Set()
  errors.value = 0

  shuffledImages.value = shuffle(
    pairs.value.map((p, i) => ({ index: i, placeholder: p.image_placeholder, word: p.word }))
  )
  shuffledWords.value = shuffle(
    pairs.value.map((p, i) => ({ index: i, word: p.word }))
  )
}

function onImageClick(index) {
  if (matchedSet.value.has(index)) return

  if (selectedWord.value !== null) {
    checkPair(index, selectedWord.value)
  } else {
    selectedImage.value = index
  }
}

function onWordClick(index) {
  if (matchedSet.value.has(index)) return

  if (selectedImage.value !== null) {
    checkPair(selectedImage.value, index)
  } else {
    selectedWord.value = index
  }
}

function checkPair(imageIndex, wordIndex) {
  if (imageIndex === wordIndex) {
    // Correct match
    const newSet = new Set(matchedSet.value)
    newSet.add(imageIndex)
    matchedSet.value = newSet

    selectedImage.value = null
    selectedWord.value = null

    if (matchedSet.value.size === pairs.value.length) {
      setTimeout(() => {
        emit('submit', {
          answer: `${pairs.value.length}/${pairs.value.length} matched`,
          attemptsUsed: props.attemptsUsed + 1,
          correct: true
        })
      }, 500)
    }
  } else {
    // Wrong match
    errors.value++
    shakeElements()
    selectedImage.value = null
    selectedWord.value = null
  }
}

function shakeElements() {
  const allCards = document.querySelectorAll('.match-card.selected')
  allCards.forEach(el => {
    gsap.to(el, { x: [-5, 5, -5, 5, 0], duration: 0.4 })
  })
}
</script>

<style scoped>
.match-card {
  min-width: 120px;
  padding: 12px 16px;
  font-size: 16px;
  font-weight: 500;
  text-align: center;
  transition: background 0.2s, border-color 0.2s, opacity 0.2s;
}

.match-card.selected {
  background: var(--md-sys-color-secondary-container) !important;
  border: 2px solid var(--md-sys-color-secondary);
  color: var(--md-sys-color-on-secondary-container);
}

.match-card.matched {
  background: var(--md-sys-color-primary-container) !important;
  border: 2px solid var(--md-sys-color-primary);
  color: var(--md-sys-color-on-primary-container);
  opacity: 0.7;
}

.image-card {
  font-weight: 700;
  font-size: 18px;
}

.pair-image {
  max-height: 80px;
  max-width: 100%;
  object-fit: contain;
  border-radius: 8px;
}

.pair-emoji {
  font-size: 2.5rem;
  line-height: 1;
}
</style>
