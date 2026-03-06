import 'dart:math' as math;

import 'package:flutter/material.dart';

class GraphicCharterThemePreview extends StatelessWidget {
  const GraphicCharterThemePreview({
    required this.lightScheme,
    required this.darkScheme,
    super.key,
  });

  final ColorScheme lightScheme;
  final ColorScheme darkScheme;

  static const List<int> _tones = <int>[
    0,
    10,
    20,
    30,
    40,
    50,
    60,
    70,
    80,
    90,
    95,
    99,
    100,
  ];
  static const List<String> _toneTopLeftLabels = <String>[
    '0',
    '10',
    '20',
    '30',
    '40',
    '50',
    '60',
    '70',
    '80',
    '90',
    '95',
    '99',
    '100',
  ];

  @override
  Widget build(BuildContext context) {
    final borderColor = Theme.of(context).colorScheme.outlineVariant;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _panel(
          context,
          title: 'Tonal Palettes',
          borderColor: borderColor,
          child: _buildTonalPalettesGrid(context),
        ),
        const SizedBox(height: 12),
        _panel(
          context,
          title: 'Light Theme',
          borderColor: borderColor,
          backgroundColor: lightScheme.surface,
          child: _buildThemeGrid(context, lightScheme),
        ),
        const SizedBox(height: 12),
        _panel(
          context,
          title: 'Dark Theme',
          borderColor: borderColor,
          backgroundColor: darkScheme.surface,
          child: _buildThemeGrid(context, darkScheme),
        ),
        const SizedBox(height: 12),
        _panel(
          context,
          title: 'Surfaces (Light & Dark)',
          borderColor: borderColor,
          child: _buildSurfacesGrid(context),
        ),
      ],
    );
  }

  Widget _panel(
    BuildContext context, {
    required String title,
    required Color borderColor,
    required Widget child,
    Color? backgroundColor,
  }) {
    final resolvedBackground =
        backgroundColor ?? Theme.of(context).colorScheme.surface;
    final titleColor = _readableTextColor(resolvedBackground);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: resolvedBackground,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: titleColor),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }

  Widget _buildTonalPalettesGrid(BuildContext context) {
    final rows = <_TonalRow>[
      _TonalRow('Primary', lightScheme.primary, const <String>[
        'Primary0',
        'Primary10',
        'Primary20',
        'Primary30',
        'Primary40',
        'Primary50',
        'Primary60',
        'Primary70',
        'Primary80',
        'Primary90',
        'Primary95',
        'Primary99',
        'Primary100',
      ]),
      _TonalRow('Secondary', lightScheme.secondary, const <String>[
        'Secondary0',
        'Secondary10',
        'Secondary20',
        'Secondary30',
        'Secondary40',
        'Secondary50',
        'Secondary60',
        'Secondary70',
        'Secondary80',
        'Secondary90',
        'Secondary95',
        'Secondary99',
        'Secondary100',
      ]),
      _TonalRow('Tertiary', lightScheme.tertiary, const <String>[
        'Tertiary0',
        'Tertiary10',
        'Tertiary20',
        'Tertiary30',
        'Tertiary40',
        'Tertiary50',
        'Tertiary60',
        'Tertiary70',
        'Tertiary80',
        'Tertiary90',
        'Tertiary95',
        'Tertiary99',
        'Tertiary100',
      ]),
      _TonalRow('Error', lightScheme.error, const <String>[
        'Error0',
        'Error10',
        'Error20',
        'Error30',
        'Error40',
        'Error50',
        'Error60',
        'Error70',
        'Error80',
        'Error90',
        'Error95',
        'Error99',
        'Error100',
      ]),
      _TonalRow('Neutral', lightScheme.surface, const <String>[
        'Neutral0',
        'Neutral10',
        'Neutral20',
        'Neutral30',
        'Neutral40',
        'Neutral50',
        'Neutral60',
        'Neutral70',
        'Neutral80',
        'Neutral90',
        'Neutral95',
        'Neutral99',
        'Neutral100',
      ]),
      _TonalRow('Neutral Variant', lightScheme.surfaceContainerHighest,
          const <String>[
        'NeutralVariant0',
        'NeutralVariant10',
        'NeutralVariant20',
        'NeutralVariant30',
        'NeutralVariant40',
        'NeutralVariant50',
        'NeutralVariant60',
        'NeutralVariant70',
        'NeutralVariant80',
        'NeutralVariant90',
        'NeutralVariant95',
        'NeutralVariant99',
        'NeutralVariant100',
      ]),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final available = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.of(context).size.width;
        const roleWidth = 130.0;
        final toneWidth = math.max(
          36.0,
          (available - roleWidth) / _tones.length,
        );

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Table(
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            columnWidths: _tonalColumnWidths(toneWidth),
            border: TableBorder.all(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
            children: [
              ...rows.map(
                (row) => TableRow(
                  children: [
                    _roleCell(context, row.label),
                    ..._tones.asMap().entries.map((entry) {
                      final index = entry.key;
                      final tone = entry.value;
                      final color = _tonalColor(row.baseColor, tone);
                      return _swatchCell(
                        context,
                        color,
                        topLeft: _toneTopLeftLabels[index],
                        bottomRight: row.bottomRightLabels[index],
                        showBottomRight: false,
                        topCentered: true,
                      );
                    }),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Map<int, TableColumnWidth> _tonalColumnWidths(double toneWidth) {
    final widths = <int, TableColumnWidth>{0: const FixedColumnWidth(130)};
    for (var i = 1; i <= _tones.length; i++) {
      widths[i] = FixedColumnWidth(toneWidth);
    }
    return widths;
  }

  Widget _buildThemeGrid(BuildContext context, ColorScheme scheme) {
    final isLight = scheme.brightness == Brightness.light;
    final rows = <_TokenRow>[
      _TokenRow('Primary', [
        _TokenCell(
          'Primary',
          scheme.primary,
          isLight ? 'Primary40' : 'Primary80',
        ),
        _TokenCell(
          'On Primary',
          scheme.onPrimary,
          isLight ? 'Primary100' : 'Primary20',
        ),
        _TokenCell(
          'Primary Container',
          scheme.primaryContainer,
          isLight ? 'Primary90' : 'Primary30',
        ),
        _TokenCell(
          'On Primary Container',
          scheme.onPrimaryContainer,
          isLight ? 'Primary10' : 'Primary90',
        ),
      ]),
      _TokenRow('Secondary', [
        _TokenCell(
          'Secondary',
          scheme.secondary,
          isLight ? 'Secondary40' : 'Secondary80',
        ),
        _TokenCell(
          'On Secondary',
          scheme.onSecondary,
          isLight ? 'Secondary100' : 'Secondary20',
        ),
        _TokenCell(
          'Secondary Container',
          scheme.secondaryContainer,
          isLight ? 'Secondary90' : 'Secondary30',
        ),
        _TokenCell(
          'On Secondary Container',
          scheme.onSecondaryContainer,
          isLight ? 'Secondary10' : 'Secondary90',
        ),
      ]),
      _TokenRow('Tertiary', [
        _TokenCell(
          'Tertiary',
          scheme.tertiary,
          isLight ? 'Tertiary40' : 'Tertiary80',
        ),
        _TokenCell(
          'On Tertiary',
          scheme.onTertiary,
          isLight ? 'Tertiary100' : 'Tertiary20',
        ),
        _TokenCell(
          'Tertiary Container',
          scheme.tertiaryContainer,
          isLight ? 'Tertiary90' : 'Tertiary30',
        ),
        _TokenCell(
          'On Tertiary Container',
          scheme.onTertiaryContainer,
          isLight ? 'Tertiary10' : 'Tertiary90',
        ),
      ]),
      _TokenRow('Error', [
        _TokenCell('Error', scheme.error, isLight ? 'Error40' : 'Error80'),
        _TokenCell(
          'On Error',
          scheme.onError,
          isLight ? 'Error100' : 'Error20',
        ),
        _TokenCell(
          'Error Container',
          scheme.errorContainer,
          isLight ? 'Error90' : 'Error30',
        ),
        _TokenCell(
          'On Error Container',
          scheme.onErrorContainer,
          isLight ? 'Error10' : 'Error90',
        ),
      ]),
      _TokenRow('Neutral', [
        _TokenCell(
          'Background',
          scheme.surface,
          isLight ? 'Neutral99' : 'Neutral10',
        ),
        _TokenCell(
          'On Background',
          scheme.onSurface,
          isLight ? 'Neutral10' : 'Neutral90',
        ),
        _TokenCell(
          'Surface',
          scheme.surface,
          isLight ? 'Neutral99' : 'Neutral10',
        ),
        _TokenCell(
          'On Surface',
          scheme.onSurface,
          isLight ? 'Neutral10' : 'Neutral90',
        ),
      ]),
      _TokenRow('Neutral Variant', [
        _TokenCell(
          'Surface Variant',
          scheme.surfaceContainerHighest,
          isLight ? 'NeutralVariant90' : 'NeutralVariant30',
        ),
        _TokenCell(
          'On Surface Variant',
          scheme.onSurfaceVariant,
          isLight ? 'NeutralVariant30' : 'NeutralVariant80',
        ),
        _TokenCell(
          'Outline',
          scheme.outline,
          isLight ? 'NeutralVariant50' : 'NeutralVariant60',
        ),
        _TokenCell(
          'Outline Variant',
          scheme.outlineVariant,
          isLight ? 'NeutralVariant80' : 'NeutralVariant30',
        ),
      ]),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final available = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.of(context).size.width;
        const roleWidth = 130.0;
        final tokenWidth = math.max(120.0, (available - roleWidth) / 4);

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Table(
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            columnWidths: <int, TableColumnWidth>{
              0: const FixedColumnWidth(130),
              1: FixedColumnWidth(tokenWidth),
              2: FixedColumnWidth(tokenWidth),
              3: FixedColumnWidth(tokenWidth),
              4: FixedColumnWidth(tokenWidth),
            },
            border: TableBorder.all(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
            children: [
              ...rows.map(
                (row) => TableRow(
                  children: [
                    _roleCell(context, row.label),
                    ...row.cells.map(
                      (cell) => _swatchCell(
                        context,
                        cell.color,
                        topLeft: cell.label,
                        bottomRight: cell.tokenLabel,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSurfacesGrid(BuildContext context) {
    final lightContainerBackground = lightScheme.surface;
    final darkContainerBackground = darkScheme.surface;

    final lightRows = <_SurfaceGridRow>[
      const _SurfaceGridRow(0, 'Surface', ''),
      const _SurfaceGridRow(
        1,
        'Surface at +1',
        '+ 5% Primary',
      ),
      const _SurfaceGridRow(
        2,
        'Surface at +2',
        '+ 8% Primary',
      ),
      const _SurfaceGridRow(
        3,
        'Surface at +3',
        '+ 11% Primary',
      ),
      const _SurfaceGridRow(
        4,
        'Surface at +4',
        '+ 12% Primary',
      ),
      const _SurfaceGridRow(
        5,
        'Surface at +5',
        '+ 14% Primary',
      ),
    ];

    final darkRows = <_SurfaceGridRow>[
      const _SurfaceGridRow(0, 'Surface', ''),
      const _SurfaceGridRow(
        1,
        'Surface at +1',
        '+ 5% Primary',
      ),
      const _SurfaceGridRow(
        2,
        'Surface at +2',
        '+ 8% Primary',
      ),
      const _SurfaceGridRow(
        3,
        'Surface at +3',
        '+ 11% Primary',
      ),
      const _SurfaceGridRow(
        4,
        'Surface at +4',
        '+ 12% Primary',
      ),
      const _SurfaceGridRow(
        5,
        'Surface at +5',
        '+ 14% Primary',
      ),
    ];

    final borderColor = Theme.of(context).colorScheme.outlineVariant;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _surfaceSubPanel(
            context,
            title: 'Surfaces - Light',
            borderColor: borderColor,
            backgroundColor: lightContainerBackground,
            child: _buildSingleSurfaceGrid(
              context,
              scheme: lightScheme,
              rows: lightRows,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _surfaceSubPanel(
            context,
            title: 'Surfaces - Dark',
            borderColor: borderColor,
            backgroundColor: darkContainerBackground,
            child: _buildSingleSurfaceGrid(
              context,
              scheme: darkScheme,
              rows: darkRows,
            ),
          ),
        ),
      ],
    );
  }

  Widget _surfaceSubPanel(
    BuildContext context, {
    required String title,
    required Color borderColor,
    required Color backgroundColor,
    required Widget child,
  }) {
    final titleColor = _readableTextColor(backgroundColor);
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(color: titleColor),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }

  Widget _buildSingleSurfaceGrid(
    BuildContext context, {
    required ColorScheme scheme,
    required List<_SurfaceGridRow> rows,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final available = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.of(context).size.width;
        final toneWidth = math.max(140.0, available);

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Table(
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            columnWidths: <int, TableColumnWidth>{
              0: FixedColumnWidth(toneWidth),
            },
            border: TableBorder.all(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
            children: [
              ...rows.map(
                (row) => TableRow(
                  children: [
                    _surfaceSwatchCell(
                      context,
                      scheme: scheme,
                      elevationLevel: row.elevationLevel,
                      topLeft: row.topLeft,
                      bottomRight: row.bottomRight,
                      showBottomRight: row.bottomRight.isNotEmpty,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _roleCell(BuildContext context, String text) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.centerLeft,
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      child: Text(text, style: Theme.of(context).textTheme.labelMedium),
    );
  }

  Widget _swatchCell(
    BuildContext context,
    Color color, {
    required String topLeft,
    required String bottomRight,
    bool showBottomRight = true,
    bool topCentered = false,
  }) {
    final foreground = _readableTextColor(color);

    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      color: color,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Align(
            alignment: topCentered ? Alignment.topCenter : Alignment.topLeft,
            child: Text(
              topLeft,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: topCentered ? TextAlign.center : TextAlign.left,
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: foreground),
            ),
          ),
          if (showBottomRight)
            Align(
              alignment: Alignment.bottomRight,
              child: Text(
                bottomRight,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.right,
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(color: foreground),
              ),
            ),
        ],
      ),
    );
  }

  Widget _surfaceSwatchCell(
    BuildContext context, {
    required ColorScheme scheme,
    required int elevationLevel,
    required String topLeft,
    required String bottomRight,
    required bool showBottomRight,
  }) {
    final resolvedColor = _surfaceColorForLevel(scheme, elevationLevel);
    final foreground = _readableTextColor(resolvedColor);

    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      color: resolvedColor,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Text(
              topLeft,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.left,
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: foreground),
            ),
          ),
          if (showBottomRight)
            Align(
              alignment: Alignment.bottomRight,
              child: Text(
                bottomRight,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.right,
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(color: foreground),
              ),
            ),
        ],
      ),
    );
  }

  Color _readableTextColor(Color background) {
    final isDark =
        ThemeData.estimateBrightnessForColor(background) == Brightness.dark;
    return isDark ? Colors.white : Colors.black;
  }

  Color _tonalColor(Color source, int tone) {
    if (tone <= 0) {
      return Colors.black;
    }
    if (tone >= 100) {
      return Colors.white;
    }

    final hsl = HSLColor.fromColor(source);
    return hsl.withLightness(tone / 100).toColor();
  }

  Color _surfaceColorForLevel(ColorScheme scheme, int level) {
    if (level <= 0) {
      return scheme.surface;
    }

    final opacity = switch (level) {
      1 => 0.05,
      2 => 0.08,
      3 => 0.11,
      4 => 0.12,
      _ => 0.14,
    };

    return Color.alphaBlend(
      scheme.primary.withValues(alpha: opacity),
      scheme.surface,
    );
  }

}

class _TonalRow {
  const _TonalRow(this.label, this.baseColor, this.bottomRightLabels);
  final String label;
  final Color baseColor;
  final List<String> bottomRightLabels;
}

class _TokenCell {
  const _TokenCell(this.label, this.color, this.tokenLabel);
  final String label;
  final Color color;
  final String tokenLabel;
}

class _TokenRow {
  const _TokenRow(this.label, this.cells);
  final String label;
  final List<_TokenCell> cells;
}

class _SurfaceGridRow {
  const _SurfaceGridRow(
    this.elevationLevel,
    this.topLeft,
    this.bottomRight,
  );
  final int elevationLevel;
  final String topLeft;
  final String bottomRight;
}
