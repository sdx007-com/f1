import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';

import '../../app/theme/my_theme_mode_setting.dart';
import '../../app/theme/my_theme_palette.dart';
import '../../app/theme/my_theme_typography.dart';
import '../../core/di/app_scope.dart';
import '../../core/l10n/l10n.dart';
import '../../shared/widgets/graphic_charter_theme_preview/graphic_charter_theme.dart';

class ThemeSettingsPage extends StatefulWidget {
  const ThemeSettingsPage({super.key});

  @override
  State<ThemeSettingsPage> createState() => _ThemeSettingsPageState();
}

class _ThemeSettingsPageState extends State<ThemeSettingsPage> {
  Future<void> _pickCustomColor(
    BuildContext context, {
    required Color initialColor,
    required ValueChanged<Color> onColorSelected,
  }) async {
    final l10n = context.l10n;

    Color picked = initialColor;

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
          heading: Text(l10n.chooseColor),
          subheading: Text(l10n.palette),
          wheelSubheading: Text(l10n.wheel),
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
      onColorSelected(picked);
    }
  }

  Widget _buildSeedButton(
    BuildContext context, {
    required Color backgroundColor,
    required Color foregroundColor,
    required String label,
    required Color initialColor,
    required ValueChanged<Color> onColorSelected,
  }) {
    return FilledButton.icon(
      onPressed: () => _pickCustomColor(
        context,
        initialColor: initialColor,
        onColorSelected: onColorSelected,
      ),
      style: FilledButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
      ),
      icon: const Icon(Icons.colorize),
      label: Text(label, overflow: TextOverflow.ellipsis),
    );
  }

  Widget _buildPreviewContent(
    BuildContext context,
    ColorScheme colorScheme, {
    required String title,
  }) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Text(l10n.previewDescription),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilledButton(onPressed: () {}, child: Text(l10n.primary)),
            FilledButton.tonal(onPressed: () {}, child: Text(l10n.secondary)),
            FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: colorScheme.tertiary,
                foregroundColor: colorScheme.onTertiary,
              ),
              child: Text(l10n.tertiary),
            ),
            OutlinedButton(onPressed: () {}, child: Text(l10n.outlined)),
            TextButton(onPressed: () {}, child: Text(l10n.textButton)),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context).themeController;
    final l10n = context.l10n;

    return AnimatedBuilder(
      animation: controller,
      builder: (_, _) {
        final config = controller.config;
        final colorScheme = Theme.of(context).colorScheme;

        return Scaffold(
          appBar: AppBar(title: Text(l10n.themeSettings)),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(l10n.mode, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              SegmentedButton<MyThemeModeSetting>(
                segments: [
                  ButtonSegment(
                    value: MyThemeModeSetting.system,
                    label: Text(l10n.system),
                    icon: const Icon(Icons.brightness_auto),
                  ),
                  ButtonSegment(
                    value: MyThemeModeSetting.light,
                    label: Text(l10n.light),
                    icon: const Icon(Icons.light_mode),
                  ),
                  ButtonSegment(
                    value: MyThemeModeSetting.dark,
                    label: Text(l10n.dark),
                    icon: const Icon(Icons.dark_mode),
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

              Text(l10n.palette, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              DropdownButtonFormField<MyThemePalette>(
                initialValue: config.palette,
                items: MyThemePalette.values
                    .map(
                      (p) => DropdownMenuItem(
                        value: p,
                        child: Text(_paletteLabel(context, p)),
                      ),
                    )
                    .toList(),
                onChanged: (palette) {
                  if (palette == null) {
                    return;
                  }
                  controller.setPalette(palette);
                },
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  labelText: l10n.palette,
                ),
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _buildSeedButton(
                      context,
                      backgroundColor: colorScheme.primary,
                      foregroundColor: colorScheme.onPrimary,
                      label: l10n.primarySeed,
                      initialColor: config.customPrimarySeedColor,
                      onColorSelected: controller.setCustomPrimarySeedColor,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildSeedButton(
                      context,
                      backgroundColor: colorScheme.secondary,
                      foregroundColor: colorScheme.onSecondary,
                      label: l10n.secondarySeed,
                      initialColor: config.customSecondarySeedColor,
                      onColorSelected: controller.setCustomSecondarySeedColor,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildSeedButton(
                      context,
                      backgroundColor: colorScheme.tertiary,
                      foregroundColor: colorScheme.onTertiary,
                      label: l10n.tertiarySeed,
                      initialColor: config.customTertiarySeedColor,
                      onColorSelected: controller.setCustomTertiarySeedColor,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              Text(
                l10n.typography,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              SegmentedButton<MyThemeTypography>(
                segments: [
                  ButtonSegment(
                    value: MyThemeTypography.defaultMaterial,
                    label: Text(l10n.materialTypography),
                  ),
                  ButtonSegment(
                    value: MyThemeTypography.frenchTouch,
                    label: Text(l10n.frenchTouchTypography),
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

              Text(l10n.preview, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: _buildPreviewContent(
                    context,
                    colorScheme,
                    title: l10n.previewTitleOnSurfaceContainer,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              _buildPreviewContent(
                context,
                colorScheme,
                title: l10n.previewTitleOnSurface,
              ),
              const SizedBox(height: 24),
              GraphicCharterThemePreview(
                lightScheme: controller.lightTheme.colorScheme,
                darkScheme: controller.darkTheme.colorScheme,
              ),
            ],
          ),
        );
      },
    );
  }

  String _paletteLabel(BuildContext context, MyThemePalette palette) {
    final l10n = context.l10n;

    switch (palette) {
      case MyThemePalette.material:
        return l10n.paletteMaterial;

      case MyThemePalette.orange:
        return l10n.paletteOrange;

      case MyThemePalette.lime:
        return l10n.paletteLime;

      case MyThemePalette.custom:
        return l10n.paletteCustom;
    }
  }
}
