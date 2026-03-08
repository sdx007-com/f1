# AGENTS.md
Ce projet est un monorepo Dart/Flutter utilisant Melos. Il cible les environnements web ; mobiles (Android et iOS) ; desktop (Windows, macOS, Linux). Il se veut respectueux des concepts Adaptive/responsive. Et il utilise Material 3 pour le thème.

## Comportement de l'agent
- L'agent ne lance pas de commande en écriture sans consentement explicite de l'utilisateur, sauf si l'utilisateur demande explicitement cette commande dans le tour courant.
- L'agent ne lance jamais de commande `git`, `dart`, `flutter` ou `melos`; il demande à l'utilisateur de les lancer.
- L'agent DOIT respecter les règles et good practices de Flutter relatives à la version Flutter du projet ainsi que les good practices relatives aux dépendances utilisées.
- L'agent DOIT avertir l'utilisateur lorsque l'utilisation d'une dépendance ou d'une fonctionnalité ne respecte pas les licences d'origine, ou fait l'objet d'une mise en conformité légale introduite par un brevet en vigueur.

## PROJET (application & packages)
- Toute classe Dart/Flutter écrite manuellement dans `apps/**/lib` ou `packages/**/lib` DOIT être préfixée avec `My` (ex: `MySpecificCard`, `MyThemeController`).
- Exceptions autorisées (sans préfixe `My`) : classes natives Flutter/Dart, classes provenant de dépendances externes, code généré (`*.g.dart`, `*.freezed.dart`, `*_localizations*.dart`).

## APPLICATION Flutter
### Convention Architecturale (obligatoire pour chaque application)
1. Les applications DOIVENT être créées dans le dossier `apps`, dans un dossier propre nommé en `snake_case`.
2. Les applications DOIVENT être créées en respectant le template d'application vide de `flutter create`.
3. L'application par défaut existante est `apps/easy_life`.

### Convention l10n (obligatoire pour chaque application)
1. Chaque application DOIT avoir un fichier `l10n.yaml` à sa racine, défini depuis le template ci-dessous. `application_name` correspond à la valeur `name` du `pubspec.yaml` de l'application.
```yaml
arb-dir: lib/l10n
template-arb-file: {application_name}_en.arb
output-localization-file: app_localizations.dart
output-class: AppLocalizations
output-dir: lib/l10n
```
2. Chaque application DOIT avoir un dossier `l10n/` dans son dossier `lib`.
3. Les fichiers `.arb` et les fichiers générés par `flutter gen-l10n` DOIVENT être dans `lib/l10n/`.
4. Les fichiers `.arb` DOIVENT être nommés `{application_name}_{locale}.arb`.
5. `application_name` = valeur `name` du `pubspec.yaml` de l'application (en `snake_case`).
6. `locale` = code locale Flutter valide (exemples : `fr`, `en`, `en_US`).
7. Les fichiers `.arb` DOIVENT exister pour chaque locale suivante : `fr`, `en`.
8. Les fichiers `.arb` DOIVENT contenir au minimum `"@@locale"`.
9. Si une traduction est ajoutée, pour chaque clé `foo`, la clé méta `@foo` DOIT exister.
10. La clé `@foo` DOIT contenir un champ `description` non vide.
11. Si la traduction n'est utilisée que par un seul composant, la `description` DOIT se terminer par `(@see {composant_name})`.
12. Si la traduction est partagée entre plusieurs composants, la `description` NE DOIT PAS contenir `(@see ...)`.

## PACKAGES Flutter
### Convention Architecturale (obligatoire pour chaque package)
1. Les packages DOIVENT être créés dans le dossier `packages`, dans un dossier propre nommé en `snake_case`.
2. Les packages DOIVENT être créés en respectant le template de package vide de `flutter create`.

### Convention l10n (obligatoire pour chaque package)
1. Chaque package DOIT avoir un fichier `l10n.yaml` à sa racine, défini depuis le template ci-dessous. `package_name` correspond à la valeur `name` du `pubspec.yaml` du package. `pascal_case_package_name` correspond au nom du package en `PascalCase`.
```yaml
arb-dir: lib/l10n
template-arb-file: {package_name}_en.arb
output-localization-file: {package_name}_localizations.dart
output-class: {pascal_case_package_name}Localizations
output-dir: lib/l10n
```
2. Chaque package DOIT avoir un dossier `l10n/` dans son dossier `lib`.
3. Les fichiers `.arb` et les fichiers générés par `flutter gen-l10n` DOIVENT être dans `lib/l10n/`.
4. Les fichiers `.arb` DOIVENT être nommés `{package_name}_{locale}.arb`.
5. `package_name` = valeur `name` du `pubspec.yaml` du package (en `snake_case`).
6. `locale` = code locale Flutter valide (exemples : `fr`, `en`, `en_US`).
7. Les fichiers `.arb` DOIVENT exister pour chaque locale suivante : `fr`, `en`.
8. Les fichiers `.arb` DOIVENT contenir au minimum `"@@locale"`.
9. Si une traduction est ajoutée, pour chaque clé `foo`, la clé méta `@foo` DOIT exister.
10. La clé `@foo` DOIT contenir un champ `description` non vide.
11. Si la traduction n'est utilisée que par un seul composant, la `description` DOIT se terminer par `(@see {composant_name})`.
12. Si la traduction est partagée entre plusieurs composants, la `description` NE DOIT PAS contenir `(@see ...)`.
