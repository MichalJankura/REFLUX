const _from = 'áäčďéěíĺľňóôöőŕřšťúůüűýžàâãåçèêëìîïñòõùûÿ';
const _to = 'aacdeeillnoooorrstuuuuyzaaaaceeeiiinoouuy';

/// Lowercases and strips diacritics so "ražný" matches "razny".
String normalizeText(String input) {
  final buffer = StringBuffer();
  for (final char in input.toLowerCase().trim().split('')) {
    final index = _from.indexOf(char);
    buffer.write(index >= 0 ? _to[index] : char);
  }
  return buffer.toString();
}

/// True when every word of [query] occurs in at least one of [fields].
bool matchesQuery(String query, Iterable<String> fields) {
  final words = normalizeText(query).split(RegExp(r'\s+'));
  final haystack = fields.map(normalizeText).join(' ');
  return words.every((word) => word.isEmpty || haystack.contains(word));
}
