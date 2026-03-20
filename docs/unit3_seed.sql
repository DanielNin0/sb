-- =============================================================================
-- Unit 3: Nivel Silabico Alfabetico — Complete Seed Data
-- =============================================================================
-- This file inserts the unit row and all 82 activities (11 levels) for Unit 3.
-- Safe to run multiple times thanks to ON CONFLICT and DELETE.
-- =============================================================================

BEGIN;

-- ---------------------------------------------------------------------------
-- 1. Upsert the unit
-- ---------------------------------------------------------------------------
INSERT INTO units (id, label, description, sort_order)
VALUES (3, 'Nivel Silábico Alfabético', 'Asociar, completar y escribir palabras', 3)
ON CONFLICT (id) DO UPDATE SET
  label       = EXCLUDED.label,
  description = EXCLUDED.description,
  sort_order  = EXCLUDED.sort_order;

-- ---------------------------------------------------------------------------
-- 2. Remove any pre-existing activities for unit 3
-- ---------------------------------------------------------------------------
DELETE FROM activities WHERE unit = 3;

-- ---------------------------------------------------------------------------
-- 3. Insert all activities
-- ---------------------------------------------------------------------------

-- =========================================================================
-- LEVEL 1 — Seleccion de Palabras (CHOICE_SELECT) — 10 activities
-- =========================================================================
INSERT INTO activities (id, unit, level, type, definition) VALUES

('u3-l1-a01', 3, 1, 'CHOICE_SELECT', '{
  "id": "u3-l1-a01",
  "type": "CHOICE_SELECT",
  "prompt": { "title": "Selección de Palabras", "instruction": "¿Cuál es el nombre de la imagen?" },
  "stimulus": { "text": "VENADO" },
  "interaction": { "options": ["venado", "vestido", "veladora", "versos"] },
  "evaluation": { "correct_answer": "venado" },
  "feedback": { "on_correct": "¡Muy bien! Esa es la palabra correcta.", "on_wrong": "Esa no es la palabra. Observa bien la imagen." },
  "settings": { "attempts_limit": 2, "shuffle_choices": true }
}'::jsonb),

('u3-l1-a02', 3, 1, 'CHOICE_SELECT', '{
  "id": "u3-l1-a02",
  "type": "CHOICE_SELECT",
  "prompt": { "title": "Selección de Palabras", "instruction": "¿Cuál es el nombre de la imagen?" },
  "stimulus": { "text": "MACETA" },
  "interaction": { "options": ["maceta", "mañana", "mariana", "máquina"] },
  "evaluation": { "correct_answer": "maceta" },
  "feedback": { "on_correct": "¡Muy bien! Esa es la palabra correcta.", "on_wrong": "Esa no es la palabra. Observa bien la imagen." },
  "settings": { "attempts_limit": 2, "shuffle_choices": true }
}'::jsonb),

('u3-l1-a03', 3, 1, 'CHOICE_SELECT', '{
  "id": "u3-l1-a03",
  "type": "CHOICE_SELECT",
  "prompt": { "title": "Selección de Palabras", "instruction": "¿Cuál es el nombre de la imagen?" },
  "stimulus": { "text": "GALLO" },
  "interaction": { "options": ["gallo", "galleta", "gallina", "garza"] },
  "evaluation": { "correct_answer": "gallo" },
  "feedback": { "on_correct": "¡Muy bien! Esa es la palabra correcta.", "on_wrong": "Esa no es la palabra. Observa bien la imagen." },
  "settings": { "attempts_limit": 2, "shuffle_choices": true }
}'::jsonb),

('u3-l1-a04', 3, 1, 'CHOICE_SELECT', '{
  "id": "u3-l1-a04",
  "type": "CHOICE_SELECT",
  "prompt": { "title": "Selección de Palabras", "instruction": "¿Cuál es el nombre de la imagen?" },
  "stimulus": { "text": "TAMBOR" },
  "interaction": { "options": ["tambor", "taza", "tambo", "tampico"] },
  "evaluation": { "correct_answer": "tambor" },
  "feedback": { "on_correct": "¡Muy bien! Esa es la palabra correcta.", "on_wrong": "Esa no es la palabra. Observa bien la imagen." },
  "settings": { "attempts_limit": 2, "shuffle_choices": true }
}'::jsonb),

('u3-l1-a05', 3, 1, 'CHOICE_SELECT', '{
  "id": "u3-l1-a05",
  "type": "CHOICE_SELECT",
  "prompt": { "title": "Selección de Palabras", "instruction": "¿Cuál es el nombre de la imagen?" },
  "stimulus": { "text": "CAMELLO" },
  "interaction": { "options": ["camello", "calabaza", "cabeza", "camarón"] },
  "evaluation": { "correct_answer": "camello" },
  "feedback": { "on_correct": "¡Muy bien! Esa es la palabra correcta.", "on_wrong": "Esa no es la palabra. Observa bien la imagen." },
  "settings": { "attempts_limit": 2, "shuffle_choices": true }
}'::jsonb),

('u3-l1-a06', 3, 1, 'CHOICE_SELECT', '{
  "id": "u3-l1-a06",
  "type": "CHOICE_SELECT",
  "prompt": { "title": "Selección de Palabras", "instruction": "¿Cuál es el nombre de la imagen?" },
  "stimulus": { "text": "PLANTA" },
  "interaction": { "options": ["planta", "plátano", "plato", "plancha"] },
  "evaluation": { "correct_answer": "planta" },
  "feedback": { "on_correct": "¡Muy bien! Esa es la palabra correcta.", "on_wrong": "Esa no es la palabra. Observa bien la imagen." },
  "settings": { "attempts_limit": 2, "shuffle_choices": true }
}'::jsonb),

('u3-l1-a07', 3, 1, 'CHOICE_SELECT', '{
  "id": "u3-l1-a07",
  "type": "CHOICE_SELECT",
  "prompt": { "title": "Selección de Palabras", "instruction": "¿Cuál es el nombre de la imagen?" },
  "stimulus": { "text": "RÁBANO" },
  "interaction": { "options": ["rábano", "rata", "rana", "raíz"] },
  "evaluation": { "correct_answer": "rábano" },
  "feedback": { "on_correct": "¡Muy bien! Esa es la palabra correcta.", "on_wrong": "Esa no es la palabra. Observa bien la imagen." },
  "settings": { "attempts_limit": 2, "shuffle_choices": true }
}'::jsonb),

('u3-l1-a08', 3, 1, 'CHOICE_SELECT', '{
  "id": "u3-l1-a08",
  "type": "CHOICE_SELECT",
  "prompt": { "title": "Selección de Palabras", "instruction": "¿Cuál es el nombre de la imagen?" },
  "stimulus": { "text": "PEPINO" },
  "interaction": { "options": ["pepino", "pera", "perra", "perro"] },
  "evaluation": { "correct_answer": "pepino" },
  "feedback": { "on_correct": "¡Muy bien! Esa es la palabra correcta.", "on_wrong": "Esa no es la palabra. Observa bien la imagen." },
  "settings": { "attempts_limit": 2, "shuffle_choices": true }
}'::jsonb),

('u3-l1-a09', 3, 1, 'CHOICE_SELECT', '{
  "id": "u3-l1-a09",
  "type": "CHOICE_SELECT",
  "prompt": { "title": "Selección de Palabras", "instruction": "¿Cuál es el nombre de la imagen?" },
  "stimulus": { "text": "LUNA" },
  "interaction": { "options": ["luna", "lupa", "lucero", "lunar"] },
  "evaluation": { "correct_answer": "luna" },
  "feedback": { "on_correct": "¡Muy bien! Esa es la palabra correcta.", "on_wrong": "Esa no es la palabra. Observa bien la imagen." },
  "settings": { "attempts_limit": 2, "shuffle_choices": true }
}'::jsonb),

('u3-l1-a10', 3, 1, 'CHOICE_SELECT', '{
  "id": "u3-l1-a10",
  "type": "CHOICE_SELECT",
  "prompt": { "title": "Selección de Palabras", "instruction": "¿Cuál es el nombre de la imagen?" },
  "stimulus": { "text": "MAGO" },
  "interaction": { "options": ["mago", "mano", "mango", "maleta"] },
  "evaluation": { "correct_answer": "mago" },
  "feedback": { "on_correct": "¡Muy bien! Esa es la palabra correcta.", "on_wrong": "Esa no es la palabra. Observa bien la imagen." },
  "settings": { "attempts_limit": 2, "shuffle_choices": true }
}'::jsonb);


-- =========================================================================
-- LEVEL 2 — Correspondencia Palabra-Imagen (MATCH_PAIRS) — 5 activities
-- =========================================================================
INSERT INTO activities (id, unit, level, type, definition) VALUES

('u3-l2-a01', 3, 2, 'MATCH_PAIRS', '{
  "id": "u3-l2-a01",
  "type": "MATCH_PAIRS",
  "prompt": { "title": "Correspondencia", "instruction": "Une cada imagen con su nombre" },
  "stimulus": {},
  "interaction": {
    "pairs": [
      { "image_placeholder": "CABALLO", "word": "caballo" },
      { "image_placeholder": "CAMELLO", "word": "camello" },
      { "image_placeholder": "JIRAFA", "word": "jirafa" },
      { "image_placeholder": "ELEFANTE", "word": "elefante" }
    ]
  },
  "evaluation": { "correct_answer": "all_matched" },
  "feedback": { "on_correct": "¡Excelente! Uniste todas las parejas.", "on_wrong": "Sigue intentando." },
  "settings": { "attempts_limit": 20 }
}'::jsonb),

('u3-l2-a02', 3, 2, 'MATCH_PAIRS', '{
  "id": "u3-l2-a02",
  "type": "MATCH_PAIRS",
  "prompt": { "title": "Correspondencia", "instruction": "Une cada imagen con su nombre" },
  "stimulus": {},
  "interaction": {
    "pairs": [
      { "image_placeholder": "DELFÍN", "word": "delfín" },
      { "image_placeholder": "TIBURÓN", "word": "tiburón" },
      { "image_placeholder": "CONEJO", "word": "conejo" },
      { "image_placeholder": "PERRO", "word": "perro" }
    ]
  },
  "evaluation": { "correct_answer": "all_matched" },
  "feedback": { "on_correct": "¡Excelente! Uniste todas las parejas.", "on_wrong": "Sigue intentando." },
  "settings": { "attempts_limit": 20 }
}'::jsonb),

('u3-l2-a03', 3, 2, 'MATCH_PAIRS', '{
  "id": "u3-l2-a03",
  "type": "MATCH_PAIRS",
  "prompt": { "title": "Correspondencia", "instruction": "Une cada imagen con su nombre" },
  "stimulus": {},
  "interaction": {
    "pairs": [
      { "image_placeholder": "MANZANA", "word": "manzana" },
      { "image_placeholder": "NARANJA", "word": "naranja" },
      { "image_placeholder": "PAPAYA", "word": "papaya" },
      { "image_placeholder": "FRESA", "word": "fresa" }
    ]
  },
  "evaluation": { "correct_answer": "all_matched" },
  "feedback": { "on_correct": "¡Excelente! Uniste todas las parejas.", "on_wrong": "Sigue intentando." },
  "settings": { "attempts_limit": 20 }
}'::jsonb),

('u3-l2-a04', 3, 2, 'MATCH_PAIRS', '{
  "id": "u3-l2-a04",
  "type": "MATCH_PAIRS",
  "prompt": { "title": "Correspondencia", "instruction": "Une cada imagen con su nombre" },
  "stimulus": {},
  "interaction": {
    "pairs": [
      { "image_placeholder": "ZAPATO", "word": "zapato" },
      { "image_placeholder": "CAMISA", "word": "camisa" },
      { "image_placeholder": "FALDA", "word": "falda" },
      { "image_placeholder": "BRUJA", "word": "bruja" }
    ]
  },
  "evaluation": { "correct_answer": "all_matched" },
  "feedback": { "on_correct": "¡Excelente! Uniste todas las parejas.", "on_wrong": "Sigue intentando." },
  "settings": { "attempts_limit": 20 }
}'::jsonb),

('u3-l2-a05', 3, 2, 'MATCH_PAIRS', '{
  "id": "u3-l2-a05",
  "type": "MATCH_PAIRS",
  "prompt": { "title": "Correspondencia", "instruction": "Une cada imagen con su nombre" },
  "stimulus": {},
  "interaction": {
    "pairs": [
      { "image_placeholder": "BARCO", "word": "barco" },
      { "image_placeholder": "BANDERA", "word": "bandera" },
      { "image_placeholder": "TAMBOR", "word": "tambor" },
      { "image_placeholder": "COMETA", "word": "cometa" }
    ]
  },
  "evaluation": { "correct_answer": "all_matched" },
  "feedback": { "on_correct": "¡Excelente! Uniste todas las parejas.", "on_wrong": "Sigue intentando." },
  "settings": { "attempts_limit": 20 }
}'::jsonb);


-- =========================================================================
-- LEVEL 3 — Complementando Palabras Cortas (FILL_BLANKS) — 8 activities
-- Words: gato, mesa, luna, pato, rana, casa, boca, vaca
-- =========================================================================
INSERT INTO activities (id, unit, level, type, definition) VALUES

('u3-l3-a01', 3, 3, 'FILL_BLANKS', '{
  "id": "u3-l3-a01",
  "type": "FILL_BLANKS",
  "prompt": { "title": "Complementando Palabras", "instruction": "Completa las letras que faltan" },
  "stimulus": { "text": "GATO" },
  "interaction": { "word": "gato", "handle_digraphs": false },
  "evaluation": { "correct_answer": "gato" },
  "feedback": { "on_correct": "¡Bien hecho! Completaste la palabra.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l3-a02', 3, 3, 'FILL_BLANKS', '{
  "id": "u3-l3-a02",
  "type": "FILL_BLANKS",
  "prompt": { "title": "Complementando Palabras", "instruction": "Completa las letras que faltan" },
  "stimulus": { "text": "MESA" },
  "interaction": { "word": "mesa", "handle_digraphs": false },
  "evaluation": { "correct_answer": "mesa" },
  "feedback": { "on_correct": "¡Bien hecho! Completaste la palabra.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l3-a03', 3, 3, 'FILL_BLANKS', '{
  "id": "u3-l3-a03",
  "type": "FILL_BLANKS",
  "prompt": { "title": "Complementando Palabras", "instruction": "Completa las letras que faltan" },
  "stimulus": { "text": "LUNA" },
  "interaction": { "word": "luna", "handle_digraphs": false },
  "evaluation": { "correct_answer": "luna" },
  "feedback": { "on_correct": "¡Bien hecho! Completaste la palabra.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l3-a04', 3, 3, 'FILL_BLANKS', '{
  "id": "u3-l3-a04",
  "type": "FILL_BLANKS",
  "prompt": { "title": "Complementando Palabras", "instruction": "Completa las letras que faltan" },
  "stimulus": { "text": "PATO" },
  "interaction": { "word": "pato", "handle_digraphs": false },
  "evaluation": { "correct_answer": "pato" },
  "feedback": { "on_correct": "¡Bien hecho! Completaste la palabra.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l3-a05', 3, 3, 'FILL_BLANKS', '{
  "id": "u3-l3-a05",
  "type": "FILL_BLANKS",
  "prompt": { "title": "Complementando Palabras", "instruction": "Completa las letras que faltan" },
  "stimulus": { "text": "RANA" },
  "interaction": { "word": "rana", "handle_digraphs": false },
  "evaluation": { "correct_answer": "rana" },
  "feedback": { "on_correct": "¡Bien hecho! Completaste la palabra.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l3-a06', 3, 3, 'FILL_BLANKS', '{
  "id": "u3-l3-a06",
  "type": "FILL_BLANKS",
  "prompt": { "title": "Complementando Palabras", "instruction": "Completa las letras que faltan" },
  "stimulus": { "text": "CASA" },
  "interaction": { "word": "casa", "handle_digraphs": false },
  "evaluation": { "correct_answer": "casa" },
  "feedback": { "on_correct": "¡Bien hecho! Completaste la palabra.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l3-a07', 3, 3, 'FILL_BLANKS', '{
  "id": "u3-l3-a07",
  "type": "FILL_BLANKS",
  "prompt": { "title": "Complementando Palabras", "instruction": "Completa las letras que faltan" },
  "stimulus": { "text": "BOCA" },
  "interaction": { "word": "boca", "handle_digraphs": false },
  "evaluation": { "correct_answer": "boca" },
  "feedback": { "on_correct": "¡Bien hecho! Completaste la palabra.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l3-a08', 3, 3, 'FILL_BLANKS', '{
  "id": "u3-l3-a08",
  "type": "FILL_BLANKS",
  "prompt": { "title": "Complementando Palabras", "instruction": "Completa las letras que faltan" },
  "stimulus": { "text": "VACA" },
  "interaction": { "word": "vaca", "handle_digraphs": false },
  "evaluation": { "correct_answer": "vaca" },
  "feedback": { "on_correct": "¡Bien hecho! Completaste la palabra.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb);


-- =========================================================================
-- LEVEL 4 — Complementando Palabras Largas (FILL_BLANKS) — 8 activities
-- Words with digraphs: galleta (ll), gallina (ll), carro (rr), concha (ch),
--                       botella (ll), chile (ch), pelota, venado
-- =========================================================================
INSERT INTO activities (id, unit, level, type, definition) VALUES

('u3-l4-a01', 3, 4, 'FILL_BLANKS', '{
  "id": "u3-l4-a01",
  "type": "FILL_BLANKS",
  "prompt": { "title": "Complementando Palabras", "instruction": "Completa las letras que faltan" },
  "stimulus": { "text": "GALLETA" },
  "interaction": { "word": "galleta", "handle_digraphs": true },
  "evaluation": { "correct_answer": "galleta" },
  "feedback": { "on_correct": "¡Bien hecho! Completaste la palabra.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l4-a02', 3, 4, 'FILL_BLANKS', '{
  "id": "u3-l4-a02",
  "type": "FILL_BLANKS",
  "prompt": { "title": "Complementando Palabras", "instruction": "Completa las letras que faltan" },
  "stimulus": { "text": "GALLINA" },
  "interaction": { "word": "gallina", "handle_digraphs": true },
  "evaluation": { "correct_answer": "gallina" },
  "feedback": { "on_correct": "¡Bien hecho! Completaste la palabra.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l4-a03', 3, 4, 'FILL_BLANKS', '{
  "id": "u3-l4-a03",
  "type": "FILL_BLANKS",
  "prompt": { "title": "Complementando Palabras", "instruction": "Completa las letras que faltan" },
  "stimulus": { "text": "CARRO" },
  "interaction": { "word": "carro", "handle_digraphs": true },
  "evaluation": { "correct_answer": "carro" },
  "feedback": { "on_correct": "¡Bien hecho! Completaste la palabra.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l4-a04', 3, 4, 'FILL_BLANKS', '{
  "id": "u3-l4-a04",
  "type": "FILL_BLANKS",
  "prompt": { "title": "Complementando Palabras", "instruction": "Completa las letras que faltan" },
  "stimulus": { "text": "CONCHA" },
  "interaction": { "word": "concha", "handle_digraphs": true },
  "evaluation": { "correct_answer": "concha" },
  "feedback": { "on_correct": "¡Bien hecho! Completaste la palabra.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l4-a05', 3, 4, 'FILL_BLANKS', '{
  "id": "u3-l4-a05",
  "type": "FILL_BLANKS",
  "prompt": { "title": "Complementando Palabras", "instruction": "Completa las letras que faltan" },
  "stimulus": { "text": "BOTELLA" },
  "interaction": { "word": "botella", "handle_digraphs": true },
  "evaluation": { "correct_answer": "botella" },
  "feedback": { "on_correct": "¡Bien hecho! Completaste la palabra.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l4-a06', 3, 4, 'FILL_BLANKS', '{
  "id": "u3-l4-a06",
  "type": "FILL_BLANKS",
  "prompt": { "title": "Complementando Palabras", "instruction": "Completa las letras que faltan" },
  "stimulus": { "text": "CHILE" },
  "interaction": { "word": "chile", "handle_digraphs": true },
  "evaluation": { "correct_answer": "chile" },
  "feedback": { "on_correct": "¡Bien hecho! Completaste la palabra.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l4-a07', 3, 4, 'FILL_BLANKS', '{
  "id": "u3-l4-a07",
  "type": "FILL_BLANKS",
  "prompt": { "title": "Complementando Palabras", "instruction": "Completa las letras que faltan" },
  "stimulus": { "text": "PELOTA" },
  "interaction": { "word": "pelota", "handle_digraphs": true },
  "evaluation": { "correct_answer": "pelota" },
  "feedback": { "on_correct": "¡Bien hecho! Completaste la palabra.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l4-a08', 3, 4, 'FILL_BLANKS', '{
  "id": "u3-l4-a08",
  "type": "FILL_BLANKS",
  "prompt": { "title": "Complementando Palabras", "instruction": "Completa las letras que faltan" },
  "stimulus": { "text": "VENADO" },
  "interaction": { "word": "venado", "handle_digraphs": true },
  "evaluation": { "correct_answer": "venado" },
  "feedback": { "on_correct": "¡Bien hecho! Completaste la palabra.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb);


-- =========================================================================
-- LEVEL 5 — Escribiendo Palabras Cortas (WORD_WRITE) — 8 activities
-- Words: mano, nido, foca, loro, rosa, taza, pino, hoja
-- =========================================================================
INSERT INTO activities (id, unit, level, type, definition) VALUES

('u3-l5-a01', 3, 5, 'WORD_WRITE', '{
  "id": "u3-l5-a01",
  "type": "WORD_WRITE",
  "prompt": { "title": "Escribiendo Palabras", "instruction": "Escribe el nombre de la imagen letra por letra" },
  "stimulus": { "text": "MANO" },
  "interaction": { "word": "mano", "show_image": true },
  "evaluation": { "correct_answer": "mano" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l5-a02', 3, 5, 'WORD_WRITE', '{
  "id": "u3-l5-a02",
  "type": "WORD_WRITE",
  "prompt": { "title": "Escribiendo Palabras", "instruction": "Escribe el nombre de la imagen letra por letra" },
  "stimulus": { "text": "NIDO" },
  "interaction": { "word": "nido", "show_image": true },
  "evaluation": { "correct_answer": "nido" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l5-a03', 3, 5, 'WORD_WRITE', '{
  "id": "u3-l5-a03",
  "type": "WORD_WRITE",
  "prompt": { "title": "Escribiendo Palabras", "instruction": "Escribe el nombre de la imagen letra por letra" },
  "stimulus": { "text": "FOCA" },
  "interaction": { "word": "foca", "show_image": true },
  "evaluation": { "correct_answer": "foca" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l5-a04', 3, 5, 'WORD_WRITE', '{
  "id": "u3-l5-a04",
  "type": "WORD_WRITE",
  "prompt": { "title": "Escribiendo Palabras", "instruction": "Escribe el nombre de la imagen letra por letra" },
  "stimulus": { "text": "LORO" },
  "interaction": { "word": "loro", "show_image": true },
  "evaluation": { "correct_answer": "loro" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l5-a05', 3, 5, 'WORD_WRITE', '{
  "id": "u3-l5-a05",
  "type": "WORD_WRITE",
  "prompt": { "title": "Escribiendo Palabras", "instruction": "Escribe el nombre de la imagen letra por letra" },
  "stimulus": { "text": "ROSA" },
  "interaction": { "word": "rosa", "show_image": true },
  "evaluation": { "correct_answer": "rosa" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l5-a06', 3, 5, 'WORD_WRITE', '{
  "id": "u3-l5-a06",
  "type": "WORD_WRITE",
  "prompt": { "title": "Escribiendo Palabras", "instruction": "Escribe el nombre de la imagen letra por letra" },
  "stimulus": { "text": "TAZA" },
  "interaction": { "word": "taza", "show_image": true },
  "evaluation": { "correct_answer": "taza" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l5-a07', 3, 5, 'WORD_WRITE', '{
  "id": "u3-l5-a07",
  "type": "WORD_WRITE",
  "prompt": { "title": "Escribiendo Palabras", "instruction": "Escribe el nombre de la imagen letra por letra" },
  "stimulus": { "text": "PINO" },
  "interaction": { "word": "pino", "show_image": true },
  "evaluation": { "correct_answer": "pino" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l5-a08', 3, 5, 'WORD_WRITE', '{
  "id": "u3-l5-a08",
  "type": "WORD_WRITE",
  "prompt": { "title": "Escribiendo Palabras", "instruction": "Escribe el nombre de la imagen letra por letra" },
  "stimulus": { "text": "HOJA" },
  "interaction": { "word": "hoja", "show_image": true },
  "evaluation": { "correct_answer": "hoja" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb);


-- =========================================================================
-- LEVEL 6 — Escribiendo Palabras Largas (WORD_WRITE) — 8 activities
-- Words: balero, canica, jabón, lámpara, limón, mosca, queso, dragón
-- =========================================================================
INSERT INTO activities (id, unit, level, type, definition) VALUES

('u3-l6-a01', 3, 6, 'WORD_WRITE', '{
  "id": "u3-l6-a01",
  "type": "WORD_WRITE",
  "prompt": { "title": "Escribiendo Palabras", "instruction": "Escribe el nombre de la imagen letra por letra" },
  "stimulus": { "text": "BALERO" },
  "interaction": { "word": "balero", "show_image": true },
  "evaluation": { "correct_answer": "balero" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l6-a02', 3, 6, 'WORD_WRITE', '{
  "id": "u3-l6-a02",
  "type": "WORD_WRITE",
  "prompt": { "title": "Escribiendo Palabras", "instruction": "Escribe el nombre de la imagen letra por letra" },
  "stimulus": { "text": "CANICA" },
  "interaction": { "word": "canica", "show_image": true },
  "evaluation": { "correct_answer": "canica" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l6-a03', 3, 6, 'WORD_WRITE', '{
  "id": "u3-l6-a03",
  "type": "WORD_WRITE",
  "prompt": { "title": "Escribiendo Palabras", "instruction": "Escribe el nombre de la imagen letra por letra" },
  "stimulus": { "text": "JABÓN" },
  "interaction": { "word": "jabón", "show_image": true },
  "evaluation": { "correct_answer": "jabón" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l6-a04', 3, 6, 'WORD_WRITE', '{
  "id": "u3-l6-a04",
  "type": "WORD_WRITE",
  "prompt": { "title": "Escribiendo Palabras", "instruction": "Escribe el nombre de la imagen letra por letra" },
  "stimulus": { "text": "LÁMPARA" },
  "interaction": { "word": "lámpara", "show_image": true },
  "evaluation": { "correct_answer": "lámpara" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l6-a05', 3, 6, 'WORD_WRITE', '{
  "id": "u3-l6-a05",
  "type": "WORD_WRITE",
  "prompt": { "title": "Escribiendo Palabras", "instruction": "Escribe el nombre de la imagen letra por letra" },
  "stimulus": { "text": "LIMÓN" },
  "interaction": { "word": "limón", "show_image": true },
  "evaluation": { "correct_answer": "limón" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l6-a06', 3, 6, 'WORD_WRITE', '{
  "id": "u3-l6-a06",
  "type": "WORD_WRITE",
  "prompt": { "title": "Escribiendo Palabras", "instruction": "Escribe el nombre de la imagen letra por letra" },
  "stimulus": { "text": "MOSCA" },
  "interaction": { "word": "mosca", "show_image": true },
  "evaluation": { "correct_answer": "mosca" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l6-a07', 3, 6, 'WORD_WRITE', '{
  "id": "u3-l6-a07",
  "type": "WORD_WRITE",
  "prompt": { "title": "Escribiendo Palabras", "instruction": "Escribe el nombre de la imagen letra por letra" },
  "stimulus": { "text": "QUESO" },
  "interaction": { "word": "queso", "show_image": true },
  "evaluation": { "correct_answer": "queso" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l6-a08', 3, 6, 'WORD_WRITE', '{
  "id": "u3-l6-a08",
  "type": "WORD_WRITE",
  "prompt": { "title": "Escribiendo Palabras", "instruction": "Escribe el nombre de la imagen letra por letra" },
  "stimulus": { "text": "DRAGÓN" },
  "interaction": { "word": "dragón", "show_image": true },
  "evaluation": { "correct_answer": "dragón" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb);


-- =========================================================================
-- LEVEL 7 — Rompecabezas Palabras Cortas (LETTER_SCRAMBLE) — 8 activities
-- Words: dona, cama, mono, pera, sopa, roca, bota, vaso
-- =========================================================================
INSERT INTO activities (id, unit, level, type, definition) VALUES

('u3-l7-a01', 3, 7, 'LETTER_SCRAMBLE', '{
  "id": "u3-l7-a01",
  "type": "LETTER_SCRAMBLE",
  "prompt": { "title": "Rompecabezas de Palabras", "instruction": "Selecciona las letras en orden para formar la palabra" },
  "stimulus": { "text": "DONA" },
  "interaction": { "word": "dona", "tile_count": 10 },
  "evaluation": { "correct_answer": "dona" },
  "feedback": { "on_correct": "¡Excelente! Formaste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l7-a02', 3, 7, 'LETTER_SCRAMBLE', '{
  "id": "u3-l7-a02",
  "type": "LETTER_SCRAMBLE",
  "prompt": { "title": "Rompecabezas de Palabras", "instruction": "Selecciona las letras en orden para formar la palabra" },
  "stimulus": { "text": "CAMA" },
  "interaction": { "word": "cama", "tile_count": 10 },
  "evaluation": { "correct_answer": "cama" },
  "feedback": { "on_correct": "¡Excelente! Formaste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l7-a03', 3, 7, 'LETTER_SCRAMBLE', '{
  "id": "u3-l7-a03",
  "type": "LETTER_SCRAMBLE",
  "prompt": { "title": "Rompecabezas de Palabras", "instruction": "Selecciona las letras en orden para formar la palabra" },
  "stimulus": { "text": "MONO" },
  "interaction": { "word": "mono", "tile_count": 10 },
  "evaluation": { "correct_answer": "mono" },
  "feedback": { "on_correct": "¡Excelente! Formaste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l7-a04', 3, 7, 'LETTER_SCRAMBLE', '{
  "id": "u3-l7-a04",
  "type": "LETTER_SCRAMBLE",
  "prompt": { "title": "Rompecabezas de Palabras", "instruction": "Selecciona las letras en orden para formar la palabra" },
  "stimulus": { "text": "PERA" },
  "interaction": { "word": "pera", "tile_count": 10 },
  "evaluation": { "correct_answer": "pera" },
  "feedback": { "on_correct": "¡Excelente! Formaste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l7-a05', 3, 7, 'LETTER_SCRAMBLE', '{
  "id": "u3-l7-a05",
  "type": "LETTER_SCRAMBLE",
  "prompt": { "title": "Rompecabezas de Palabras", "instruction": "Selecciona las letras en orden para formar la palabra" },
  "stimulus": { "text": "SOPA" },
  "interaction": { "word": "sopa", "tile_count": 10 },
  "evaluation": { "correct_answer": "sopa" },
  "feedback": { "on_correct": "¡Excelente! Formaste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l7-a06', 3, 7, 'LETTER_SCRAMBLE', '{
  "id": "u3-l7-a06",
  "type": "LETTER_SCRAMBLE",
  "prompt": { "title": "Rompecabezas de Palabras", "instruction": "Selecciona las letras en orden para formar la palabra" },
  "stimulus": { "text": "ROCA" },
  "interaction": { "word": "roca", "tile_count": 10 },
  "evaluation": { "correct_answer": "roca" },
  "feedback": { "on_correct": "¡Excelente! Formaste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l7-a07', 3, 7, 'LETTER_SCRAMBLE', '{
  "id": "u3-l7-a07",
  "type": "LETTER_SCRAMBLE",
  "prompt": { "title": "Rompecabezas de Palabras", "instruction": "Selecciona las letras en orden para formar la palabra" },
  "stimulus": { "text": "BOTA" },
  "interaction": { "word": "bota", "tile_count": 10 },
  "evaluation": { "correct_answer": "bota" },
  "feedback": { "on_correct": "¡Excelente! Formaste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l7-a08', 3, 7, 'LETTER_SCRAMBLE', '{
  "id": "u3-l7-a08",
  "type": "LETTER_SCRAMBLE",
  "prompt": { "title": "Rompecabezas de Palabras", "instruction": "Selecciona las letras en orden para formar la palabra" },
  "stimulus": { "text": "VASO" },
  "interaction": { "word": "vaso", "tile_count": 10 },
  "evaluation": { "correct_answer": "vaso" },
  "feedback": { "on_correct": "¡Excelente! Formaste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb);


-- =========================================================================
-- LEVEL 8 — Rompecabezas Palabras Largas (LETTER_SCRAMBLE) — 8 activities
-- Words: cerdo, filete, gusano, medalla, moneda, paleta, tijeras, tocino
-- =========================================================================
INSERT INTO activities (id, unit, level, type, definition) VALUES

('u3-l8-a01', 3, 8, 'LETTER_SCRAMBLE', '{
  "id": "u3-l8-a01",
  "type": "LETTER_SCRAMBLE",
  "prompt": { "title": "Rompecabezas de Palabras", "instruction": "Selecciona las letras en orden para formar la palabra" },
  "stimulus": { "text": "CERDO" },
  "interaction": { "word": "cerdo", "tile_count": 10 },
  "evaluation": { "correct_answer": "cerdo" },
  "feedback": { "on_correct": "¡Excelente! Formaste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l8-a02', 3, 8, 'LETTER_SCRAMBLE', '{
  "id": "u3-l8-a02",
  "type": "LETTER_SCRAMBLE",
  "prompt": { "title": "Rompecabezas de Palabras", "instruction": "Selecciona las letras en orden para formar la palabra" },
  "stimulus": { "text": "FILETE" },
  "interaction": { "word": "filete", "tile_count": 10 },
  "evaluation": { "correct_answer": "filete" },
  "feedback": { "on_correct": "¡Excelente! Formaste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l8-a03', 3, 8, 'LETTER_SCRAMBLE', '{
  "id": "u3-l8-a03",
  "type": "LETTER_SCRAMBLE",
  "prompt": { "title": "Rompecabezas de Palabras", "instruction": "Selecciona las letras en orden para formar la palabra" },
  "stimulus": { "text": "GUSANO" },
  "interaction": { "word": "gusano", "tile_count": 10 },
  "evaluation": { "correct_answer": "gusano" },
  "feedback": { "on_correct": "¡Excelente! Formaste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l8-a04', 3, 8, 'LETTER_SCRAMBLE', '{
  "id": "u3-l8-a04",
  "type": "LETTER_SCRAMBLE",
  "prompt": { "title": "Rompecabezas de Palabras", "instruction": "Selecciona las letras en orden para formar la palabra" },
  "stimulus": { "text": "MEDALLA" },
  "interaction": { "word": "medalla", "tile_count": 10 },
  "evaluation": { "correct_answer": "medalla" },
  "feedback": { "on_correct": "¡Excelente! Formaste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l8-a05', 3, 8, 'LETTER_SCRAMBLE', '{
  "id": "u3-l8-a05",
  "type": "LETTER_SCRAMBLE",
  "prompt": { "title": "Rompecabezas de Palabras", "instruction": "Selecciona las letras en orden para formar la palabra" },
  "stimulus": { "text": "MONEDA" },
  "interaction": { "word": "moneda", "tile_count": 10 },
  "evaluation": { "correct_answer": "moneda" },
  "feedback": { "on_correct": "¡Excelente! Formaste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l8-a06', 3, 8, 'LETTER_SCRAMBLE', '{
  "id": "u3-l8-a06",
  "type": "LETTER_SCRAMBLE",
  "prompt": { "title": "Rompecabezas de Palabras", "instruction": "Selecciona las letras en orden para formar la palabra" },
  "stimulus": { "text": "PALETA" },
  "interaction": { "word": "paleta", "tile_count": 10 },
  "evaluation": { "correct_answer": "paleta" },
  "feedback": { "on_correct": "¡Excelente! Formaste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l8-a07', 3, 8, 'LETTER_SCRAMBLE', '{
  "id": "u3-l8-a07",
  "type": "LETTER_SCRAMBLE",
  "prompt": { "title": "Rompecabezas de Palabras", "instruction": "Selecciona las letras en orden para formar la palabra" },
  "stimulus": { "text": "TIJERAS" },
  "interaction": { "word": "tijeras", "tile_count": 10 },
  "evaluation": { "correct_answer": "tijeras" },
  "feedback": { "on_correct": "¡Excelente! Formaste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l8-a08', 3, 8, 'LETTER_SCRAMBLE', '{
  "id": "u3-l8-a08",
  "type": "LETTER_SCRAMBLE",
  "prompt": { "title": "Rompecabezas de Palabras", "instruction": "Selecciona las letras en orden para formar la palabra" },
  "stimulus": { "text": "TOCINO" },
  "interaction": { "word": "tocino", "tile_count": 10 },
  "evaluation": { "correct_answer": "tocino" },
  "feedback": { "on_correct": "¡Excelente! Formaste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb);


-- =========================================================================
-- LEVEL 9 — Dictado de Palabras (WORD_WRITE) — 8 activities
-- Words: carne, jorobado, lápiz, leñador, muñeca, patineta, sonaja, pinocho
-- show_image: false (audio-based dictation)
-- =========================================================================
INSERT INTO activities (id, unit, level, type, definition) VALUES

('u3-l9-a01', 3, 9, 'WORD_WRITE', '{
  "id": "u3-l9-a01",
  "type": "WORD_WRITE",
  "prompt": { "title": "Dictado de Palabras", "instruction": "Escucha la palabra y escríbela letra por letra" },
  "stimulus": { "text": "Escucha la palabra" },
  "interaction": { "word": "carne", "show_image": false },
  "evaluation": { "correct_answer": "carne" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l9-a02', 3, 9, 'WORD_WRITE', '{
  "id": "u3-l9-a02",
  "type": "WORD_WRITE",
  "prompt": { "title": "Dictado de Palabras", "instruction": "Escucha la palabra y escríbela letra por letra" },
  "stimulus": { "text": "Escucha la palabra" },
  "interaction": { "word": "jorobado", "show_image": false },
  "evaluation": { "correct_answer": "jorobado" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l9-a03', 3, 9, 'WORD_WRITE', '{
  "id": "u3-l9-a03",
  "type": "WORD_WRITE",
  "prompt": { "title": "Dictado de Palabras", "instruction": "Escucha la palabra y escríbela letra por letra" },
  "stimulus": { "text": "Escucha la palabra" },
  "interaction": { "word": "lápiz", "show_image": false },
  "evaluation": { "correct_answer": "lápiz" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l9-a04', 3, 9, 'WORD_WRITE', '{
  "id": "u3-l9-a04",
  "type": "WORD_WRITE",
  "prompt": { "title": "Dictado de Palabras", "instruction": "Escucha la palabra y escríbela letra por letra" },
  "stimulus": { "text": "Escucha la palabra" },
  "interaction": { "word": "leñador", "show_image": false },
  "evaluation": { "correct_answer": "leñador" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l9-a05', 3, 9, 'WORD_WRITE', '{
  "id": "u3-l9-a05",
  "type": "WORD_WRITE",
  "prompt": { "title": "Dictado de Palabras", "instruction": "Escucha la palabra y escríbela letra por letra" },
  "stimulus": { "text": "Escucha la palabra" },
  "interaction": { "word": "muñeca", "show_image": false },
  "evaluation": { "correct_answer": "muñeca" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l9-a06', 3, 9, 'WORD_WRITE', '{
  "id": "u3-l9-a06",
  "type": "WORD_WRITE",
  "prompt": { "title": "Dictado de Palabras", "instruction": "Escucha la palabra y escríbela letra por letra" },
  "stimulus": { "text": "Escucha la palabra" },
  "interaction": { "word": "patineta", "show_image": false },
  "evaluation": { "correct_answer": "patineta" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l9-a07', 3, 9, 'WORD_WRITE', '{
  "id": "u3-l9-a07",
  "type": "WORD_WRITE",
  "prompt": { "title": "Dictado de Palabras", "instruction": "Escucha la palabra y escríbela letra por letra" },
  "stimulus": { "text": "Escucha la palabra" },
  "interaction": { "word": "sonaja", "show_image": false },
  "evaluation": { "correct_answer": "sonaja" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l9-a08', 3, 9, 'WORD_WRITE', '{
  "id": "u3-l9-a08",
  "type": "WORD_WRITE",
  "prompt": { "title": "Dictado de Palabras", "instruction": "Escucha la palabra y escríbela letra por letra" },
  "stimulus": { "text": "Escucha la palabra" },
  "interaction": { "word": "pinocho", "show_image": false },
  "evaluation": { "correct_answer": "pinocho" },
  "feedback": { "on_correct": "¡Muy bien! Escribiste la palabra correctamente.", "on_wrong": "Intenta de nuevo." },
  "settings": { "attempts_limit": 1 }
}'::jsonb);


-- =========================================================================
-- LEVEL 10 — Asociacion de Rimas (MATCH_RHYME) — 3 activities
-- 12 rhyme pairs split into 3 groups of 4
-- =========================================================================
INSERT INTO activities (id, unit, level, type, definition) VALUES

('u3-l10-a01', 3, 10, 'MATCH_RHYME', '{
  "id": "u3-l10-a01",
  "type": "MATCH_RHYME",
  "prompt": { "title": "Asociación de Rimas", "instruction": "Une cada imagen con su nombre y luego con la palabra que rima" },
  "stimulus": {},
  "interaction": {
    "items": [
      { "image_placeholder": "BOTELLA", "word": "botella", "rhyme": "ardilla" },
      { "image_placeholder": "CUNA", "word": "cuna", "rhyme": "ballena" },
      { "image_placeholder": "CERDO", "word": "cerdo", "rhyme": "dado" },
      { "image_placeholder": "OLMECA", "word": "olmeca", "rhyme": "muñeca" }
    ]
  },
  "evaluation": { "correct_answer": "all_matched" },
  "feedback": { "on_correct": "¡Excelente! Encontraste todas las rimas.", "on_wrong": "Sigue buscando las rimas." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l10-a02', 3, 10, 'MATCH_RHYME', '{
  "id": "u3-l10-a02",
  "type": "MATCH_RHYME",
  "prompt": { "title": "Asociación de Rimas", "instruction": "Une cada imagen con su nombre y luego con la palabra que rima" },
  "stimulus": {},
  "interaction": {
    "items": [
      { "image_placeholder": "PELOTA", "word": "pelota", "rhyme": "galleta" },
      { "image_placeholder": "MOLINO", "word": "molino", "rhyme": "tocino" },
      { "image_placeholder": "VENADO", "word": "venado", "rhyme": "jorobado" },
      { "image_placeholder": "VACA", "word": "vaca", "rhyme": "canica" }
    ]
  },
  "evaluation": { "correct_answer": "all_matched" },
  "feedback": { "on_correct": "¡Excelente! Encontraste todas las rimas.", "on_wrong": "Sigue buscando las rimas." },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l10-a03', 3, 10, 'MATCH_RHYME', '{
  "id": "u3-l10-a03",
  "type": "MATCH_RHYME",
  "prompt": { "title": "Asociación de Rimas", "instruction": "Une cada imagen con su nombre y luego con la palabra que rima" },
  "stimulus": {},
  "interaction": {
    "items": [
      { "image_placeholder": "GALLO", "word": "gallo", "rhyme": "caballo" },
      { "image_placeholder": "ENANO", "word": "enano", "rhyme": "gusano" },
      { "image_placeholder": "MONEDA", "word": "moneda", "rhyme": "mermelada" },
      { "image_placeholder": "CARRO", "word": "carro", "rhyme": "perro" }
    ]
  },
  "evaluation": { "correct_answer": "all_matched" },
  "feedback": { "on_correct": "¡Excelente! Encontraste todas las rimas.", "on_wrong": "Sigue buscando las rimas." },
  "settings": { "attempts_limit": 1 }
}'::jsonb);


-- =========================================================================
-- LEVEL 11 — Juego del Ahorcado (HANGMAN) — 8 activities
-- Words: goma, lupa, rata, nube, kilo, pala, taco, vino
-- =========================================================================
INSERT INTO activities (id, unit, level, type, definition) VALUES

('u3-l11-a01', 3, 11, 'HANGMAN', '{
  "id": "u3-l11-a01",
  "type": "HANGMAN",
  "prompt": { "title": "Juego del Ahorcado", "instruction": "Adivina la palabra letra por letra" },
  "stimulus": { "text": "Adivina la palabra" },
  "interaction": { "word": "goma", "max_errors": 10 },
  "evaluation": { "correct_answer": "goma" },
  "feedback": { "on_correct": "¡Adivinaste la palabra!", "on_wrong": "La palabra era: GOMA" },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l11-a02', 3, 11, 'HANGMAN', '{
  "id": "u3-l11-a02",
  "type": "HANGMAN",
  "prompt": { "title": "Juego del Ahorcado", "instruction": "Adivina la palabra letra por letra" },
  "stimulus": { "text": "Adivina la palabra" },
  "interaction": { "word": "lupa", "max_errors": 10 },
  "evaluation": { "correct_answer": "lupa" },
  "feedback": { "on_correct": "¡Adivinaste la palabra!", "on_wrong": "La palabra era: LUPA" },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l11-a03', 3, 11, 'HANGMAN', '{
  "id": "u3-l11-a03",
  "type": "HANGMAN",
  "prompt": { "title": "Juego del Ahorcado", "instruction": "Adivina la palabra letra por letra" },
  "stimulus": { "text": "Adivina la palabra" },
  "interaction": { "word": "rata", "max_errors": 10 },
  "evaluation": { "correct_answer": "rata" },
  "feedback": { "on_correct": "¡Adivinaste la palabra!", "on_wrong": "La palabra era: RATA" },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l11-a04', 3, 11, 'HANGMAN', '{
  "id": "u3-l11-a04",
  "type": "HANGMAN",
  "prompt": { "title": "Juego del Ahorcado", "instruction": "Adivina la palabra letra por letra" },
  "stimulus": { "text": "Adivina la palabra" },
  "interaction": { "word": "nube", "max_errors": 10 },
  "evaluation": { "correct_answer": "nube" },
  "feedback": { "on_correct": "¡Adivinaste la palabra!", "on_wrong": "La palabra era: NUBE" },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l11-a05', 3, 11, 'HANGMAN', '{
  "id": "u3-l11-a05",
  "type": "HANGMAN",
  "prompt": { "title": "Juego del Ahorcado", "instruction": "Adivina la palabra letra por letra" },
  "stimulus": { "text": "Adivina la palabra" },
  "interaction": { "word": "kilo", "max_errors": 10 },
  "evaluation": { "correct_answer": "kilo" },
  "feedback": { "on_correct": "¡Adivinaste la palabra!", "on_wrong": "La palabra era: KILO" },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l11-a06', 3, 11, 'HANGMAN', '{
  "id": "u3-l11-a06",
  "type": "HANGMAN",
  "prompt": { "title": "Juego del Ahorcado", "instruction": "Adivina la palabra letra por letra" },
  "stimulus": { "text": "Adivina la palabra" },
  "interaction": { "word": "pala", "max_errors": 10 },
  "evaluation": { "correct_answer": "pala" },
  "feedback": { "on_correct": "¡Adivinaste la palabra!", "on_wrong": "La palabra era: PALA" },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l11-a07', 3, 11, 'HANGMAN', '{
  "id": "u3-l11-a07",
  "type": "HANGMAN",
  "prompt": { "title": "Juego del Ahorcado", "instruction": "Adivina la palabra letra por letra" },
  "stimulus": { "text": "Adivina la palabra" },
  "interaction": { "word": "taco", "max_errors": 10 },
  "evaluation": { "correct_answer": "taco" },
  "feedback": { "on_correct": "¡Adivinaste la palabra!", "on_wrong": "La palabra era: TACO" },
  "settings": { "attempts_limit": 1 }
}'::jsonb),

('u3-l11-a08', 3, 11, 'HANGMAN', '{
  "id": "u3-l11-a08",
  "type": "HANGMAN",
  "prompt": { "title": "Juego del Ahorcado", "instruction": "Adivina la palabra letra por letra" },
  "stimulus": { "text": "Adivina la palabra" },
  "interaction": { "word": "vino", "max_errors": 10 },
  "evaluation": { "correct_answer": "vino" },
  "feedback": { "on_correct": "¡Adivinaste la palabra!", "on_wrong": "La palabra era: VINO" },
  "settings": { "attempts_limit": 1 }
}'::jsonb);

COMMIT;
