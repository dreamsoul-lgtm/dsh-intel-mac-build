# DeepSeek Harness Desktop · version Intel Mac

[![Build & Release](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/actions/workflows/release.yml/badge.svg)](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/actions/workflows/release.yml)
[![Latest Release](https://img.shields.io/github/v/release/dreamsoul-lgtm/dsh-intel-mac-build?display_name=tag&sort=semver)](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/releases/latest)
[![Platform](https://img.shields.io/badge/platform-macOS%20x64-000000?logo=apple&logoColor=white)](#prérequis)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

[简体中文](README.md) · [English](README.en.md) · [Русский](README.ru.md) · **Français** · [Español](README.es.md)

**Builds non officielles et mises à jour en continu de DeepSeek Harness Desktop pour macOS x64 (Intel), non signées**, compilées à partir du code source officiel sous licence MIT par GitHub Actions sur un runner macOS Intel.

[Télécharger la dernière version](#téléchargement) · [Guide d’installation (chinois)](docs/INSTALL.md) · [Notes de build (chinois)](docs/BUILD.md) · [Journal des modifications](CHANGELOG.md)

> [!IMPORTANT]
> Il s’agit d’une **build communautaire non officielle**, et non d’une version publiée par DeepSeek. Le DMG n’est **ni signé avec un certificat Developer ID, ni notarié par Apple**. Au premier lancement, Gatekeeper demandera une validation manuelle unique.

## Pourquoi ce projet ?

DeepSeek Harness Desktop n’est officiellement distribué que pour **Apple Silicon**. Le CDN officiel héberge encore un ancien DMG Intel x64 d’octobre 2026, trop ancien pour suivre l’écosystème des plugins et du runtime. Le code source officiel fournit déjà une cible de packaging `mac-x64` : ce dépôt la compile depuis les sources les plus récentes et publie automatiquement le résultat.

## Téléchargement

Rendez-vous sur **[Releases · dernière version](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/releases/latest)** :

| Fichier | Description |
|---|---|
| `deepseek-harness-<version>-mac-x64-unsigned.dmg` | Image d’installation pour Intel Mac (non signée) |
| `SHA256SUMS.txt` | Sommes de contrôle SHA-256 |

Version actuelle : **v0.3.0-rc.5** (tag source `dsh-v0.3.0-rc.5`)

- Fichier : `deepseek-harness-0.3.0-rc.5-mac-x64-unsigned.dmg`
- Taille : 310 975 041 octets (296,57 Mo)
- SHA-256 : `85393f3bef733061aab6dda260bb8c9283b35793c5c850aa859344c58a6d6b33`
- Compilé le : 2026-12-25 · run Actions `51701665044` · `macos-26-intel`
- Signature : aucune (ad-hoc / sans Developer ID ni notarisation)

## Prérequis

- **Mac Intel** (x86_64)
- macOS 13 Ventura ou version ultérieure (14/15 recommandé)
- Environ 4 Go d’espace disque libre
- Accès réseau à l’API DeepSeek ou à votre fournisseur compatible OpenAI

> Les utilisateurs d’Apple Silicon (série M) doivent utiliser la version officielle arm64.

## Installation

1. Vérifiez la somme de contrôle :
   ```bash
   shasum -a 256 -c SHA256SUMS.txt
   # ou : shasum -a 256 deepseek-harness-0.3.0-rc.5-mac-x64-unsigned.dmg
   ```
2. Ouvrez le DMG et glissez **DeepSeek Harness** dans le dossier `Applications`.
3. Premier lancement : dans `Applications`, faites un clic droit sur l’application → **Ouvrir** → **Ouvrir**. Si macOS bloque toujours :
   ```bash
   xattr -dr com.apple.quarantine "/Applications/DeepSeek Harness.app"
   ```
   Vous pouvez aussi l’autoriser dans **Réglages Système → Confidentialité et sécurité**.
4. Lancez l’application et configurez votre fournisseur de modèle dans l’assistant.

Si macOS indique que l’application est « endommagée », le DMG n’est généralement pas corrompu : c’est l’effet du quarantaine sur une application non notariée. Exécutez la commande `xattr` ci-dessus et vérifiez le SHA-256 en cas de doute.

## Contenu et limites connues

**Inclus :** l’application complète DSH Desktop 0.3.0-rc.5, le runtime intégré (Node, pnpm, dsh Host), la configuration des fournisseurs de modèles, le CLI intégré, le système de plugins et les ressources d’interface localisées — compilés depuis le même tag source que la version officielle.

**Limites :**

- Non signé et non notarié (signature ad-hoc uniquement) ; validation Gatekeeper requise au premier lancement.
- **Pas de mise à jour automatique intégrée** — téléchargez les nouvelles versions depuis ce dépôt.
- **Pas de helper macOS notarié pour Computer Use** ; le contrôle du bureau peut être indisponible. Le système de plugins n’est pas affecté.
- Intel x64 uniquement ; les utilisateurs d’Apple Silicon doivent préférer la build officielle arm64.
- Les versions en amont peuvent être des alpha/rc ; la mise à jour automatique suit la dernière Release en amont.

## Mises à jour continues

Un workflow GitHub Actions planifié vérifie les releases en amont **chaque lundi à 02:00 UTC** (et peut être lancé manuellement avec n’importe quel tag `dsh-v*`) :

1. Résout le dernier tag de release en amont `dsh-v*` ;
2. Ignore la build si une release existe déjà pour cette version ;
3. Compile `package:desktop:mac:x64:unsigned` sur un runner `macos-26-intel` propre ;
4. Publie une GitHub Release étiquetée `mac-x64-v<version>` avec le DMG, `SHA256SUMS.txt`, les instructions et les sommes de contrôle.

Voir [docs/BUILD.md](docs/BUILD.md) (en chinois) pour les détails et la reproduction de la build.

## Reproduction locale

Sur un Mac Intel, exécutez [`scripts/build-on-intel-mac.command`](scripts/build-on-intel-mac.command). Le script installe Node.js 24.22.3 + pnpm 11.28.5 portables dans `~/dsh-build` (sans sudo), clone le tag source épinglé, compile le DMG non signé et le copie sur le Bureau.

## Licence et avertissement

Projet communautaire non officiel, sans affiliation ni approbation de DeepSeek. DeepSeek Harness est sous licence MIT ; les workflows, scripts et documents de ce dépôt sont également publiés sous licence MIT. Ne présentez pas ces builds comme des versions officielles signées. Utilisation à vos propres risques, dans le respect des conditions d’utilisation du projet en amont et des services de modèles.
