// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// **************************************************************************
// MoorGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps, unnecessary_this
class DSListCacheTableData extends DataClass
    implements Insertable<DSListCacheTableData> {
  ///
  final int index;

  ///
  final String content;

  ///
  final String type;
  DSListCacheTableData(
      {required this.index, required this.content, required this.type});
  factory DSListCacheTableData.fromData(
      Map<String, dynamic> data, GeneratedDatabase db,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    final intType = db.typeSystem.forDartType<int>();
    final stringType = db.typeSystem.forDartType<String>();
    return DSListCacheTableData(
      index: intType.mapFromDatabaseResponse(data['${effectivePrefix}index'])!,
      content: stringType
          .mapFromDatabaseResponse(data['${effectivePrefix}content'])!,
      type: stringType.mapFromDatabaseResponse(data['${effectivePrefix}type'])!,
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['index'] = Variable<int>(index);
    map['content'] = Variable<String>(content);
    map['type'] = Variable<String>(type);
    return map;
  }

  DSListCacheTableCompanion toCompanion(bool nullToAbsent) {
    return DSListCacheTableCompanion(
      index: Value(index),
      content: Value(content),
      type: Value(type),
    );
  }

  factory DSListCacheTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return DSListCacheTableData(
      index: serializer.fromJson<int>(json['index']),
      content: serializer.fromJson<String>(json['content']),
      type: serializer.fromJson<String>(json['type']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'index': serializer.toJson<int>(index),
      'content': serializer.toJson<String>(content),
      'type': serializer.toJson<String>(type),
    };
  }

  DSListCacheTableData copyWith({int? index, String? content, String? type}) =>
      DSListCacheTableData(
        index: index ?? this.index,
        content: content ?? this.content,
        type: type ?? this.type,
      );
  @override
  String toString() {
    return (StringBuffer('DSListCacheTableData(')
          ..write('index: $index, ')
          ..write('content: $content, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      $mrjf($mrjc(index.hashCode, $mrjc(content.hashCode, type.hashCode)));
  @override
  bool operator ==(dynamic other) =>
      identical(this, other) ||
      (other is DSListCacheTableData &&
          other.index == this.index &&
          other.content == this.content &&
          other.type == this.type);
}

class DSListCacheTableCompanion extends UpdateCompanion<DSListCacheTableData> {
  final Value<int> index;
  final Value<String> content;
  final Value<String> type;
  const DSListCacheTableCompanion({
    this.index = const Value.absent(),
    this.content = const Value.absent(),
    this.type = const Value.absent(),
  });
  DSListCacheTableCompanion.insert({
    this.index = const Value.absent(),
    required String content,
    required String type,
  })   : content = Value(content),
        type = Value(type);
  static Insertable<DSListCacheTableData> custom({
    Expression<int>? index,
    Expression<String>? content,
    Expression<String>? type,
  }) {
    return RawValuesInsertable({
      if (index != null) 'index': index,
      if (content != null) 'content': content,
      if (type != null) 'type': type,
    });
  }

  DSListCacheTableCompanion copyWith(
      {Value<int>? index, Value<String>? content, Value<String>? type}) {
    return DSListCacheTableCompanion(
      index: index ?? this.index,
      content: content ?? this.content,
      type: type ?? this.type,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (index.present) {
      map['index'] = Variable<int>(index.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DSListCacheTableCompanion(')
          ..write('index: $index, ')
          ..write('content: $content, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }
}

class $DSListCacheTableTable extends DSListCacheTable
    with TableInfo<$DSListCacheTableTable, DSListCacheTableData> {
  final GeneratedDatabase _db;
  final String? _alias;
  $DSListCacheTableTable(this._db, [this._alias]);
  final VerificationMeta _indexMeta = const VerificationMeta('index');
  @override
  late final GeneratedIntColumn index = _constructIndex();
  GeneratedIntColumn _constructIndex() {
    return GeneratedIntColumn(
      'index',
      $tableName,
      false,
    );
  }

  final VerificationMeta _contentMeta = const VerificationMeta('content');
  @override
  late final GeneratedTextColumn content = _constructContent();
  GeneratedTextColumn _constructContent() {
    return GeneratedTextColumn(
      'content',
      $tableName,
      false,
    );
  }

  final VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedTextColumn type = _constructType();
  GeneratedTextColumn _constructType() {
    return GeneratedTextColumn(
      'type',
      $tableName,
      false,
    );
  }

  @override
  List<GeneratedColumn> get $columns => [index, content, type];
  @override
  $DSListCacheTableTable get asDslTable => this;
  @override
  String get $tableName => _alias ?? 'd_s_list_cache_table';
  @override
  final String actualTableName = 'd_s_list_cache_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<DSListCacheTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('index')) {
      context.handle(
          _indexMeta, index.isAcceptableOrUnknown(data['index']!, _indexMeta));
    }
    if (data.containsKey('content')) {
      context.handle(_contentMeta,
          content.isAcceptableOrUnknown(data['content']!, _contentMeta));
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {index};
  @override
  DSListCacheTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : null;
    return DSListCacheTableData.fromData(data, _db, prefix: effectivePrefix);
  }

  @override
  $DSListCacheTableTable createAlias(String alias) {
    return $DSListCacheTableTable(_db, alias);
  }
}

abstract class _$DSListDatabase extends GeneratedDatabase {
  _$DSListDatabase(QueryExecutor e) : super(SqlTypeSystem.defaultInstance, e);
  _$DSListDatabase.connect(DatabaseConnection c) : super.connect(c);
  late final $DSListCacheTableTable dSListCacheTable =
      $DSListCacheTableTable(this);
  late final DSListItemModel dSListItemModel =
      DSListItemModel(this as DSListDatabase);
  @override
  Iterable<TableInfo> get allTables => allSchemaEntities.whereType<TableInfo>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [dSListCacheTable];
}
