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
   - une HeroSection de bienvenue
   - un titre
   - un triple paragraphe lorem ipsum 
- Page1
  - un titre "Page 1"
  - un triple paragraphe lorem ipsum 
- Page2
 - La page 2 contiendra :
   - un titre "Charte graphique"
   - une implémentation complète de widget Basé sur du lorem ipsum afin de faire une préview verticale des Headings ; Spacing ; et differents element que défini https://www.systeme-de-design.gouv.fr/version-courante/fr/fondamentaux/les-principes-a-respecter mais sans respecter les couleurs et iconographie de ce theme. NB. Suivant la variante de theme que j'aurai sur mon app on aura donc ou le style par defaut definit par Material3 ou le style issue de cette charte (qui est appelé FrenchTouch dans l'application comme décrit plus bas ici)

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
  - des variantes de style du text (fonts custom tel que défini ici pous l'usage : https://www.systeme-de-design.gouv.fr/version-courante/fr/fondamentaux/typographie)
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
  