import 'package:flutter/foundation.dart';

/// Safe, plain-text Daily GK entry (never executes arbitrary HTML/scripts).
@immutable
class GkItem {
  const GkItem({
    required this.id,
    required this.title,
    required this.summary,
    required this.category,
    required this.languageCode,
    required this.publishedDateIso,
    this.isBookmarked = false,
  });

  final String id;
  final String title;
  final String summary;
  final String category;
  final String languageCode;
  final String publishedDateIso;
  final bool isBookmarked;

  GkItem copyWith({bool? isBookmarked}) {
    return GkItem(
      id: id,
      title: title,
      summary: summary,
      category: category,
      languageCode: languageCode,
      publishedDateIso: publishedDateIso,
      isBookmarked: isBookmarked ?? this.isBookmarked,
    );
  }
}
