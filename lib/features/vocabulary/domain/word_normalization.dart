import 'package:unorm_dart/unorm_dart.dart' as unicode;

final _whitespace = RegExp(r'\s+', unicode: true);

/// Preserve the displayed spelling separately. ZWNJ is significant in Persian.
String normalizeWordKey(String value, {required String language}) {
  final normalized = unicode
      .nfkc(value)
      .toLowerCase()
      .trim()
      .replaceAll(_whitespace, ' ');
  if (language.split('-').first.toLowerCase() == 'fa') {
    return normalized.replaceAll('ي', 'ی').replaceAll('ك', 'ک');
  }
  return normalized;
}
