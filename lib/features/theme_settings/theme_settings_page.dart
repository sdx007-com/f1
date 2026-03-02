import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';

import '../../app/theme/my_theme_mode_setting.dart';
import '../../app/theme/my_theme_palette.dart';
import '../../app/theme/my_theme_typography.dart';
import '../../core/di/app_scope.dart';

class ThemeSettingsPage extends StatefulWidget {
  const ThemeSettingsPage({super.key});

  @override
  State<ThemeSettingsPage> createState() => _ThemeSettingsPageState();
}

class _ThemeSettingsPageState extends State<ThemeSettingsPage> {
  Future<void> _pickCustomColor(BuildContext context) async {
    final controller = AppScope.of(context).themeController;

    Color picked = controller.config.customSeedColor;

    final result =
        await ColorPicker(
          color: picked,
          onColorChanged: (color) {
            picked = color;
          },
          pickersEnabled: const <ColorPickerType, bool>{
            ColorPickerType.primary: true,
            ColorPickerType.accent: true,
            ColorPickerType.wheel: true,
          },
          heading: const Text('Choisir une couleur'),
          subheading: const Text('Palette'),
          wheelSubheading: const Text('Roue'),
          showMaterialName: true,
          showColorCode: true,
          copyPasteBehavior: const ColorPickerCopyPasteBehavior(
            longPressMenu: true,
          ),
        ).showPickerDialog(
          context,
          constraints: const BoxConstraints(
            minWidth: 320,
            maxWidth: 520,
            minHeight: 420,
            maxHeight: 620,
          ),
        );

    if (result == true) {
      controller.setCustomSeedColor(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context).themeController;

    return AnimatedBuilder(
      animation: controller,
      builder: (_, _) {
        final config = controller.config;

        return Scaffold(
          appBar: AppBar(title: const Text('Theme settings')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Mode', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              SegmentedButton<MyThemeModeSetting>(
                segments: const [
                  ButtonSegment(
                    value: MyThemeModeSetting.system,
                    label: Text('System'),
                    icon: Icon(Icons.brightness_auto),
                  ),
                  ButtonSegment(
                    value: MyThemeModeSetting.light,
                    label: Text('Light'),
                    icon: Icon(Icons.light_mode),
                  ),
                  ButtonSegment(
                    value: MyThemeModeSetting.dark,
                    label: Text('Dark'),
                    icon: Icon(Icons.dark_mode),
                  ),
                ],
                selected: <MyThemeModeSetting>{config.mode},
                onSelectionChanged: (selection) {
                  if (selection.isEmpty) {
                    return;
                  }
                  controller.setMode(selection.first);
                },
              ),

              const SizedBox(height: 24),

              Text('Palette', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              DropdownButtonFormField<MyThemePalette>(
                initialValue: config.palette,
                items: MyThemePalette.values
                    .map(
                      (p) => DropdownMenuItem(
                        value: p,
                        child: Text(_paletteLabel(p)),
                      ),
                    )
                    .toList(),
                onChanged: (palette) {
                  if (palette == null) {
                    return;
                  }
                  controller.setPalette(palette);
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Palette',
                ),
              ),
              const SizedBox(height: 12),

              FilledButton.icon(
                onPressed: () => _pickCustomColor(context),
                icon: const Icon(Icons.colorize),
                label: const Text('Choisir une couleur personnalisée'),
              ),

              const SizedBox(height: 24),

              Text(
                'Typographie',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              SegmentedButton<MyThemeTypography>(
                segments: const [
                  ButtonSegment(
                    value: MyThemeTypography.defaultMaterial,
                    label: Text('Material'),
                  ),
                  ButtonSegment(
                    value: MyThemeTypography.frenchTouch,
                    label: Text('FrenchTouch'),
                  ),
                ],
                selected: <MyThemeTypography>{config.typography},
                onSelectionChanged: (selection) {
                  if (selection.isEmpty) {
                    return;
                  }
                  controller.setTypography(selection.first);
                },
              ),

              const SizedBox(height: 24),

              Text('Aperçu', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Titre',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Ceci est un aperçu de la typographie et des couleurs.',
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          FilledButton(
                            onPressed: () {},
                            child: const Text('Primary'),
                          ),
                          OutlinedButton(
                            onPressed: () {},
                            child: const Text('Outlined'),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text('Text'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _paletteLabel(MyThemePalette palette) {
    switch (palette) {
      case MyThemePalette.material:
        return 'Material';

      case MyThemePalette.orange:
        return 'Orange';

      case MyThemePalette.lime:
        return 'Lime';

      case MyThemePalette.custom:
        return 'Custom';
    }
  }
}
