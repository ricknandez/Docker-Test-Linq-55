
# Parcial 2 – RA1: Documentación y Automatización de Pruebas (Linting HTML/CSS)

Este repositorio demuestra **automatización de pruebas de linting** para **HTML** y **CSS**, ejecutadas **localmente**, en **Docker** y en **GitHub Actions**.

## Estructura
```
.
├─ src/                # Código fuente de la página
│  ├─ index.html
│  └─ styles.css
├─ .htmlhintrc         # Reglas de HTMLHint
├─ .stylelintrc.json   # Reglas de Stylelint
├─ Dockerfile          # Linting dentro de contenedor
├─ package.json        # Scripts npm
└─ .github/workflows/ci.yml  # Pipeline CI
```

## Uso local
```bash
npm ci
npm run lint          # corre HTMLHint y Stylelint
```

## Uso con Docker
```bash
docker build -t linting .
docker run --rm -v $PWD:/app linting
```

## CI en GitHub Actions
Cada **push** y **pull request** dispara el workflow `ci.yml` que:
1) Instala dependencias (`npm ci`)
2) Ejecuta `htmlhint` y `stylelint`
3) Falla si se detectan errores

## Evidencias
- Logs del job en la pestaña **Actions**
- Badges sugeridos (agrega en README cuando publiques el repo):
```
![CI](https://img.shields.io/github/actions/workflow/status/<usuario>/<repo>/ci.yml?branch=main)
```

## Buenas prácticas incluidas
- Separación de **código** (`src/`) y **configuración** (archivos de linters)
- Reglas estándar (Stylelint Standard) + reglas HTML esenciales
- Ejecución reproducible con Docker y CI
```