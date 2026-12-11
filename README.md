# [PKGBUILDs](https://wiki.archlinux.org/index.php/PKGBUILD)

This repository contains Arch Linux packages I maintain in the [AUR](https://aur.archlinux.org/packages?SeB=m&K=rodneyosodo)

Built with `makepkg` and published by GitHub Actions; each package keeps its own update metadata in a [nvchecker](https://github.com/lilydjwg/nvchecker/) config.

## Packages

| Package                                                                                 | Install                                                                   |
| --------------------------------------------------------------------------------------- | ------------------------------------------------------------------------- |
| [ladybird-nightly-bin](https://aur.archlinux.org/packages/ladybird-nightly-bin)         | `yay -S ladybird-nightly-bin` (prebuilt nightly, no local build)          |
| [ladybird-nightly-git](https://aur.archlinux.org/packages/ladybird-nightly-git)         | `yay -S ladybird-nightly-git` (builds from source)                        |
| [yogurt-appimage](https://aur.archlinux.org/packages/yogurt-appimage)                   | `yay -S yogurt-appimage` (official AppImage, updated on release)          |
| [guitarist-tools-appimage](https://aur.archlinux.org/packages/guitarist-tools-appimage) | `yay -S guitarist-tools-appimage` (official AppImage, updated on release) |
| [dusk-menu](https://aur.archlinux.org/packages/dusk-menu)                               | `yay -S dusk-menu` (builds from source)                                   |
| [dusk-menu-bin](https://aur.archlinux.org/packages/dusk-menu-bin)                       | `yay -S dusk-menu-bin` (prebuilt release binary)                          |
| [clacks](https://aur.archlinux.org/packages/clacks)                                     | `yay -S clacks` (builds from source)                                      |
| [clacks-bin](https://aur.archlinux.org/packages/clacks-bin)                             | `yay -S clacks-bin` (prebuilt release binary)                             |
| [fix-storage](https://aur.archlinux.org/packages/fix-storage)                           | `yay -S fix-storage` (builds from source)                                 |

### ArtCraft apps

These install the official prebuilt Linux releases from the [ArtCraft apps](https://getartcraft.com/apps). The unprefixed app names are already AUR packages maintained by other people, so these are namespaced under `artcraft-` and conflict with the other providers of the same app. The upstream packages remain the canonical ones.

| Package                                                                                               | App            |
| ----------------------------------------------------------------------------------------------------- | -------------- |
| [artcraft-photocraft-bin](https://aur.archlinux.org/packages/artcraft-photocraft-bin)                 | PhotoCraft     |
| [artcraft-vectorcraft-bin](https://aur.archlinux.org/packages/artcraft-vectorcraft-bin)               | VectorCraft    |
| [artcraft-filmcraft-prebuilt-bin](https://aur.archlinux.org/packages/artcraft-filmcraft-prebuilt-bin) | FilmCraft      |
| [artcraft-lightcraft-bin](https://aur.archlinux.org/packages/artcraft-lightcraft-bin)                 | LightCraft     |
| [artcraft-pdfcraft-bin](https://aur.archlinux.org/packages/artcraft-pdfcraft-bin)                     | PdfCraft       |
| [artcraft-effectcraft-bin](https://aur.archlinux.org/packages/artcraft-effectcraft-bin)               | EffectCraft    |
| [artcraft-anicraft-bin](https://aur.archlinux.org/packages/artcraft-anicraft-bin)                     | AniCraft       |
| [artcraft-designcraft-bin](https://aur.archlinux.org/packages/artcraft-designcraft-bin)               | DesignCraft    |
| [artcraft-figcraft-bin](https://aur.archlinux.org/packages/artcraft-figcraft-bin)                     | FigCraft       |
| [artcraft-texturecraft-bin](https://aur.archlinux.org/packages/artcraft-texturecraft-bin)             | TextureCraft   |
| [artcraft-materialcraft-bin](https://aur.archlinux.org/packages/artcraft-materialcraft-bin)           | MaterialCraft  |
| [artcraft-soundcraft-bin](https://aur.archlinux.org/packages/artcraft-soundcraft-bin)                 | SoundCraft     |
| [artcraft-wordcraft-bin](https://aur.archlinux.org/packages/artcraft-wordcraft-bin)                   | WordCraft      |
| [artcraft-deckcraft-bin](https://aur.archlinux.org/packages/artcraft-deckcraft-bin)                   | DeckCraft      |
| [artcraft-cadcraft-bin](https://aur.archlinux.org/packages/artcraft-cadcraft-bin)                     | CADCraft       |
| [artcraft-gridcraft-bin](https://aur.archlinux.org/packages/artcraft-gridcraft-bin)                   | GridCraft      |
| [artcraft-craft-anything-bin](https://aur.archlinux.org/packages/artcraft-craft-anything-bin)         | Craft Anything |

### Absmach

These are namespaced under `absmach-`; the `synth` AUR name is already an unrelated data generator. `absmach-synth-bin`, `absmach-propeller-bin`, and `absmach-coap-cli-bin` install the official prebuilt releases, while `absmach-fluxmq` and `absmach-atom` build from source.

| Package                                                                           | Upstream  |
| --------------------------------------------------------------------------------- | --------- |
| [absmach-synth-bin](https://aur.archlinux.org/packages/absmach-synth-bin)         | Synth     |
| [absmach-fluxmq](https://aur.archlinux.org/packages/absmach-fluxmq)               | FluxMQ    |
| [absmach-atom](https://aur.archlinux.org/packages/absmach-atom)                   | Atom      |
| [absmach-propeller-bin](https://aur.archlinux.org/packages/absmach-propeller-bin) | Propeller |
| [absmach-coap-cli-bin](https://aur.archlinux.org/packages/absmach-coap-cli-bin)   | CoAP CLI  |

## CI

Workflows in [.github/workflows](.github/workflows) lint each PKGBUILD, check `.SRCINFO` is up to date, and publish to the AUR when a package changes on `main`.

- [ladybird.yml](.github/workflows/ladybird.yml): `ladybird-nightly-git` is published as is. Ladybird is also built nightly, attached to a [GitHub Release](../../releases), and `ladybird-nightly-bin` is updated to install it.
- [release-packages.yml](.github/workflows/release-packages.yml): every three hours, packages whose `.nvchecker.toml` names a GitHub repository are checked for a new release. A new one updates `pkgver` and the checksums, is committed to `main` and is published. The discover job reads the package directories, so a release package is added by adding its directory and config, not by editing a matrix.

Publishing needs the `AUR_SSH_PRIVATE_KEY` repository secret: the private half of an SSH key added to your AUR account.
