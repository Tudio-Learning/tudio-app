import 'package:flutter/foundation.dart';

enum CatalogMode { normal, revision }

@immutable
class CatalogSubject {
  const CatalogSubject({
    required this.id,
    required this.title,
    required this.contentVersion,
    this.isPublished = true,
  });

  final String id;
  final String title;
  final String contentVersion;
  final bool isPublished;
}

@immutable
class CatalogChapter {
  const CatalogChapter({
    required this.id,
    required this.subjectId,
    required this.title,
    required this.contentVersion,
    required this.availableLanguages,
    this.revisionScopeLabel,
    this.isPublished = true,
  });

  final String id;
  final String subjectId;
  final String title;
  final String contentVersion;
  final List<String> availableLanguages;

  /// Server-defined scope label for Revision mode (may span chapters).
  final String? revisionScopeLabel;
  final bool isPublished;
}

@immutable
class TeacherVoice {
  const TeacherVoice({
    required this.id,
    required this.displayName,
    required this.languageCode,
    this.isAvailable = true,
  });

  final String id;
  final String displayName;
  final String languageCode;
  final bool isAvailable;
}
