import 'package:flutter/material.dart';

class MyLoremParagraph extends StatelessWidget {

    const MyLoremParagraph({super.key});

    static const String lorem = '''
Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent imperdiet mi sed diam consequat convallis. In eget lectus varius, commodo tortor quis, accumsan ante. Cras et massa eu lacus auctor pretium. Aliquam eu tincidunt mi, pharetra auctor ante. Maecenas in ex viverra, porta nisl sed, dictum ante. Sed vitae velit rhoncus, finibus leo accumsan, eleifend turpis. Nulla facilisi. Duis a erat dui. Nulla dignissim felis non massa mattis ornare.

Sed auctor fermentum ligula sed gravida. Pellentesque euismod mauris eget lorem maximus, nec consequat ex lobortis. Curabitur vel sodales purus, eu mattis dolor. Quisque pharetra ipsum vel felis eleifend laoreet. Maecenas neque lorem, cursus mattis felis ut, volutpat consectetur urna. Nulla sit amet sem sit amet urna faucibus aliquam. Mauris sit amet rhoncus lorem, in placerat tellus. Proin viverra efficitur maximus. Praesent hendrerit leo at bibendum imperdiet. Ut massa justo, facilisis eget ex non, gravida elementum nunc. Praesent finibus erat orci, at viverra lorem auctor et. In at enim malesuada dui ultricies viverra. Nam interdum dui lectus.

Morbi at est posuere, lacinia odio id, malesuada urna. Mauris ac condimentum turpis. Nunc vel luctus eros. Proin ac metus in augue interdum gravida at in purus. Lorem ipsum dolor sit amet, consectetur adipiscing elit. In elementum commodo massa, ut ultrices odio porta sed. Maecenas vulputate porta finibus. Aenean venenatis facilisis luctus.
''';

    @override
    Widget build(BuildContext context) {

        return Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
                lorem,
                style: Theme.of(context).textTheme.bodyLarge,
            ),
        );
    }
}