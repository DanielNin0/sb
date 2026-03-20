# Unidad 3: Nivel Silábico Alfabético — Descripción de Actividades

> Análisis basado en el código fuente descompilado (`Sialen.decompiled.cs`).

---

## Elementos comunes a todas las actividades

Todas las actividades de esta unidad comparten los siguientes elementos de interfaz y comportamiento:

- **Mascota:** anima las instrucciones en audio al inicio. Se puede hacer clic en ella para repetirlas.
- **Bocina (`imgBocina`):** reproduce el sonido de la palabra actual (cuando existe).
- **Flechas siguiente / anterior (`imgSiguiente`, `imgAnterior`):** navegan entre los ítems.
- **Reiniciar (`imgReiniciar`):** desordena las palabras aleatoriamente y vuelve al inicio.
- **Fin (`imgFin`):** cierra la actividad. También se activa con la tecla **Enter**.
- **Cursor de espera:** mientras la mascota habla, la interacción está bloqueada (`hablando = true`).
- **Ignorar acentos:** todas las comparaciones de letras usan `EliminaAsentos()` / `EliminaAsentosPalabra()`.

---

## 1. Asociación de Palabras Largas

**Clase:** `AsociacionPalabrasLargas` — línea 17626
**Datos:** `#PalabrasLargasRima1#` y `#PalabrasLargasRima2#` de `N3Palabras.txt`

### Descripción
El alumno relaciona imágenes con sus nombres y luego une ese nombre con otra palabra que rima con él.

### Pantalla
- **4 imágenes** (`imgImagen1`–`imgImagen4`) a la derecha
- **4 palabras columna izquierda** (`lblPalabra1`–`lblPalabra4`): nombres de las imágenes
- **4 palabras columna derecha** (`lblPalabra5`–`lblPalabra8`): palabras que pueden rimar
- **Línea de relación** (`lineaRelacion`) dibujada sobre un Canvas

### Mecánica paso a paso
1. El alumno hace clic en una **imagen** (se registra `numImagenSeleccionada`)
2. Hace clic en la **palabra de la columna izquierda** que corresponde a esa imagen
   - Si la palabra es correcta → se dibuja una línea OrangeRed de la imagen a la palabra
   - Si es incorrecta → `Fracaso()` (sonido/animación de error)
3. Hace clic en la **palabra de la columna derecha** que rima con la imagen seleccionada
   - La rima se verifica comparando la `UltimaSilaba()` de ambas palabras (sin acentos)
   - Si rima → se dibuja una segunda línea de la palabra izquierda a la derecha
   - Los tres elementos (imagen, palabra1, palabra2) quedan deshabilitados
4. Al relacionar los 4 pares → aparece botón siguiente

### Validación de rima
```
UltimaSilaba(palabra1) == UltimaSilaba(palabra2)  // ignorando acentos
```

---

## 2. Complementando Palabras Cortas

**Clase:** `ComplementandoPalabrasCortas` — línea 31591
**Datos:** `#PalabrasCortas#` de `N3Palabras.txt`

### Descripción
Se muestra una imagen con su nombre parcialmente escrito. El alumno completa las letras faltantes usando el teclado.

### Pantalla
- **1 imagen** (`imgImagen`)
- **5 huecos** (`lblLetra1`–`lblLetra5`): algunas letras ya visibles, otras como `_`
- **Bocina** para repetir el sonido de la palabra

### Mecánica
1. Al cargar, `FormarPalabra()` decide aleatoriamente qué letras mostrar y cuáles ocultar (`_`)
   - Decisión al azar: each letter has 50% chance of being shown or hidden
   - **Condición de validez:** siempre debe haber al menos 1 letra visible y al menos 2 ocultas. Si no se cumple, se regenera
2. Se reproduce el audio de la palabra automáticamente
3. El alumno presiona teclas del teclado para rellenar los `_`
   - Si la letra pertenece a un hueco vacío en la posición correcta → se coloca
   - Si la letra no corresponde → no pasa nada (sin penalización)
4. Al completar la palabra → `Exito()` (sonido/animación de éxito)
5. Avanza al siguiente ítem con la flecha (o reinicia el set)

---

## 3. Complementando Palabras Largas

**Clase:** `ComplementandoPalabrasLargas` — línea 28706
**Datos:** `#PalabrasLargas#` de `N3Palabras.txt`

### Descripción
Igual que **Complementando Palabras Cortas** pero para palabras largas.

### Diferencias respecto a la versión corta
- **8 huecos** (`lblLetra1`–`lblLetra8`) en lugar de 5
- `FormarPalabra()` incluye manejo de **grafemas compuestos**: `ll`, `rr`, `ch` se tratan como una sola unidad; si se decide ocultar/mostrar, ambas letras se ocultan/muestran juntas
- La condición de regeneración también considera palabras largas: `contadorFalse == length - 1` además de los demás casos

---

## 4. Correspondencia Palabra-Imagen

**Clase:** `CorrespondienciaPalabraImagen` — línea 15263
**Datos:** `#PalabrasLargas#` de `N3Palabras.txt`

### Descripción
El alumno une con una línea cada imagen con su nombre escrito.

### Pantalla
- **4 imágenes** (`imgImagen1`–`imgImagen4`) a la derecha
- **4 palabras** (`lblPalabra1`–`lblPalabra4`) a la izquierda
- **Canvas** para dibujar líneas de relación

### Mecánica paso a paso
1. Se muestran 4 imágenes y 4 palabras (en orden aleatorio independiente)
2. El alumno hace clic en una **imagen** (queda resaltada)
3. Hace clic en la **palabra** que cree que corresponde
   - Si es correcta → se dibuja una línea OrangeRed de la imagen a la palabra; ambos quedan deshabilitados
   - Si es incorrecta → `Fracaso()` y se deselecciona todo
4. Al relacionar los 4 pares → aparece botón siguiente

### Orden de elección
El alumno puede hacer clic primero en la imagen o primero en la palabra (el código acepta ambos órdenes gracias a los flags `imagenSeleccionada` y `palabraSeleccionada`).

---

## 5. Dictado de Palabras

**Clase:** `DictadoPalabras` — línea 16899
**Datos:** `#PalabrasLargas#` de `N3Palabras.txt`

### Descripción
El alumno **escucha** la palabra y la escribe completa con el teclado, sin ver la imagen como guía visual inicial.

### Pantalla
- **1 imagen** (`imgImagen`)
- **8 huecos vacíos** (`lblLetra1`–`lblLetra8`)
- **Bocina** para repetir el sonido

### Mecánica
1. Al cargar la actividad, la palabra se reproduce en audio automáticamente
2. Los 8 huecos comienzan completamente vacíos (`LimpiarLetras()`, sin `FormarPalabra()`)
3. El alumno escribe la palabra letra por letra con el teclado
   - Las letras se colocan en orden secuencial en los huecos disponibles
4. Al completar la palabra correctamente → `Exito()`
5. El orden de presentación de palabras sigue un ordenamiento específico (`OrdenarPalabras()` con array `Numeros`), no aleatorio puro

### Diferencia clave con "Escribiendo Palabras"
En Dictado **no se ve** la imagen al empezar; la clave es el sonido. En Escribiendo, la imagen siempre está visible como referencia.

---

## 6. Escribiendo Palabras Cortas

**Clase:** `EscribiendoPalabrasCortas` — línea 38189
**Datos:** `#PalabrasCortas#` de `N3Palabras.txt`

### Descripción
El alumno ve una imagen y escribe su nombre completo con el teclado.

### Pantalla
- **1 imagen** (`imgImagen`) visible desde el inicio
- **5 huecos vacíos** (`lblLetra1`–`lblLetra5`)
- **Bocina** para escuchar el nombre de la imagen

### Mecánica
1. Se muestra la imagen y se reproduce su sonido automáticamente
2. Todos los huecos comienzan vacíos
3. El alumno escribe el nombre con el teclado, letra por letra
   - Las letras se colocan en los huecos en orden
   - No hay penalización por letras incorrectas; simplemente no se colocan
4. Al completar la palabra → `Exito()`
5. Las palabras se presentan en **orden aleatorio** (`DesordenarVector()`)

---

## 7. Escribiendo Palabras Largas

**Clase:** `EscribiendoPalabrasLargas` — línea 33072
**Datos:** `#PalabrasLargas#` de `N3Palabras.txt`

### Descripción
Igual que **Escribiendo Palabras Cortas** pero para palabras largas.

### Diferencias respecto a la versión corta
- **8 huecos** (`lblLetra1`–`lblLetra8`) en lugar de 5
- Usa la lista `#PalabrasLargas#` (palabras de 5 a 8 letras)

---

## 8. Palabra en Desorden

**Clase:** `PalabraDesorden` — línea 56
**Datos:** `#PalabraDesorden#` de `N3Palabras.txt`

### Descripción
Se presentan las letras de una palabra mezcladas (más algunas letras trampa). El alumno debe seleccionar las letras en el orden correcto para formar la palabra.

### Pantalla
- **1 imagen** (`imgImagen`)
- **8 huecos destino** (`lblLetra1`–`lblLetra8`): donde se armará la palabra
- **10 fichas mezcladas** (`lblRompeCabezas1`–`lblRompeCabezas10`): letras que se pueden seleccionar
- **Bocina**

### Composición de las 10 fichas
- Todas las letras reales de la palabra (en posiciones aleatorias)
- Relleno con letras extra hasta completar 10 fichas (letras trampa generadas con `LetrasExtras`)

### Mecánica
1. Se muestra la imagen y se reproduce el audio de la palabra
2. El alumno hace clic en una ficha (`lblRompeCabezas`) con una letra
   - Si esa letra pertenece a la palabra en la posición correcta siguiente → se coloca en el hueco correspondiente; la ficha se pone gris y se deshabilita
   - Si es incorrecta → no pasa nada (la ficha sigue disponible)
3. Al completar la palabra correctamente → `Exito()`

---

## 9. Rompecabezas Palabras Cortas

**Clase:** `RompecabezasPalabrasCortas` — línea 16026
**Datos:** `#RompecabezasPalabrasCortas#` de `N3Palabras.txt`

### Descripción
Igual que **Palabra en Desorden** pero diseñado para palabras cortas (4–5 letras).

### Pantalla
- **1 imagen** (`imgImagen`)
- **5 huecos destino** (`lblLetra1`–`lblLetra5`)
- **10 fichas** (`lblRompeCabezas1`–`lblRompeCabezas10`) con letras mezcladas
- **Bocina**

### Mecánica
Idéntica a **Palabra en Desorden**. La diferencia está solo en la longitud de la palabra y el número de huecos activos (5 en lugar de 8).

---

## 10. Rompecabezas Palabras Largas

**Clase:** `RompecabezasPalabrasLargas` — línea 11411
**Datos:** `#RompecabezasPalabrasLargas#` de `N3Palabras.txt`

### Descripción
Igual que **Rompecabezas Palabras Cortas** pero para palabras largas (5–8 letras).

### Pantalla
- **1 imagen** (`imgImagen`)
- **8 huecos destino** (`lblLetra1`–`lblLetra8`)
- **10 fichas** (`lblRompeCabezas1`–`lblRompeCabezas10`)
- **Bocina**

### Mecánica
Idéntica a Rompecabezas Palabras Cortas. Solo cambia la fuente de datos y el número de huecos activos.

---

## 11. Selección de Palabras

**Clase:** `SeleccionPalabras` — línea 3418
**Datos:** `#SeleccionPalabras#` de `N3Palabras.txt`

### Descripción
Se muestra una imagen junto a 4 opciones de palabras escritas. El alumno selecciona la que corresponde correctamente a la imagen.

### Formato del archivo de datos
La sección `#SeleccionPalabras#` mezcla dos tipos de entradas:
- **Imágenes** (con extensión `.png`): representan las imágenes a mostrar
- **Texto sin extensión**: representan las opciones de respuesta (correcta + distractores)

`FormarVectores()` los separa en dos vectores internos al cargar.

### Pantalla
- **1 imagen** (`imgImagen`)
- **4 opciones de texto** (`lblPalabra1`–`lblPalabra4`)

### Mecánica
1. Se muestra la imagen y 4 opciones (la correcta + 3 distractores)
2. El alumno hace clic en una etiqueta de texto
   - Si es la correcta → la etiqueta se resalta en **GreenYellow** y se avanza al siguiente ítem
   - Si es incorrecta → no pasa nada (sin penalización explícita)
3. Las palabras se presentan en **orden aleatorio**

---

## 12. Juego del Ahorcado

**Clase:** `JuegoAhorcado` — línea 33784
**Datos:** `#PalabrasCortas#` de `N3Palabras.txt`

### Descripción
Juego del ahorcado clásico. El alumno debe adivinar una palabra letra por letra; al cometer 10 errores, pierde.

### Pantalla
- **8 huecos** (`lblLetra1`–`lblLetra8`): uno por cada letra de la palabra
- **10 piezas del ahorcado** (`imgPieza1`–`imgPieza10`): se van mostrando al cometer errores
- **Letras ya utilizadas** (`txtGrafiasUtilizadas`): registro de letras probadas
- **Bocina** para escuchar el sonido completo de la palabra (pista)

### Mecánica
1. Se muestra una palabra oculta (todos los huecos vacíos) elegida aleatoriamente
2. El alumno presiona teclas del teclado para adivinar letras
   - **Acierto:** la letra aparece en todos los huecos donde corresponde; se agrega a `txtGrafiasUtilizadas`
   - **Error (letra nueva incorrecta):** `contadorErrores++` → `DibujarColgado()` añade una pieza del ahorcado; la letra se agrega a `txtGrafiasUtilizadas`
   - **Letra ya usada:** no pasa nada (no cuenta como error adicional)
3. **Victoria:** al revelar todas las letras → `Exito()` (hilo separado)
4. **Derrota:** al llegar a 10 errores → `Fracaso()` + `Respuesta()` que muestra la palabra correcta
5. Los acentos se ignoran en la comparación: adivinar `o` revela `ó`
6. Las palabras se presentan en **orden aleatorio** (`DesordenarVector()`)

### Máximo de intentos fallidos: **10**

---

## Resumen comparativo

| # | Actividad | Datos usados | Interacción | Huecos |
|---|-----------|-------------|-------------|--------|
| 1 | Asociación de Palabras Largas | PalabrasLargasRima1 + Rima2 | Clic (unir con línea) | — |
| 2 | Complementando Palabras Cortas | PalabrasCortas | Teclado (letras faltantes) | 5 |
| 3 | Complementando Palabras Largas | PalabrasLargas | Teclado (letras faltantes) | 8 |
| 4 | Correspondencia Palabra-Imagen | PalabrasLargas | Clic (unir imagen-texto) | — |
| 5 | Dictado de Palabras | PalabrasLargas | Teclado (escucha y escribe) | 8 |
| 6 | Escribiendo Palabras Cortas | PalabrasCortas | Teclado (ve imagen y escribe) | 5 |
| 7 | Escribiendo Palabras Largas | PalabrasLargas | Teclado (ve imagen y escribe) | 8 |
| 8 | Palabra en Desorden | PalabraDesorden | Clic en fichas | 8 |
| 9 | Rompecabezas Palabras Cortas | RompecabezasPalabrasCortas | Clic en fichas | 5 |
| 10 | Rompecabezas Palabras Largas | RompecabezasPalabrasLargas | Clic en fichas | 8 |
| 11 | Selección de Palabras | SeleccionPalabras | Clic (opción múltiple) | — |
| 12 | Juego del Ahorcado | PalabrasCortas | Teclado (letra por letra) | 8 |
