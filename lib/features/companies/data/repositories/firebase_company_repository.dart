import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:job_assistant_clean/core/shared/data/models/firebase_page_metadata_model.dart';
import 'package:job_assistant_clean/core/shared/domain/entities/page.dart';
import 'package:job_assistant_clean/core/shared/domain/entities/result.dart';
import 'package:job_assistant_clean/core/shared/domain/errors/unknown_entity_error.dart';
import 'package:job_assistant_clean/features/companies/data/models/company_model.dart';
import 'package:job_assistant_clean/features/companies/domain/contracts/company_repository.dart';
import 'package:job_assistant_clean/features/companies/domain/entities/company_entity.dart';

class FirebaseCompanyRepository extends CompanyRepository {
  FirebaseCompanyRepository(this.firestore)
    : _companiesCollection = firestore
          .collection('companies')
          .withConverter(
            fromFirestore: (snapshot, _) =>
                CompanyModel.fromJson(snapshot.data()!),
            toFirestore: (CompanyModel model, _) => model.toJson(),
          );

  final FirebaseFirestore firestore;

  final CollectionReference<CompanyModel> _companiesCollection;

  final int pageSize = 10;

  @override
  Future<GetCompaniesPageResult> getCompaniesPage(
    covariant FirebasePageMetadataModel? paginationMetadata,
  ) async {
    try {
      final FirebasePageMetadataModel pageMeta =
          paginationMetadata ?? FirebasePageMetadataModel.first(pageSize);

      if (pageMeta.hasAllPages) {
        return success(Page.empty(pageMeta));
      }

      final query = pageMeta.lastDocument != null
          ? _companiesCollection.startAfterDocument(pageMeta.lastDocument!)
          : _companiesCollection;

      final result = await query.limit(pageMeta.pageSize).get();

      final nextPageMeta =
          result.docs.isEmpty || result.docs.length < pageMeta.pageSize
          ? pageMeta.last()
          : pageMeta.next(result.docs.last);

      return success(
        Page(
          entities: result.docs.map((doc) => doc.data().toEntity()).toList(),
          meta: nextPageMeta,
        ),
      );
    } catch (e) {
      return failure(UnknownEntityError('Invalid pagination metadata'));
    }
  }

  /// Retrieves a [CompanyEntity] by its [id].
  ///
  /// Throws an [UnknownEntityError] if the company is not found.
  @override
  Future<GetCompanyByIdResult> getCompanyById(String id) async {
    try {
      final doc = await _companiesCollection.doc(id).get();

      if (!doc.exists) {
        return failure(UnknownEntityError('Company not found'));
      }

      return success(doc.data()!.toEntity());
    } catch (e) {
      return failure(UnknownEntityError('Failed to fetch company'));
    }
  }

  @override
  Future<GetCompaniesByIdsResult> getCompaniesByIds(List<String> ids) async {
    try {
      final docs = await _companiesCollection.where('id', whereIn: ids).get();

      return success(docs.docs.map((doc) => doc.data().toEntity()).toList());
    } catch (e) {
      return failure(UnknownEntityError('Failed to fetch companies'));
    }
  }
}
