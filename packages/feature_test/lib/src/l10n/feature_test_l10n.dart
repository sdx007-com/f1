import 'package:flutter/widgets.dart';

import 'feature_test_localizations.dart';

export 'feature_test_localizations.dart';

extension FeatureTestL10nBuildContext on BuildContext {
  FeatureTestLocalizations get featureTestL10n {
    final localizations = Localizations.of<FeatureTestLocalizations>(
      this,
      FeatureTestLocalizations,
    );
    assert(
      localizations != null,
      'FeatureTestLocalizations not found in widget tree.',
    );
    return localizations!;
  }
}
