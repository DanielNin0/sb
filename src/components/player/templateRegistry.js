import ChoiceSelectTemplate from '@/components/templates/ChoiceSelectTemplate.vue'
import KeyboardInputTemplate from '@/components/templates/KeyboardInputTemplate.vue'
import WordWriteTemplate from '@/components/templates/WordWriteTemplate.vue'
import FillBlanksTemplate from '@/components/templates/FillBlanksTemplate.vue'
import LetterScrambleTemplate from '@/components/templates/LetterScrambleTemplate.vue'
import MatchPairsTemplate from '@/components/templates/MatchPairsTemplate.vue'
import MatchRhymeTemplate from '@/components/templates/MatchRhymeTemplate.vue'
import HangmanTemplate from '@/components/templates/HangmanTemplate.vue'

export const templateRegistry = {
  CHOICE_SELECT: ChoiceSelectTemplate,
  KEYBOARD_INPUT: KeyboardInputTemplate,
  WORD_WRITE: WordWriteTemplate,
  FILL_BLANKS: FillBlanksTemplate,
  LETTER_SCRAMBLE: LetterScrambleTemplate,
  MATCH_PAIRS: MatchPairsTemplate,
  MATCH_RHYME: MatchRhymeTemplate,
  HANGMAN: HangmanTemplate
}
