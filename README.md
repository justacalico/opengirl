# Opengirl

Opengirl is an open-source installer for FitGirl-style repack archives. Point it at the folder containing `setup.exe` and the `fg-*.bin` volumes, choose where the files should go, and watch exactly what the installer is doing.

It checks the archive volumes, uses the decoder shipped inside the repack through the GPL-licensed `fitgirl-extractor` engine, shows live output and verifies the finished files. It does not run the original installer's scripts or change system settings.

## Download

- [Releases](https://gitlab.com/HttpAnimations/opengirl/-/releases)
- [Landing page](https://httpanimations.gitlab.io/opengirl/)
- [Web app](https://httpanimations.gitlab.io/opengirl/app/)

Windows, Linux and macOS builds are attached to each release. Linux releases include archives, distribution packages, AppImages and a signed Flatpak repository.

### Flatpak

```sh
curl -fLO https://httpanimations.gitlab.io/opengirl/flatpak/key.gpg
flatpak remote-add --if-not-exists --gpg-import=key.gpg opengirl https://httpanimations.gitlab.io/opengirl/flatpak
flatpak install opengirl gitlab.httpanimations.opengirl
```

Or use the one-line flatpakref:

```sh
flatpak install https://httpanimations.gitlab.io/opengirl/opengirl.flatpakref
```

## Extraction requirements

The repack decoder is 32-bit Windows code. On Windows it runs directly. On Linux and macOS, Opengirl needs Wine with WoW64 support. If Wine is missing or too old, the app says so instead of pretending extraction can start.

## Screenshots

![Installer source screen](docs/screenshots/source.png)
![Install progress](docs/screenshots/install.png)
![Settings](docs/screenshots/settings.png)

## Project

- [Source code](https://gitlab.com/HttpAnimations/opengirl)
- [Issues](https://gitlab.com/HttpAnimations/opengirl/-/issues)
- [Licence](https://gitlab.com/HttpAnimations/opengirl/-/blob/main/LICENSE)

![pipeline](https://gitlab.com/HttpAnimations/opengirl/badges/main/pipeline.svg)
![release](https://gitlab.com/HttpAnimations/opengirl/-/badges/release.svg)
![license](https://img.shields.io/badge/license-AGPL--3.0-blue.svg)
