// Vite eagerly imports all images — resolved as hashed URLs at build time
const imageModules = import.meta.glob('/src/assets/images/JPG/*.{jpg,png}', {
  eager: true,
  import: 'default'
})

// Build index by filename
const byFilename = {}
for (const [path, url] of Object.entries(imageModules)) {
  const name = path.split('/').pop()
  byFilename[name] = url
}

// Manual word → JPG filename mapping for Unit 3 words
const wordMap = {
  // --- PalabrasCortas ---
  'boca': 'Boca_01.jpg',
  'mano': 'Mano_.jpg',
  'jose': 'Josefina_Leyendo_02.jpg',
  'nido': null,
  'dado': 'dado.jpg',
  'dona': 'Dona.jpg',
  'casa': 'Casa_03.jpg',
  'cuna': null,
  'cama': 'Cama.jpg',
  'foca': 'Foca Pelota_01.jpg',
  'foco': 'Foco_01.jpg',
  'gato': 'gato_03.jpg',
  'goma': null,
  'leon': 'Leon_03.jpg',
  'loro': 'Guacamaya_02B.jpg',
  'lupa': null,
  'mesa': 'mesa.jpg',
  'mono': 'Chango_B.jpg',
  'nino': 'Niño Leyendo_03.jpg',
  'pato': null,
  'pera': 'Pera_04.jpg',
  'pina': 'Piña_02.jpg',
  'rana': 'Rana.jpg',
  'rata': 'Raton_01.jpg',
  'rosa': null,
  'sopa': null,
  'taza': 'taza.jpg',
  'vaca': 'vaca.jpg',
  'orca': null,
  'pino': null,
  'roca': null,
  'topo': null,
  'nube': null,
  'hoja': 'hoja.jpg',
  'irma': 'Irma_Kid_Saltando.jpg',
  'edna': null,
  'luna': 'Luna.jpg',
  'kilo': 'Pesa_Kilo_06.jpg',
  'auto': 'Auto_03.jpg',
  'bota': null,
  'mapa': null,
  'pala': null,
  'remo': null,
  'suma': null,
  'taco': null,
  'tuna': null,
  'vaso': null,
  'vino': null,

  // --- PalabrasLargas ---
  'balero': null,
  'bandera': 'Bandera_a cuadros_01.jpg',
  'barco': 'Barco_Prirata_A.jpg',
  'botella': 'Botella.jpg',
  'caballo': 'Yegua_01.jpg',
  'camello': 'Camello.jpg',
  'camisa': null,
  'canica': null,
  'carne': null,
  'carro': 'Auto_03.jpg',
  'cerdo': 'Cerdito_02.jpg',
  'chile': null,
  'tambor': null,
  'cometa': 'Papalote.jpg',
  'conejo': 'Conejo.jpg',
  'delfin': 'Delfin.jpg',
  'falda': null,
  'filete': 'Bistec_01.jpg',
  'galleta': 'Galleta_02.jpg',
  'gallina': 'Gallina_01.jpg',
  'gusano': 'Gusano.jpg',
  'jabon': 'Jabon Tocador.jpg',
  'jirafa': 'Jirafa.jpg',
  'jorobado': 'Jorobado_04.jpg',
  'lampara': 'Lampara.jpg',
  'lapiz': null,
  'lenador': 'Leñador_06.jpg',
  'limon': null,
  'manzana': 'Manzana.jpg',
  'patineta': 'Patineta_03.jpg',
  'medalla': null,
  'molino': null,
  'moneda': null,
  'mosca': null,
  'muneca': 'Muñeca_04.jpg',
  'muneco': 'Muñerco_01.jpg',
  'naranja': 'Naranja.jpg',
  'paleta': 'Paleta_02.jpg',
  'paloma': 'Paloma.jpg',
  'papaya': null,
  'patin': null,
  'payaso': 'Payaso.jpg',
  'pelota': 'Pelota Beisbol.jpg',
  'perro': 'Perro_10.jpg',
  'queso': 'Queso_01.jpg',
  'ruleta': 'Ruleta.jpg',
  'sonaja': null,
  'telefono': 'Telefono_rojo.jpg',
  'tiburon': 'Tiburon.jpg',
  'tijeras': null,
  'tocino': null,
  'venado': 'Venado.jpg',
  'zapato': 'Zapato.jpg',
  'pinocho': 'Pinocho_01.jpg',
  'familia': 'Familia_01B.jpg',
  'bruja': 'Bruja.jpg',
  'brazo': 'Brazo.jpg',
  'brocoli': 'Brocoli.jpg',
  'avion': 'Avion_01.jpg',
  'concha': null,
  'elefante': 'Elefante.jpg',
  'fresa': 'Fresa.jpg',
  'globo': 'Globo Aereo_A.jpg',
  'dragon': 'Dragon.jpg',

  // --- Rima words ---
  'ardilla': 'Ardilla_A.jpg',
  'ballena': 'Ballena.jpg',
  'mermelada': null,
  'olmeca': null,
  'enano': 'Enano e.jpg',
  'gallo': null,
  'zopilote': 'Zopilote.jpg',

  // --- SeleccionPalabras ---
  'maceta': null,
  'planta': 'Plantita_03.jpg',
  'rabano': null,
  'pepino': null,
  'mago': 'Mago_01B.jpg',
  'hueso': 'Hueso_01B.jpg',
  'escritorio': 'Computadora.jpg',
  'estrella': 'star.jpg',
  'trompeta': 'Trompeta.jpg',

  // --- PalabraDesorden extras ---
  'pedro': 'Pedro Tenista_01.jpg',
  'pluma': 'Pluma_b.jpg',
  'plomero': 'Plomero.jpg',
  'sandia': 'Sandia.jpg',
  'silbato': 'Silbato_02.jpg',
  'tractor': null,

  // --- Distractor words from CHOICE_SELECT options ---
  'vestido': 'Vestido.jpg',
  'maleta': 'Maleta.jpg',
  'mango': 'Mango.jpg',
  'calabaza': 'Calabaza.jpg',
  'platano': 'Platano.jpg',
}

// Emoji fallback for words without a JPG image
const emojiMap = {
  'nido': '🪺',
  'cuna': '🛏️',
  'goma': '🧹',
  'lupa': '🔍',
  'pato': '🦆',
  'rosa': '🌹',
  'sopa': '🍲',
  'orca': '🐋',
  'pino': '🌲',
  'roca': '🪨',
  'nube': '☁️',
  'bota': '🥾',
  'mapa': '🗺️',
  'pala': '🪣',
  'remo': '🛶',
  'taco': '🌮',
  'vaso': '🥛',
  'vino': '🍷',
  'camisa': '👔',
  'canica': '🔮',
  'carne': '🥩',
  'chile': '🌶️',
  'concha': '🐚',
  'tambor': '🥁',
  'falda': '👗',
  'lapiz': '✏️',
  'limon': '🍋',
  'medalla': '🏅',
  'moneda': '🪙',
  'mosca': '🪰',
  'papaya': '🍈',
  'patin': '⛸️',
  'tijeras': '✂️',
  'tocino': '🥓',
  'caballo': '🐴',
  'gallo': '🐓',
  'maceta': '🪴',
  'pepino': '🥒',
  'rabano': '🥕',
  'trompeta': '🎺',
  'mermelada': '🍯',
  'molino': '🏗️',
  'tractor': '🚜',
  'sonaja': '🔔',
  'veladora': '🕯️',
  'plato': '🍽️',
}

function normalizeKey(word) {
  return word
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .trim()
}

/**
 * Resolve a word to its image URL.
 * Returns null if no image is available.
 */
export function getImageUrl(word) {
  if (!word) return null
  const key = normalizeKey(word)
  const filename = wordMap[key]
  if (!filename) return null
  return byFilename[filename] || null
}

/**
 * Get an emoji fallback for a word that has no JPG image.
 * Returns null if no suitable emoji exists (UI falls back to text).
 */
export function getWordEmoji(word) {
  if (!word) return null
  const key = normalizeKey(word)
  return emojiMap[key] || null
}
