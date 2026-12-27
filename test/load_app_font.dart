import 'package:flutter/services.dart';

/// The default test font is much wider than the real one.
Future<void> loadAppFont() async {
  final font = FontLoader('IBMPlexSansArabic')
    ..addFont(rootBundle.load('assets/fonts/IBMPlexSansArabic-Regular.ttf'));
  await font.load();
}
