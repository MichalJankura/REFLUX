/// Small RFC 4180 style CSV codec. Semicolon is the default separator because
/// that is what Excel expects under a Slovak locale.
List<List<String>> decodeCsv(String input, {String separator = ';'}) {
  final text = input.startsWith('\uFEFF') ? input.substring(1) : input;
  final rows = <List<String>>[];
  var row = <String>[];
  final cell = StringBuffer();
  var quoted = false;

  void endCell() {
    row.add(cell.toString());
    cell.clear();
  }

  void endRow() {
    endCell();
    if (row.any((c) => c.trim().isNotEmpty)) rows.add(row);
    row = [];
  }

  for (var i = 0; i < text.length; i++) {
    final char = text[i];
    if (quoted) {
      if (char != '"') {
        cell.write(char);
      } else if (i + 1 < text.length && text[i + 1] == '"') {
        cell.write('"');
        i++;
      } else {
        quoted = false;
      }
    } else if (char == '"') {
      quoted = true;
    } else if (char == separator) {
      endCell();
    } else if (char == '\n') {
      endRow();
    } else if (char != '\r') {
      cell.write(char);
    }
  }
  if (cell.isNotEmpty || row.isNotEmpty) endRow();
  return rows;
}

String encodeCsv(List<List<Object?>> rows, {String separator = ';'}) {
  String encode(Object? value) {
    var text = value?.toString() ?? '';
    // Free text starting with a formula character would be executed by Excel.
    if (value is String && text.isNotEmpty && '=+-@\t'.contains(text[0])) text = "'$text";
    final needsQuotes = text.contains(separator) ||
        text.contains('"') ||
        text.contains('\n') ||
        text.contains('\r');
    return needsQuotes ? '"${text.replaceAll('"', '""')}"' : text;
  }

  // The BOM makes Excel read the file as UTF-8.
  return '\uFEFF${rows.map((r) => r.map(encode).join(separator)).join('\r\n')}\r\n';
}
