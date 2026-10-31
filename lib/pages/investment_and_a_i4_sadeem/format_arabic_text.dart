

String formatArabicText(String text) {
  if (text.isEmpty) return text;

  const rtl = '\u2067';
  const end = '\u2069';

  return text.replaceAll('\r\n', '\n').split('\n').map((line) {
    if (line.trim().isEmpty) return '';

    final cleaned = line.trim();

    return '$rtl$cleaned$end';
  }).join('\n');
}
