# Material 3 dans Flutter: personnalisation de thème (guide complet)

Ce document décrit, de manière détaillée, ce qui est personnalisable dans Material 3 avec Flutter, comment le configurer, et quel est l'usage final attendu en UI/UX pour chaque levier.

Contexte projet: `easy_life` utilise déjà `ThemeData(useMaterial3: true)` et un `ColorScheme` basé sur `ColorScheme.fromSeed(...)`.

## 1) `ColorScheme`: coeur du thème de couleur

Le `ColorScheme` est la base du système de couleurs Material 3. Il alimente la majorité des composants (boutons, champs, barres de navigation, cartes, etc.).

### 1.1 Ce qui est configurable

- Groupes accent:
  - `primary`, `onPrimary`, `primaryContainer`, `onPrimaryContainer`
  - `secondary`, `onSecondary`, `secondaryContainer`, `onSecondaryContainer`
  - `tertiary`, `onTertiary`, `tertiaryContainer`, `onTertiaryContainer`
- Rôles fixes (M3):
  - `primaryFixed`, `primaryFixedDim`, `onPrimaryFixed`, `onPrimaryFixedVariant`
  - `secondaryFixed`, `secondaryFixedDim`, `onSecondaryFixed`, `onSecondaryFixedVariant`
  - `tertiaryFixed`, `tertiaryFixedDim`, `onTertiaryFixed`, `onTertiaryFixedVariant`
- Surfaces et neutres:
  - `surface`, `onSurface`, `surfaceDim`, `surfaceBright`
  - `surfaceContainerLowest`, `surfaceContainerLow`, `surfaceContainer`, `surfaceContainerHigh`, `surfaceContainerHighest`
  - `onSurfaceVariant`, `outline`, `outlineVariant`, `shadow`, `scrim`
  - `inverseSurface`, `onInverseSurface`, `inversePrimary`
- Erreur:
  - `error`, `onError`, `errorContainer`, `onErrorContainer`

### 1.2 Comment le configurer

Deux approches:

1. Génération automatique depuis une seed:

```dart
final scheme = ColorScheme.fromSeed(
  seedColor: const Color(0xFF0061A4),
  brightness: Brightness.light,
);
```

2. Génération + overrides ciblés:

```dart
final scheme = ColorScheme.fromSeed(
  seedColor: const Color(0xFF0061A4),
  brightness: Brightness.light,
  secondary: const Color(0xFF2E7D32),
  tertiary: const Color(0xFF8E24AA),
);
```

### 1.3 Usage final (quand l'utiliser)

- `primary`: actions majeures (CTA principaux, éléments actifs clés).
- `secondary`: actions secondaires, éléments de support (chips, filtres, accents moins dominants).
- `tertiary`: accent de contraste, mise en avant ponctuelle.
- `surface*`: hiérarchie de profondeur visuelle (fonds, cartes, panneaux, zones élevées).
- `outline*`: bordures et séparateurs.
- `error*`: feedback validation/erreur cohérent et accessible.

## 2) `ColorScheme.fromSeed`: personnalisation avancée de la génération

`fromSeed` ne se limite pas à "une couleur primaire". Il expose des paramètres importants.

### 2.1 Ce qui est configurable

- `seedColor`: couleur source.
- `dynamicSchemeVariant`: algorithme tonal (`tonalSpot`, `fidelity`, `expressive`, `vibrant`, etc.).
- `contrastLevel`: niveau de contraste entre `-1.0` et `1.0`.
- Overrides de presque tous les rôles du `ColorScheme`.

### 2.2 Usage final

- `tonalSpot` (défaut): rendu M3 équilibré/pastel.
- `fidelity`: meilleure fidélité à la couleur de marque.
- `expressive` / `vibrant`: rendu plus "marqué" visuellement.
- `contrastLevel`: utile pour accessibilité ou préférences visuelles fortes.

## 3) `ThemeData`: orchestration globale du design system

`ThemeData` applique le `ColorScheme`, mais aussi le reste de l'identité visuelle.

### 3.1 Ce qui est configurable

- Fondamentaux: `useMaterial3`, `brightness`, `colorScheme`, `textTheme`.
- Densité et interaction: `visualDensity`, `splashFactory`, `materialTapTargetSize`.
- Icônes et séparateurs: `iconTheme`, `dividerTheme`, etc.
- Comportements transverses: transitions, feedback, platform adaptations.

### 3.2 Usage final

- Uniformiser la cohérence visuelle et interactionnelle de toute l'app.
- Éviter les styles ad-hoc locaux répétés.
- Faciliter l'évolution du design en un point central.

## 4) Typographie Material 3 (`TextTheme`)

La typo est un pilier de la personnalité produit et de la lisibilité.

### 4.1 Ce qui est configurable

- Tous les styles M3:
  - `displayLarge/Medium/Small`
  - `headlineLarge/Medium/Small`
  - `titleLarge/Medium/Small`
  - `bodyLarge/Medium/Small`
  - `labelLarge/Medium/Small`
- Propriétés: `fontFamily`, `fontSize`, `fontWeight`, `letterSpacing`, `height`.

### 4.2 Usage final

- Donner une hiérarchie claire de lecture.
- Assurer lisibilité mobile/desktop.
- Renforcer l'identité de marque (sans sacrifier l'accessibilité).

## 5) Formes, coins, densité visuelle

Material 3 valorise la forme (arrondis, contours, élévation) comme vecteur d'identité.

### 5.1 Ce qui est configurable

- Formes globales/locaux via thèmes composants:
  - `CardThemeData.shape`
  - `FilledButtonThemeData.style`
  - `InputDecorationTheme.border`
  - `DialogThemeData.shape`, etc.
- Densité (`visualDensity`) et tailles de cibles.

### 5.2 Usage final

- Créer une signature visuelle (plus "soft", plus "compacte", plus "pro").
- Améliorer ergonomie tactile selon device et cible utilisateur.

## 6) Etats interactifs (`MaterialStateProperty`)

Les composants changent selon état: `hovered`, `focused`, `pressed`, `disabled`, etc.

### 6.1 Ce qui est configurable

- Couleurs, élévation, bordures, overlays, curseurs selon état.
- Exemples: `ButtonStyle`, `WidgetStateProperty`, thèmes de champs/formulaires.

### 6.2 Usage final

- Donner du feedback visuel clair.
- Améliorer perception de qualité et compréhension des actions.
- Renforcer accessibilité clavier/souris (focus visible).

## 7) Thèmes par composant (granularité fine)

Tu peux définir des styles dédiés par famille de composants.

### 7.1 Ce qui est configurable

- Navigation: `NavigationBarThemeData`, `NavigationRailThemeData`, `NavigationDrawerThemeData`
- Barres: `AppBarTheme`, `BottomAppBarTheme`
- Actions: `FilledButtonThemeData`, `OutlinedButtonThemeData`, `TextButtonThemeData`, `FloatingActionButtonThemeData`
- Contenu: `CardThemeData`, `ListTileThemeData`, `ChipThemeData`, `BadgeThemeData`
- Saisie: `InputDecorationTheme`, `CheckboxThemeData`, `RadioThemeData`, `SwitchThemeData`, `SliderThemeData`
- Feedback/surcouches: `SnackBarThemeData`, `DialogThemeData`, `BottomSheetThemeData`, `TooltipThemeData`, etc.

### 7.2 Usage final

- Adapter précisément chaque zone UX aux besoins métier.
- Garder une cohérence tout en évitant un thème "monolithique" trop rigide.

## 8) Light/Dark: deux thèmes complets

Material 3 est pensé pour gérer explicitement clair/sombre.

### 8.1 Ce qui est configurable

- `theme` (light) et `darkTheme` (dark) dans `MaterialApp`.
- `themeMode`: `system`, `light`, `dark`.

### 8.2 Usage final

- Offrir confort visuel et respect des préférences système.
- Ajuster chaque mode (pas seulement inversion de couleurs): contrastes, surfaces, accents.

## 9) Dynamic Color (Android 12+)

La palette peut être issue du fond d'écran utilisateur (Monet), avec fallback.

### 9.1 Ce qui est configurable

- Activation dynamic color (via package dédié, ex. `dynamic_color`).
- Fallback vers un `ColorScheme.fromSeed` si indisponible.

### 9.2 Usage final

- Intégration native plus "personnelle" sur Android récent.
- Conserver branding minimal via stratégie de fallback et limites d'override.

## 10) Accessibilité et contraste

Personnaliser sans casser la lisibilité est critique.

### 10.1 Ce qui est configurable

- Contraste tonal via `contrastLevel`.
- Paires `on*` vs couleurs de fond correspondantes.
- Etats focus/disabled explicites.

### 10.2 Usage final

- Respect des exigences WCAG (lisibilité textes/icônes).
- Réduction des régressions UX quand on introduit des couleurs custom.

## 11) Ce que ton projet fait aujourd'hui (état actuel)

Dans ton code actuel:

- Tu as un choix de palette (`material/orange/lime/custom`).
- En `custom`, tu stockes une seule couleur (`customSeedColor`).
- Le schéma est construit via `ColorScheme.fromSeed(seedColor: ...)`.
- Donc, oui: aujourd'hui, tu pilotes surtout une seed unique.

## 12) Peut-on configurer `primary`, `secondary`, `tertiary` séparément?

Oui, totalement.

### 12.1 Options possibles

- Option A: overrides directs dans `fromSeed` (`secondary`, `tertiary`, etc.).
- Option B: 3 seeds distinctes (primaire/secondaire/tertiaire) puis composition contrôlée des rôles associés.

### 12.2 Recommandation pratique

- Eviter de changer uniquement `secondary` et `tertiary` sans leurs rôles liés (`onSecondary`, `secondaryContainer`, etc.).
- Favoriser une stratégie cohérente par "famille" de rôles, pour préserver contrastes et harmonie.

## 13) Stratégie de mise en oeuvre recommandée (progressive)

1. Niveau 1 (simple):
- Seed unique + choix de variant tonal + contraste.
- Usage: MVP robuste, peu de réglages utilisateur.

2. Niveau 2 (intermédiaire):
- Ajout `secondary` et `tertiary` configurables.
- Usage: personnalisation branding plus riche sans basculer dans le "full custom".

3. Niveau 3 (expert):
- Contrôle de familles complètes (containers/on-colors/fixed) + composants clés.
- Usage: design system produit mature, besoins forts de différenciation.

## 14) Résumé décisionnel

- Oui, Material 3 permet bien plus que la couleur primaire.
- Oui, ton implémentation actuelle est volontairement minimale (seed unique).
- Oui, configurer `primary/secondary/tertiary` séparément est faisable.
- Pour un bon résultat final: viser la cohérence de rôles complets plutôt que 2-3 couleurs isolées.
