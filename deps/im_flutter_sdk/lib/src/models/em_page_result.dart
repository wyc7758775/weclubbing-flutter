import 'dart:ui';

import 'package:flutter/foundation.dart';

/// 游标查询元素序列化为 [T]
typedef EMPageResultListItemFromJson<T> = T Function(dynamic obj);

/// 游标查询元素序列化 [Map]
typedef EMPageResultListItemToJson<T> = Map<String, dynamic> Function(T obj);

/// 游标查询结果
@immutable
class EMPageResult<T> {
  /// 构造
  const EMPageResult({
    this.count = 0,
    this.list,
  });

  /// 游标
  final int count;

  /// 数据
  final List<T>? list;

  /// 序列化为 [EMPageResult]
  factory EMPageResult.fromJson(
    Map<String, dynamic>? map, {
    EMPageResultListItemFromJson<T>? listItemFromJson,
  }) {
    if (map == null) {
      return const EMPageResult();
    }
    final _result = EMPageResult<T>(
      count: (map['count'] ?? 0) as int,
    );
    final _list = <T>[];

    if (listItemFromJson != null) {
      for (final v in map['list'] as List<T>) {
        if (v != null) {
          _list.add(listItemFromJson(v));
        }
      }
    }
    return _result.copyWith(list: _list);
  }

  /// 序列化为 [Map]
  Map<String, dynamic> toJson({
    EMPageResultListItemToJson<T>? listItemToJson,
  }) {
    final _data = <String, dynamic>{};
    _data['count'] = count;
    _data['list'] =
        listItemToJson != null ? list?.map((e) => listItemToJson(e)) : null;
    return _data;
  }

  /// 拷贝
  EMPageResult<T> copyWith({
    int? count,
    List<T>? list,
  }) =>
      EMPageResult<T>(
        count: count ?? this.count,
        list: list ?? this.list,
      );

  /// 合并
  EMPageResult<T> merge(EMPageResult<T>? other) => copyWith(
        count: other?.count,
        list: other?.list,
      );

  /// 打印
  void debugLog() => debugPrint('EMPageResult<$T>: ${toString()}');

  @override
  String toString() => toJson().toString();

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      count,
      list,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is EMPageResult<T> &&
        other.count == count &&
        other.list == list;
  }
}
