# easy_life Workspace

This repository is now organized as a Dart/Flutter workspace monorepo.

## Structure

- `apps/easy_life_app`: main Flutter application
- `packages/feature_test`: first extracted feature package

## Tooling

- Dart workspace (`pubspec.yaml` at repository root)
- Melos (`melos.yaml`) for multi-package scripts

## Common commands

- `dart pub get`
- `dart run melos run analyze`
- `dart run melos run test`
