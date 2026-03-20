/**
 * Text utilities for the activity engine.
 * Equivalent to the original C# EliminaAsentos / UltimaSilaba helpers.
 */

/**
 * Remove diacritical marks (accents) from a string.
 */
export function removeAccents(str) {
  return str.normalize('NFD').replace(/[\u0300-\u036f]/g, '')
}

/**
 * Compare two characters ignoring accents and case.
 */
export function charsMatch(a, b) {
  return removeAccents(a).toUpperCase() === removeAccents(b).toUpperCase()
}

/**
 * Split a word into grapheme units, treating digraphs (ll, rr, ch) as single units.
 * e.g. "llave" → ["ll", "a", "v", "e"]
 */
export function splitIntoGraphemes(word) {
  const digraphs = ['ll', 'rr', 'ch']
  const result = []
  let i = 0
  while (i < word.length) {
    if (i + 1 < word.length) {
      const pair = word[i] + word[i + 1]
      if (digraphs.includes(pair.toLowerCase())) {
        result.push(pair)
        i += 2
        continue
      }
    }
    result.push(word[i])
    i++
  }
  return result
}

/**
 * Generate random distractor letters not present in the word.
 */
export function generateDistractors(word, count) {
  const alphabet = 'abcdefghijklmnopqrstuvwxyz'
  const wordLetters = new Set(removeAccents(word).toLowerCase().split(''))
  const pool = alphabet.split('').filter(l => !wordLetters.has(l))
  const result = []
  for (let i = 0; i < count; i++) {
    result.push(pool[Math.floor(Math.random() * pool.length)])
  }
  return result
}

/**
 * Extract the last syllable of a Spanish word (simplified).
 * Uses common Spanish syllabification rules.
 */
export function getLastSyllable(word) {
  const w = removeAccents(word).toLowerCase()
  const vowels = 'aeiou'
  const isVowel = (c) => vowels.includes(c)

  // Walk backwards to find the last syllable boundary
  let i = w.length - 1

  // Skip trailing consonants
  while (i >= 0 && !isVowel(w[i])) i--
  // Skip the vowel nucleus
  while (i >= 0 && isVowel(w[i])) i--
  // Skip onset consonants (up to 2 for Spanish clusters)
  const boundary = i + 1

  return w.slice(Math.max(0, boundary))
}

/**
 * Shuffle an array in place (Fisher-Yates).
 */
export function shuffle(arr) {
  const a = [...arr]
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1))
    ;[a[i], a[j]] = [a[j], a[i]]
  }
  return a
}
