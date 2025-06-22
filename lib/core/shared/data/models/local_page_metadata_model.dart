// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:job_assistant_clean/core/shared/domain/entities/pagination_metadata_entity.dart';

class LocalPageMetadataModel extends PageMetadataEntity {
  LocalPageMetadataModel({
    required int page,
    required int pageSize,
    required bool hasAllPages,
    int? totalPages,
  }) : _page = page,
       _pageSize = pageSize,
       _hasAllPages = hasAllPages,
       _totalPages = totalPages;

  final int _page;
  final int _pageSize;
  final bool _hasAllPages;
  final int? _totalPages;

  factory LocalPageMetadataModel.first(int pageSize) =>
      LocalPageMetadataModel(page: 0, pageSize: pageSize, hasAllPages: false);

  LocalPageMetadataModel next() =>
      copyWith(page: page + 1, hasAllPages: page + 1 >= 2);

  @override
  bool get hasAllPages => _hasAllPages;

  @override
  int get page => _page;

  @override
  int get pageSize => _pageSize;

  @override
  int? get totalPages => _totalPages;

  LocalPageMetadataModel copyWith({
    int? page,
    int? pageSize,
    bool? hasAllPages,
    int? totalPages,
  }) {
    return LocalPageMetadataModel(
      page: page ?? this.page,
      pageSize: pageSize ?? this.pageSize,
      hasAllPages: hasAllPages ?? this.hasAllPages,
      totalPages: totalPages ?? this.totalPages,
    );
  }
}
