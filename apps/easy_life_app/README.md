# easy_life

A new Flutter project.

# Flutter usefull links
- https://flutter.dev/
- https://pub.dev/
- https://dart.dev/

# SPEC INITIAL 

- L'application utilisera les bonnes pratiques Flutter modernes inspirées de :
  - https://www.youtube.com/watch?v=LeKLGzpsz9I
  - https://www.youtube.com/watch?v=oTvQDJOBXmM
- L'application devra être le plus pro possible et éviter tout les pièges classique d'une app flutter récente de 2025 - 2026

- L'application utilisera Material 3 avec `useMaterial3: true`.

- L'application sera multi-plateforme :
  - Android
  - iOS
  - Web
  - Desktop (Windows / macOS / Linux)

- L'architecture respectera les Window Size Classes de Material et autre good practice material :
  https://m3.material.io/foundations/layout/applying-layout/window-size-classes

- L'application contiendra 3 pages de navigations simple comme suit: 
- home
 - La page d'accueil contiendra :
   - une HeroSection de bienvenue en anglais
   - un titre "Home"
   - un triple paragraphe lorem ipsum 
- TestPage
  - un titre "Test page"
  - un triple paragraphe lorem ipsum 
- GraphicChartPage
  - un titre "Graphic Charter"
  - Un sous composant my_graphic_charter_preview qui sera une implémentation afin de faire une préview verticale (ex: Column) de section des Headings ; Spacing ; Elevation ; classes de typographie ; ... que défini Material3

- L'application aura un template adaptive/responsive avec :
  - une adaptation mobile (AppBar Drawer Body BottomNavigationBar)
  - une adaptation tablette (AppBar Row pour NavigationRail + Body)
  - une adaptation desktop (AppBar Row NavigationRail extended + Body)
- L'AppBar contiendra:
  - un widget MyBrandLogo qui sera un icone svg dans asset/icons nommé MyBrandLogo.svg  (à gauche)
    - Le logo contient 3 path avec un fill et un id. les id sont:
      - path_tree qui devra être de couleur noir en theme light et white en theme dark.
      - path_E qui devra être la couleur secondary du theme
      - path_L qui devra être la couleur primary du theme
  - un Text affichant le titre Easy Life (à gauche)
  - un switch button qui sera initialisé à la valeur systeme du theme et permettra de forcer en light ou dark (à droite)
  - un dropdown account (à droite) avec un icon person qui ouvrira un menu deroulant de choix d'action et navigation avec pour l'instant uniquement un lien vers la vue Theme settings decrite après.
- L'application contiendra également une page Theme settings de personnalisation du theme
- L'application utilisera Theme et aura un style material par defaut light/dark/system auquel on pourra appliquer:
  - des variantes de couleur afin de proposer une pallette de couleur differentes (predefini Orange et Lime et également personnalisable par le biais d'un color picker) 
  - des variantes de style du texte (fonts custom tel que défini ici pous l'usage : https://www.systeme-de-design.gouv.fr/version-courante/fr/fondamentaux/typographie)
  - D'autre paramétrages par la suite issue du fonctionnement des theme material/flutter

REGLES DE CODAGE.
- On préfixera par My tout widget ou objet n'étant pas natif flutter.
- Des tests unitaires seront implémentés au besoin dès que cela est utile
- Les convention de nommage :
| Élément                 | Style de nommage         | Exemple(s)                                              |
|-------------------------|--------------------------|---------------------------------------------------------|
| **Fichiers**            | snake_case               | `my_appbar.dart`, `app.dart`, `my_theme_controler.dart` |
| **Dossiers**            | snake_case               | `models`, `view_models`, `widgets`                      |
| **Classes / Widgets**   | PascalCase               | `class MyCustomWidget`, `class User`                    |
| **Extensions**          | PascalCase               | `extension MyStringExtension on String`                 |
| **Variables / Objets**  | lowerCamelCase           | `var userProfile`, `final myButton`                     |
| **Méthodes / Fonctions**| lowerCamelCase           | `void fetchData()`, `int calculateSum()`                |
| **Paramètres**          | lowerCamelCase           | `void build(BuildContext context)`                      |
| **Constantes locale**   | lowerCamelCase           | `const animationDuration = 300;`                        |
| **Constantes globale**  | UPPER_SNAKE_CASE         | `const animationDuration = 300;`                        |
| **Enums**               | PascalCase (Type)        | `enum Status { loading, success, error }`               |
|                         | PascalCase (Valeurs)     | `loading`, `success`, `error`                           |
| **Privé (scope)**       | Préfixe `_`              | `_privateVariable`, `_buildPrivateWidget()`             |
| **Inutilisé (scope)**   | `_`                      | `builder: (_, _) {}`                                    |

Architecture du code:
Suit les convention Flutter.
- Tests dans project-name/test
- Assets dans project-name/assets/fonts ; project-name/assets/icons ; project-name/assets/images
- project-name/lib organisé ainsi:
  - project-name/app/ pour le code globales à l'application
    - project-name/app/lib/layout pour le templating globale
    - project-name/app/lib/navigation pour la navigation
    - project-name/app/lib/theme pour le theme
    - project-name/app/app.dart pour le widget App
  - project-name/features/ pour le code de chaques features
    - project-name/features/home pour le widget de la pages home (route home)
    - project-name/features/page1 pour le widget de la pages page1 (route page1)
    - ...
  - project-name/shared/ pour le code partagés des differents modules de l'application

# SUIVI DE ROADMAP

## ✅ Ce qui est implémenté correctement et complètement (selon le code + la SPEC du README.md)
- ✅ Base du projet / contraintes générales
  - ✅ Projet Flutter fonctionnel et structuré
  - ✅ Material 3 activé via useMaterial3: true (dans lib/app/theme/my_app_theme.dart)
  - ✅ Application multi-plateforme “compatible” (Flutter standard : Android / iOS / Web / Desktop)
    - ✅ Aucun code bloquant plateforme détecté
    - ✅ UI responsive/adaptive (donc cohérente desktop/web)
- ✅ Architecture responsive (Window Size Classes)
  - ✅ Window Size Classes appliquées (dans lib/app/layout/my_window_size_class.dart)
    - ✅ compact < 600
    - ✅ medium < 840
    - ✅ expanded ≥ 840
  - ✅ Layout adaptatif complet (dans lib/app/layout/my_adaptive_scaffold.dart)
    - ✅ Mobile : AppBar + Drawer + Body + BottomNavigationBar (NavigationBar)
    - ✅ Tablette : AppBar + NavigationRail + Body
    - ✅ Desktop : AppBar + NavigationRail(extended: true) + Body
    - ✅ Navigation “stateful” via IndexedStack (évite de reconstruire les pages à chaque switch)
- ✅ Navigation : 3 pages
  - ✅ 3 destinations définies (dans lib/app/navigation/my_app_destination.dart)
    - ✅ HomePage
    - ✅ TestPage
    - ✅ GraphicCharterPage
  - ✅ Contrôleur dédié (dans lib/app/navigation/my_navigation_controller.dart)
    - ✅ Gestion par index / destination
    - ✅ Pas de notifyListeners() si valeur inchangée
- ✅ Contenu des pages
  - ✅ HomePage
    - ✅ Hero section présente (dans lib/features/home_page/home_page.dart + lib/shared/widgets/my_hero_section.dart)
    - ✅ Titre présent
    - ✅ Triple paragraphe lorem ipsum (dans lib/shared/widgets/my_lorem_paragraph.dart)
  - ✅ TestPage
    - ✅ Titre "Page 1"
    - ✅ Triple paragraphe lorem ipsum
  - ✅ GraphicCharterPage
    - ✅ Titre "Graphic charter"
    - ✅ Préview verticale headings / spacing / éléments UI (dans lib/features/page2/my_graphic_charter_preview.dart)
    - ✅ Utilise le thème courant (donc reflète Material par défaut ou FrenchTouch selon configuration)
- ✅ AppBar (header)
  - ✅ Présence du logo + titre (dans lib/shared/widgets/header/my_app_header.dart)
  - ✅ MyBrandLogo.svg utilisé via assets (dans lib/shared/widgets/header/my_brand_logo.dart)
    - ✅ Mapping des couleurs SVG par id (dans lib/shared/widgets/header/my_brand_logo_color_mapper.dart)
      - ✅ path_tree noir en light / blanc en dark
      - ✅ path_E = theme.colorScheme.secondary
      - ✅ path_L = theme.colorScheme.primary
  - ✅ Switch de mode thème (dans lib/shared/widgets/header/my_theme_mode_switch.dart)
    - ✅ Choix System / Light / Dark
    - ✅ Valeur initiale système via MyThemeConfig(mode: system)
  - ✅ Menu account (dans lib/shared/widgets/header/my_account_menu_button.dart)
    - ✅ Navigation vers Theme settings
    - ✅ Gestion propre du Future via unawaited(...)
- ✅ Theme settings
  - ✅ Page dédiée (dans lib/features/theme_settings_page/theme_settings_page.dart)
  - ✅ Paramètres de thème gérés via un contrôleur (dans lib/app/theme/my_theme_controller.dart)
    - ✅ Mode system/light/dark
    - ✅ Palette de couleurs material/orange/lime/custom (dans lib/app/theme/my_theme_palette.dart)
    - ✅ Couleur personnalisée via color picker (seed color)
    - ✅ Typographie defaultMaterial/frenchTouch (dans lib/app/theme/my_theme_typography.dart)
  - ✅ Génération de ColorScheme via ColorScheme.fromSeed(...) (dans lib/app/theme/my_theme_palette.dart)
  - ✅ Typographies custom branchées sur fonts déclarées dans pubspec.yaml
    - ✅ Marianne
    - ✅ Spectral
    - ✅ SourceSansPro
- ✅ Règles de code / qualité
  - ✅ Préfixe My respecté sur la majorité des widgets non natifs (naming cohérent)
  - ✅ Lint propre et cohérent (après tes corrections)
    - ✅ Fin de fichier / imports / futures non attendues / etc. gérés côté code
  - ✅ Tests présents quand utile (dossier test/ bien rempli)
    - ✅ Thème (config, controller, color scheme, text theme)
    - ✅ Navigation controller + widget test
    - ✅ Logo color mapping
    - ✅ AppScope
## 🆖 Ce qui a été rajouté ensuite (évolutions apportées par itérations)
- ✅ Passe “production grade” perf + propreté
  - ✅ Réduction des rebuilds inutiles (séparation écoute thème vs navigation dans lib/app/app.dart)
    - ✅ Cache de ThemeData (dans lib/app/theme/my_theme_controller.dart)
    - ✅ notifyListeners() uniquement si changement réel (thème + navigation)
    - ✅ Égalité par valeur sur MyThemeConfig (dans lib/app/theme/my_theme_config.dart)
    - ✅ Color.value remplacé par toARGB32() (compat Flutter récent)
  - ✅ Refactor “clean architecture modulaire légère”
    - ✅ AppScope (DI légère + lifecycle centralisé) via lib/core/di/app_scope.dart
      - ✅ Contrôleurs instanciés au root
      - ✅ dispose() garanti
      - ✅ Plus de “prop drilling” partout
    - ✅ Centralisation des routes via lib/core/routing/app_routes.dart
      - ✅ Plus de strings de routes dispersées
  - ✅ Qualité / tests / lint
    - ✅ Correctifs lint (unawaited, ordre imports, fin de fichier, etc.)
    - ✅ Ajout/ajustement de tests pour sécuriser la refacto (notamment AppScope + thème + navigation)
## 🔜 Ce qu’on pourrait faire ensuite pour améliorer encore (prochaines étapes pertinentes)
- 🚀 Revoir les typographies pour trouver une cohérences entre le site https://www.systeme-de-design.gouv.fr/version-courante/fr/fondamentaux/typographie et material3
  - Analyser le systeme DSRF et material pour établire ce qu'on peut faire
  - Modifier le systeme de typographie mise en place en fonction du choix suite à l'analyse précedente
  - Revoir le contenu de la page chartegraphique_page.dart pour une implémentation plus complète et organisé en section
    - mise en section et Titre Headings avant les exemples de titres
    - Mise en section de la partie Spacing et visuel réel supplémentaire en fin de section Spacing
    - Mise en section de la partie Elements et implémentation plus completes
    - Ajout d'une section visuel avant Elements pour visualisation du syteme d'élévation avec titre "Elevations"
- ✅ Theme settings “v2” (plus avancé)
  - ✖ Ajouter Dynamic Color Android 12+ (Material You système) en option
  - ✖ Détecter la disponibilité (désactiver/masquer si non supporté)
  - ✖ Fallback propre vers seedColor si indisponible
  - ✖ Ajouter un mode Branding avancé (Primary / Secondary / Tertiary séparés)
  - ✖ UI dédiée avec 3 pickers + aperçu live
  - ✖ Attention à garder une cohérence (overrides limités + fallback)
  - ✖ Ajouter un “Aperçu live” plus complet (liste de composants + surfaces + contrastes)
- ✅ Persistance des préférences utilisateur
  - ✖ Sauvegarder MyThemeConfig (mode / palette / seed / typo) en local
  - ✖ shared_preferences (simple) ou hive (plus robuste)
  - ✖ Charger au démarrage (init dans AppScope)
- ✅ Clean architecture “niveau supérieur” (si tu veux passer un cap)
  - ✖ Découpage features/* en presentation/ domain/ data/
  - ✖ Introduire des UseCases (ex: SetThemeModeUseCase)
  - ✖ Introduire une couche Repository (même si local au début)
- ✅ Qualité & livraison
  - ✖ Ajouter une pipeline CI (format + analyze + test)
  - ✖ Ajouter des golden tests sur la page “Charte graphique”
  - ✖ Accessibilité : focus traversal desktop/web + labels semantics + contrast checks
 