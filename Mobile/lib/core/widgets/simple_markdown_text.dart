/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';

/// Subset aligned with web `SimpleMarkdownBlock`: headings (#–######), lists (-), paragraphs, **bold**.
class SimpleMarkdownText extends StatelessWidget {
  const SimpleMarkdownText(
    this.markdown, {
    super.key,
    this.baseStyle,
    this.textAlign = TextAlign.start,
    this.textDirection,
  });

  final String markdown;
  final TextStyle? baseStyle;
  final TextAlign textAlign;
  final TextDirection? textDirection;

  static TextStyle _defaultBase(BuildContext context) {
    final t = Theme.of(context).textTheme.bodyMedium;
    return (t ?? const TextStyle()).copyWith(fontSize: 14, height: 1.55);
  }

  @override
  Widget build(BuildContext context) {
    final style = baseStyle ?? _defaultBase(context);
    final direction = textDirection ?? _detectTextDirection(markdown);
    final nodes = _parseBlocks(markdown.trim(), style, direction, textAlign);
    return Directionality(
      textDirection: direction,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: nodes,
      ),
    );
  }
}

List<InlineSpan> _inlineBold(String text, TextStyle base) {
  final spans = <InlineSpan>[];
  final boldPattern = RegExp(r'\*\*([^*]+)\*\*');
  var cursor = 0;

  for (final match in boldPattern.allMatches(text)) {
    if (match.start > cursor) {
      spans.add(TextSpan(text: text.substring(cursor, match.start), style: base));
    }

    final boldText = match.group(1);
    if (boldText != null && boldText.isNotEmpty) {
      spans.add(
        TextSpan(
          text: boldText,
          style: base.copyWith(fontWeight: FontWeight.w700),
        ),
      );
    }

    cursor = match.end;
  }

  if (cursor < text.length) {
    spans.add(TextSpan(text: text.substring(cursor), style: base));
  }

  return spans;
}

List<Widget> _parseBlocks(
  String md,
  TextStyle base,
  TextDirection textDirection,
  TextAlign textAlign,
) {
  final lines = md.replaceAll('\r\n', '\n').split('\n');
  final out = <Widget>[];
  var i = 0;
  while (i < lines.length) {
    final line = lines[i];
    if (line.trim().isEmpty) {
      i++;
      continue;
    }

    if (line.trim().startsWith('```')) {
      final fence = line.trim();
      final codeLines = <String>[];
      i++;
      while (i < lines.length && !lines[i].trim().startsWith('```')) {
        codeLines.add(lines[i]);
        i++;
      }
      if (i < lines.length && lines[i].trim().startsWith('```')) {
        i++;
      }
      out.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12, top: 4),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.24),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SelectableText(
                codeLines.join('\n').trim().isEmpty ? fence : codeLines.join('\n'),
                textDirection: TextDirection.ltr,
                style: base.copyWith(
                  fontFamily: 'monospace',
                  fontSize: (base.fontSize ?? 14) - 1,
                  height: 1.5,
                ),
              ),
            ),
          ),
        ),
      );
      continue;
    }

    final heading = RegExp(r'^(#{1,6})\s+(.*)$').firstMatch(line);
    if (heading != null) {
      final level = heading.group(1)!.length.clamp(1, 6);
      final fontSize = level <= 2 ? 15.0 : (level == 3 ? 14.0 : 13.0);
      final hStyle = base.copyWith(fontSize: fontSize, fontWeight: FontWeight.w700, height: 1.35);
      out.add(
        Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 8),
          child: Text.rich(
            TextSpan(children: _inlineBold(heading.group(2)!.trim(), hStyle)),
            textAlign: textAlign,
            textDirection: textDirection,
          ),
        ),
      );
      i++;
      continue;
    }

    if (RegExp(r'^\s*[-*+]\s+').hasMatch(line)) {
      final items = <String>[];
      while (i < lines.length && RegExp(r'^\s*[-*+]\s+').hasMatch(lines[i])) {
        items.add(lines[i].replaceFirst(RegExp(r'^\s*[-*+]\s+'), ''));
        i++;
      }
      out.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12, top: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: items.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  textDirection: textDirection,
                  children: [
                    Text('• ', style: base),
                    Expanded(
                      child: Text.rich(
                        TextSpan(children: _inlineBold(item, base)),
                        textDirection: textDirection,
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      );
      continue;
    }

    if (RegExp(r'^\s*\d+\.\s+').hasMatch(line)) {
      final items = <String>[];
      while (i < lines.length && RegExp(r'^\s*\d+\.\s+').hasMatch(lines[i])) {
        items.add(lines[i].replaceFirst(RegExp(r'^\s*\d+\.\s+'), ''));
        i++;
      }
      out.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12, top: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: items.asMap().entries.map((entry) {
              final index = entry.key + 1;
              final item = entry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  textDirection: textDirection,
                  children: [
                    Text('$index. ', style: base),
                    Expanded(
                      child: Text.rich(
                        TextSpan(children: _inlineBold(item, base)),
                        textDirection: textDirection,
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      );
      continue;
    }

    if (RegExp(r'^\s*\|').hasMatch(line)) {
      final rows = <List<String>>[];
      List<String> alignments = [];
      var hasSeparator = false;

      while (i < lines.length && RegExp(r'^\s*\|').hasMatch(lines[i])) {
        final rowText = lines[i].trim();
        final cells = rowText.split('|').map((c) => c.trim()).toList();
        if (cells.isNotEmpty && cells.first.isEmpty) cells.removeAt(0);
        if (cells.isNotEmpty && cells.last.isEmpty) cells.removeLast();

        final isSeparator = cells.every((c) => RegExp(r'^:?-+:?$').hasMatch(c));
        if (isSeparator) {
          hasSeparator = true;
          alignments = cells.map((c) {
            final start = c.startsWith(':');
            final end = c.endsWith(':');
            if (start && end) return 'center';
            if (end) return 'right';
            if (start) return 'left';
            return 'start';
          }).toList();
        } else {
          rows.add(cells);
        }
        i++;
      }

      if (rows.isNotEmpty) {
        final headerRow = hasSeparator && rows.isNotEmpty ? rows.first : null;
        final bodyRows = hasSeparator ? rows.skip(1).toList() : rows;

        var maxColumns = 0;
        if (headerRow != null) {
          maxColumns = headerRow.length;
        }
        for (final r in bodyRows) {
          if (r.length > maxColumns) {
            maxColumns = r.length;
          }
        }

        out.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 16, top: 4),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                defaultColumnWidth: const IntrinsicColumnWidth(),
                border: TableBorder.all(
                  color: Colors.white.withValues(alpha: 0.15),
                  width: 0.8,
                ),
                children: [
                  if (headerRow != null)
                    TableRow(
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.08)),
                      children: List.generate(maxColumns, (colIdx) {
                        final val = colIdx < headerRow.length ? headerRow[colIdx] : '';
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          child: Text.rich(
                            TextSpan(children: _inlineBold(val, base.copyWith(fontWeight: FontWeight.w700))),
                            textDirection: textDirection,
                            textAlign: _alignFor(alignments, colIdx, textDirection),
                          ),
                        );
                      }),
                    ),
                  ...bodyRows.map(
                    (row) => TableRow(
                      decoration: BoxDecoration(
                        color: bodyRows.indexOf(row) % 2 == 0 
                            ? Colors.transparent 
                            : Colors.white.withValues(alpha: 0.02),
                      ),
                      children: List.generate(maxColumns, (colIdx) {
                        final val = colIdx < row.length ? row[colIdx] : '';
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          child: Text.rich(
                            TextSpan(children: _inlineBold(val, base)),
                            textDirection: textDirection,
                            textAlign: _alignFor(alignments, colIdx, textDirection),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
        continue;
      }
    }

    final para = <String>[line];
    i++;
    while (i < lines.length) {
      final L = lines[i];
      if (L.trim().isEmpty) break;
      if (RegExp(r'^(#{1,6})\s+').hasMatch(L)) break;
      if (RegExp(r'^\s*-\s+').hasMatch(L)) break;
      para.add(L);
      i++;
    }
    out.add(
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text.rich(
          TextSpan(
            children: [
              for (var pi = 0; pi < para.length; pi++) ...[
                if (pi > 0) const TextSpan(text: '\n'),
                ..._inlineBold(para[pi], base),
              ],
            ],
          ),
          textAlign: textAlign,
          textDirection: textDirection,
        ),
      ),
    );
  }
  return out;
}

TextDirection _detectTextDirection(String text) {
  final stripped = text.replaceAll(RegExp(r'```[\s\S]*?```'), ' ');
  var arabicCount = 0;
  var latinCount = 0;

  for (final rune in stripped.runes) {
    final char = String.fromCharCode(rune);
    if (RegExp(r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF\uFB50-\uFDFF\uFE70-\uFEFF]').hasMatch(char)) {
      arabicCount++;
      continue;
    }
    if (RegExp(r'[A-Za-z]').hasMatch(char)) {
      latinCount++;
    }
  }

  if (arabicCount == 0 && latinCount == 0) {
    return TextDirection.ltr;
  }

  if (arabicCount > 0 && (latinCount == 0 || arabicCount >= latinCount)) {
    return TextDirection.rtl;
  }

  return TextDirection.ltr;
}

TextAlign _alignFor(List<String> alignments, int index, TextDirection direction) {
  if (index < alignments.length) {
    switch (alignments[index]) {
      case 'center':
        return TextAlign.center;
      case 'right':
        return TextAlign.right;
      case 'left':
        return TextAlign.left;
      default:
        break;
    }
  }
  return direction == TextDirection.rtl ? TextAlign.right : TextAlign.left;
}
