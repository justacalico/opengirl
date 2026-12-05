# Opengirl

Opengirl is an open-source desktop installer for FitGirl-style repack archives, written in Flutter.

- Refactor rather than duplicating code.
- Goal is an A+ codebase.
- Keep 100% test coverage.
- Every screen needs golden tests with real fonts.
- All user-facing strings go through the ARB files in `lib/l10n`.
- Never execute scripts or programs bundled inside a repack except the extraction engine interface.
- Do not fake progress, verification, free-space checks or platform support.
- Use conventional commits so cocogitto can bump versions.
