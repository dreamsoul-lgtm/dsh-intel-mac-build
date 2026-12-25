# DeepSeek Harness Desktop · versión para Intel Mac

[![Build & Release](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/actions/workflows/release.yml/badge.svg)](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/actions/workflows/release.yml)
[![Latest Release](https://img.shields.io/github/v/release/dreamsoul-lgtm/dsh-intel-mac-build?display_name=tag&sort=semver)](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/releases/latest)
[![Platform](https://img.shields.io/badge/platform-macOS%20x64-000000?logo=apple&logoColor=white)](#requisitos)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

[简体中文](README.md) · [English](README.en.md) · [Русский](README.ru.md) · [Français](README.fr.md) · **Español**

**Compilaciones no oficiales y actualizadas continuamente de DeepSeek Harness Desktop para macOS x64 (Intel), sin firmar**, compiladas desde el código fuente oficial (licencia MIT) mediante GitHub Actions en un runner de macOS Intel.

[Descargar la última versión](#descarga) · [Guía de instalación (chino)](docs/INSTALL.md) · [Notas de compilación (chino)](docs/BUILD.md) · [Registro de cambios](CHANGELOG.md)

> [!IMPORTANT]
> Esta es una **compilación comunitaria no oficial**, no una versión publicada por DeepSeek. El DMG **no está firmado con Developer ID ni notarizado por Apple**; en el primer inicio, Gatekeeper pedirá una aprobación manual única.

## ¿Por qué este proyecto?

DeepSeek Harness Desktop solo se distribuye oficialmente para **Apple Silicon**. La CDN oficial aún aloja un DMG antiguo para Intel x64 de octubre de 2026, demasiado desactualizado para seguir el ritmo del ecosistema de plugins y del runtime. El código fuente oficial ya incluye un objetivo de empaquetado `mac-x64`, así que este repositorio lo compila desde las fuentes más recientes y publica el resultado automáticamente.

## Descarga

Ve a **[Releases · última versión](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/releases/latest)**:

| Archivo | Descripción |
|---|---|
| `deepseek-harness-<versión>-mac-x64-unsigned.dmg` | Imagen de instalación para Intel Mac (sin firmar) |
| `SHA256SUMS.txt` | Sumas de verificación SHA-256 |

Versión actual: **v0.3.0-rc.5** (etiqueta de código fuente `dsh-v0.3.0-rc.5`)

- Archivo: `deepseek-harness-0.3.0-rc.5-mac-x64-unsigned.dmg`
- Tamaño: 310 975 041 bytes (296,57 MB)
- SHA-256: `85393f3bef733061aab6dda260bb8c9283b35793c5c850aa859344c58a6d6b33`
- Compilado: 2026-12-25 · ejecución de Actions `51701665044` · `macos-26-intel`
- Firma: ninguna (ad-hoc / sin Developer ID ni notarización)

## Requisitos

- **Mac Intel** (x86_64)
- macOS 13 Ventura o posterior (se recomienda 14/15)
- Alrededor de 4 GB de espacio libre en disco
- Acceso de red a la API de DeepSeek o a tu proveedor compatible con OpenAI

> Los usuarios de Apple Silicon (serie M) deben usar la versión oficial para arm64.

## Instalación

1. Verifica la suma de comprobación:
   ```bash
   shasum -a 256 -c SHA256SUMS.txt
   # o bien: shasum -a 256 deepseek-harness-0.3.0-rc.5-mac-x64-unsigned.dmg
   ```
2. Abre el DMG y arrastra **DeepSeek Harness** a la carpeta `Aplicaciones` (`Applications`).
3. Primer inicio: en `Aplicaciones`, haz clic derecho en la aplicación → **Abrir** → **Abrir**. Si macOS sigue bloqueándola:
   ```bash
   xattr -dr com.apple.quarantine "/Applications/DeepSeek Harness.app"
   ```
   También puedes permitirla en **Ajustes del Sistema → Privacidad y seguridad**.
4. Inicia la aplicación y configura tu proveedor de modelos con el asistente.

Si macOS dice que la aplicación está «dañada», normalmente no significa que el instalador esté corrupto, sino que es el efecto de la cuarentena sobre una app sin notarizar. Ejecuta el comando `xattr` anterior y, si tienes dudas, compara el SHA-256.

## Qué incluye y limitaciones conocidas

**Incluye:** la aplicación completa DSH Desktop 0.3.0-rc.5, el runtime integrado (Node, pnpm, dsh Host), la configuración de proveedores de modelos, el CLI integrado, el sistema de plugins y los recursos de interfaz localizados; todo compilado desde la misma etiqueta de código fuente que la versión oficial.

**Limitaciones:**

- Sin firmar ni notarizar (solo firma ad-hoc); se requiere aprobar Gatekeeper en el primer inicio.
- **Sin actualización automática integrada**: descarga las nuevas versiones desde este repositorio.
- **Sin helper de Computer Use para macOS notarizado**; la automatización del escritorio puede no estar disponible. El sistema de plugins no se ve afectado.
- Solo Intel x64; los usuarios de Apple Silicon deben preferir la compilación oficial arm64.
- Las versiones de origen pueden ser alpha/rc; la actualización automática sigue la última Release de origen.

## Actualizaciones continuas

Un flujo de trabajo programado de GitHub Actions revisa las releases de origen **cada lunes a las 02:00 UTC** (y también puede lanzarse manualmente con cualquier etiqueta `dsh-v*`):

1. Resuelve la última etiqueta de release de origen `dsh-v*`;
2. Omite la compilación si ya existe una release para esa versión;
3. Compila `package:desktop:mac:x64:unsigned` en un runner `macos-26-intel` limpio;
4. Publica una GitHub Release con la etiqueta `mac-x64-v<versión>`, el DMG, `SHA256SUMS.txt`, instrucciones y sumas de verificación.

Consulta [docs/BUILD.md](docs/BUILD.md) (en chino) para más detalles y para reproducir la compilación.

## Compilación local

En un Mac Intel, ejecuta [`scripts/build-on-intel-mac.command`](scripts/build-on-intel-mac.command). El script instala Node.js 24.22.3 + pnpm 11.28.5 portables en `~/dsh-build` (sin sudo), clona la etiqueta de origen fijada, compila el DMG sin firmar y lo copia al Escritorio.

## Licencia y descargo de responsabilidad

Proyecto comunitario no oficial, sin afiliación ni respaldo de DeepSeek. DeepSeek Harness está bajo licencia MIT; los flujos de trabajo, scripts y documentación de este repositorio también se publican bajo licencia MIT. No presentes estas compilaciones como versiones oficiales firmadas. Úsalas bajo tu propio riesgo y respeta las condiciones de uso del proyecto de origen y de los servicios de modelos.
