// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:job_assistant_clean/core/shared/domain/entities/pagination_metadata_entity.dart';

class FirebasePageMetadataModel extends PageMetadataEntity {
  FirebasePageMetadataModel({
    required int page,
    required int pageSize,
    required bool hasAllPages,
    this.lastDocument,
  }) : _page = page,
       _pageSize = pageSize,
       _hasAllPages = hasAllPages;

  factory FirebasePageMetadataModel.first(int pageSize) =>
      FirebasePageMetadataModel(
        page: -1,
        pageSize: pageSize,
        hasAllPages: false,
        lastDocument: null,
      );

  FirebasePageMetadataModel next(DocumentSnapshot lastDocument) =>
      copyWith(page: page + 1, lastDocument: lastDocument);

  FirebasePageMetadataModel last() => copyWith(hasAllPages: true);

  final int _page;
  final int _pageSize;
  final bool _hasAllPages;

  DocumentSnapshot? lastDocument;

  @override
  bool get hasAllPages => _hasAllPages;

  @override
  int get page => _page;

  @override
  int get pageSize => _pageSize;

  @override
  int? get totalPages => null;

  FirebasePageMetadataModel copyWith({
    int? page,
    int? pageSize,
    bool? hasAllPages,
    DocumentSnapshot? lastDocument,
  }) {
    return FirebasePageMetadataModel(
      page: page ?? _page,
      pageSize: pageSize ?? _pageSize,
      hasAllPages: hasAllPages ?? _hasAllPages,
      lastDocument: lastDocument ?? this.lastDocument,
    );
  }
}
