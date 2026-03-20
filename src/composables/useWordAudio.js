/**
 * Composable for pronouncing words using Web Speech API.
 * Configured for Mexican Spanish at a slower rate for children.
 */
export function useWordAudio() {
  function speak(word) {
    if (!word || !window.speechSynthesis) return
    speechSynthesis.cancel()
    const utterance = new SpeechSynthesisUtterance(word)
    utterance.lang = 'es-MX'
    utterance.rate = 0.85
    speechSynthesis.speak(utterance)
  }

  return { speak }
}
