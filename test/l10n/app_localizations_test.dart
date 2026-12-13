import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/l10n/app_localizations.dart';

void main() {
  test('AppLocalizations loads English and Malayalam strings', () async {
    final en = await AppLocalizations.delegate.load(const Locale('en'));
    final ml = await AppLocalizations.delegate.load(const Locale('ml'));

    expect(en.navHome, 'Home');
    expect(ml.navHome, 'ഹോം');
    expect(en.isMalayalam, isFalse);
    expect(ml.isMalayalam, isTrue);
  });
}
