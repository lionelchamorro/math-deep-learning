# Math Deep Learning

Repositorio fuente de una coleccion de cinco volumenes sobre fundamentos matematicos, arquitecturas avanzadas y aplicaciones de deep learning. Cada volumen conserva sus fuentes LaTeX originales y el PDF incluido en el ZIP de origen.

## Estructura

- `volumes/vol-i`: Math & Deep Learning, Volumen I.
- `volumes/vol-ii`: Arquitecturas avanzadas, Volumen II.
- `volumes/vol-iii`: Deep Reinforcement Learning, Volumen III.
- `volumes/vol-iv`: Procesamiento del Lenguaje Natural, Volumen IV.
- `volumes/vol-v`: Graph Theory & Deep Learning, Volumen V.
- `scripts/build_all.sh`: recompila todos los volumenes desde LaTeX y genera el PDF conjunto.
- `scripts/combine_prebuilt.sh`: une los PDFs ya incluidos, util para builds locales sin TeX Live.
- `.github/workflows/build-pdf.yml`: workflow de GitHub Actions que publica el PDF conjunto como artifact.

## Build local desde fuentes

Requiere `latexmk`, `xelatex` y `pdfunite`.

```bash
scripts/build_all.sh
```

El resultado queda en:

```text
build/Especializacion_DL_Completa.pdf
```

## Build local rapido desde PDFs incluidos

Requiere solo `pdfunite`.

```bash
scripts/combine_prebuilt.sh
```

Este modo no recompila LaTeX; solo concatena los PDFs que venian en los ZIP originales.
