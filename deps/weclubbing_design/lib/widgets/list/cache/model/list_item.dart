import 'package:moor/moor.dart';

import '../database/database.dart';

part 'list_item.g.dart';

///
class DSListCacheTable extends Table {
  ///
  IntColumn get index => integer()();

  ///
  TextColumn get content => text()();

  ///
  TextColumn get type => text()();

  @override
  Set<Column> get primaryKey => {index};
}

///
@UseDao(tables: [DSListCacheTable])
class DSListItemModel extends DatabaseAccessor<DSListDatabase>
    with _$DSListItemModelMixin {
  /// this constructor is required so that the main database can create an instance
  /// of this object.
  DSListItemModel(DSListDatabase db) : super(db);

  ///
  Future<List<DSListCacheTableData>> selectIndexRangeDataInOrder({
    required int startIndex,
    required int endIndex,
    required String type,
  }) {
    return (select(dSListCacheTable)
          ..where((filter) =>
              filter.index.isBiggerOrEqualValue(startIndex) &
              filter.index.isSmallerOrEqualValue(endIndex) &
              filter.type.equals(type))
          ..orderBy([(table) => OrderingTerm.asc(table.index)]))
        .get();
  }

  ///
  Future<List<DSListCacheTableData>> selectDataFromIndexInOrder({
    required int startIndex,
    required int count,
    required String type,
  }) {
    return (select(dSListCacheTable)
          ..orderBy([(table) => OrderingTerm.asc(table.index)])
          ..where((filter) =>
              filter.index.isBiggerOrEqualValue(startIndex) &
              filter.type.equals(type))
          ..limit(count))
        .get();
  }

  ///
  Future<int> deleteAllForType([String? type]) {
    if (type != null) {
      return (delete(dSListCacheTable)..where((tbl) => tbl.type.equals(type)))
          .go();
    } else {
      return delete(dSListCacheTable).go();
    }
  }

  ///
  Future<void> insertList(List<DSListCacheTableData> list) {
    if (list.isNotEmpty) {
      return batch((batch) {
        batch.insertAll(dSListCacheTable, list);
      });
    }
    return Future.error('插入的数组为空');
  }

  ///
  static void clearTable() {
    DSListDatabase().dSListItemModel.deleteAllForType();
  }
}
