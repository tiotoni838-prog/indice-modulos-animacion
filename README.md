# Índice de módulos de gestos y animación

App hecha en Flutter para consultar el índice de módulos de Carlos: **14 emotes** (carpeta `12_emotes` de Drive) y **3 accesorios de arma** que estaban en la lista original de 17 archivos, más el **material relacionado** que aún no tiene módulo asignado.

Funciona con el mismo código en **Android, Windows, Linux, web, macOS e iOS**.

## Descargar

Cuando el flujo de trabajo está activo (ver más abajo), cada cambio en `main` compila la app para todas las plataformas. Los archivos quedan en la pestaña **Actions** (artefactos de la última ejecución) y, cuando se publica una etiqueta `v*`, en **Releases**:

- https://github.com/tiotoni838-prog/indice-modulos-animacion/releases

| Plataforma | Archivo | Cómo instalarla |
|---|---|---|
| Android | `indice-modulos-android.apk` | Ábrelo en el teléfono y permite instalar apps de origen desconocido. |
| Windows | `indice-modulos-windows.zip` | Descomprime y ejecuta `indice_modulos_animacion.exe`. |
| Linux | `indice-modulos-linux.tar.gz` | Descomprime y ejecuta `bundle/indice_modulos_animacion`. |
| Web | `indice-modulos-web.zip` | Descomprime y sirve la carpeta (o súbela a cualquier hosting estático). |
| macOS | `indice-modulos-macos.zip` | Descomprime y abre la app (sin firma de desarrollador). |
| iOS | `indice-modulos-ios-sin-firmar.zip` | Es una app sin firmar: para instalarla hace falta firmarla con Xcode/cuenta de desarrollador. |

## Qué incluye

- **17 archivos del índice**: 14 emotes y 3 accesorios de arma (Mira, Cargador, Módulo).
- **Búsqueda** por nombre, tipo, archivo o número.
- **Filtros por tipo**: Baile, Saludo, Gesto rápido, Celebración, Cargador, Pose, Burla suave, Mira.
- **Vista por número o por tipo** (orden de categorías: Baile, Saludo, Gesto rápido, Celebración, Cargador, Pose, Burla suave, Mira).
- Ficha de cada módulo con rareza, duración, sonido, archivo exacto, nota y botón para abrir el documento de Drive o copiar el enlace.
- **Material relacionado** (audio de narración y dos videos del 21 dic 2026), sin módulo asignado.

### Regla importante

El total de la secuencia todavía no está confirmado, así que la app **no marca números ausentes como "faltantes"**. Solo muestra lo que existe.

### Choques de nomenclatura registrados

- El número **01** aparece dos veces: `01_saludo_1.md` (emote) y `01_mira_punto-1x.md` (accesorio).
- `16_cargador_ligero.md` no lleva el número al final del nombre.
- `38_modulo_cargador-de-pulso.md` usa "modulo" y es un accesorio, no un emote.

## Actualizar los datos

Todo el índice vive en `lib/data/modulos.dart`. Para añadir un módulo, agrega una línea a la lista `modulos` con número, tipo, archivo, título, rareza, duración, sonido y el `fileId` de Drive.

## Compilar en tu computadora

Necesitas Flutter instalado (canal estable):

```bash
flutter create --platforms=android,windows,linux,web,macos,ios --project-name indice_modulos_animacion --org com.carlosholguin .
flutter pub get
flutter run                 # en el dispositivo o escritorio que elijas
flutter build apk --release # Android
```

Las carpetas de plataforma (`android/`, `windows/`, `linux/`, `macos/`, `ios/`, `web/`) no se guardan en el repositorio: las genera `flutter create` en cada compilación para que siempre coincidan con la versión de Flutter.

## Publicar una versión

```bash
git tag v1.0.0
git push origin v1.0.0
```

Eso crea la release con todos los archivos descargables.

## Datos

Tomados de Drive (cuenta tiotoni388@gmail.com) el 31 de diciembre de 2026: carpeta `12_emotes` (id `1-diQtx3B5w1rrby3d6CYx3vEgfUXi-rw`) y los documentos enlazados en la app.


## Activar la compilación automática (un paso manual)

El flujo de compilación está en `workflows/compilar.yml`, pero GitHub no deja que una app escriba dentro de `.github/workflows/` sin permiso de workflows. Para activarlo:

1. Abre https://github.com/tiotoni838-prog/indice-modulos-animacion
2. **Add file → Create new file**
3. Nombre del archivo: `.github/workflows/compilar.yml`
4. Copia todo el contenido de `workflows/compilar.yml` y pégalo.
5. **Commit changes**. Con eso, cada push a `main` compila Android, web, Linux, Windows, macOS e iOS.
