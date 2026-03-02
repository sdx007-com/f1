import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyBrandLogo extends StatefulWidget {
  final double size;

  const MyBrandLogo({super.key, this.size = 300});

  @override
  State<MyBrandLogo> createState() => _MyBrandLogoState();
}

class _MyBrandLogoState extends State<MyBrandLogo> {
  String? svgString;

  @override
  void initState() {
    super.initState();
    _loadSvg();
  }

  Future<void> _loadSvg() async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final rawSvg = await rootBundle.loadString('assets/icons/MyBrandLogo.svg');

    final treeColor = isDark ? Colors.white : Colors.black;
    final eColor = Colors.blue;
    final lColor = Colors.green;

    // Remplacer fill="#000000" sur chaque path
    String updatedSvg = rawSvg
        .replaceAll('id="path_tree" fill="#000000"',
            'id="path_tree" fill="${_colorToHex(treeColor)}"')
        .replaceAll('id="path_E" fill="#000000"',
            'id="path_E" fill="${_colorToHex(eColor)}"')
        .replaceAll('id="path_L" fill="#000000"',
            'id="path_L" fill="${_colorToHex(lColor)}"');

    if (!mounted) return;

    setState(() {
      svgString = updatedSvg;
    });
  }

  String _colorToHex(Color color) =>
      '#${color.value.toRadixString(16).padLeft(8, '0').substring(2)}';

  @override
  Widget build(BuildContext context) {
    if (svgString == null) {
      return SizedBox(
        width: widget.size,
        height: widget.size,
        child: const CircularProgressIndicator(),
      );
    }
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: SvgPicture.string(svgString!, fit: BoxFit.contain),
    );
  }
}