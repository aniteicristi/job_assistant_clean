import 'package:job_assistant_clean/core/shared/domain/entities/pagination_metadata_entity.dart';

class Page<T> {
  Page({required this.entities, required this.meta});

  final List<T> entities;
  final PageMetadataEntity meta;

  factory Page.empty(PageMetadataEntity meta) => Page(entities: [], meta: meta);
}
