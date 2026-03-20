import { ref, onMounted, onUnmounted } from 'vue'

/**
 * Composable for capturing keyboard input in activity templates.
 * Uses a hidden input element to trigger the mobile keyboard.
 *
 * @param {(key: string) => void} onKey - Callback invoked with each key pressed
 * @returns {{ hiddenInputRef: Ref<HTMLInputElement|null> }}
 */
export function useKeyboardCapture(onKey) {
  const hiddenInputRef = ref(null)

  function handleKeydown(e) {
    if (e.key.length === 1) {
      e.preventDefault()
      onKey(e.key)
    }
  }

  function handleInput() {
    // For mobile: read the last character entered via IME/keyboard
    const el = hiddenInputRef.value
    if (el && el.value) {
      const last = el.value.slice(-1)
      el.value = ''
      onKey(last)
    }
  }

  onMounted(() => {
    document.addEventListener('keydown', handleKeydown)
    // Auto-focus the hidden input for mobile keyboard
    if (hiddenInputRef.value) {
      hiddenInputRef.value.addEventListener('input', handleInput)
      hiddenInputRef.value.focus()
    }
  })

  onUnmounted(() => {
    document.removeEventListener('keydown', handleKeydown)
    if (hiddenInputRef.value) {
      hiddenInputRef.value.removeEventListener('input', handleInput)
    }
  })

  return { hiddenInputRef }
}
