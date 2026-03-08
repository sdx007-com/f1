import 'package:flutter/material.dart';

class MyLoremParagraph extends StatelessWidget {
  const MyLoremParagraph({
    super.key,
    this.text = _defaultText,
    this.padding = const EdgeInsets.all(16),
    this.style,
  });

  static const String _defaultText =
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent imperdiet mi sed diam consequat convallis. In eget lectus varius, commodo tortor quis, accumsan ante. Cras et massa eu lacus auctor pretium. Aliquam eu tincidunt mi, pharetra auctor ante. Maecenas in ex viverra, porta nisl sed, dictum ante. Sed vitae velit rhoncus, finibus leo accumsan, eleifend turpis. Nulla facilisi.';

  final String text;
  final EdgeInsetsGeometry padding;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Text(text, style: style ?? Theme.of(context).textTheme.bodyLarge),
    );
  }
}
