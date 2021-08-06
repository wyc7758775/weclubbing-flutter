import 'dart:ui';

import 'package:flutter/foundation.dart';

/// 游标查询元素序列化为 [T]
typedef EMCursorResultListItemFromJson<T> = T Function(dynamic obj);

/// 游标查询元素序列化 [Map]
typedef EMCursorResultListItemToJson<T> = Map<String, dynamic> Function(T obj);

/// 游标查询结果
@immutable
class EMCursorResult<T> {
  /// 构造
  const EMCursorResult({
    this.cursor,
    this.list,
  });

  /// 游标
  final String? cursor;

  /// 数据
  final List<T>? list;

  /// 序列化为 [EMCursorResult]
  factory EMCursorResult.fromJson(
    Map<String, dynamic>? map, {
    EMCursorResultListItemFromJson<T>? listItemFromJson,
  }) {
    if (map == null) {
      return const EMCursorResult();
    }
    final _result = EMCursorResult<T>(
      cursor: map['cursor'] as String?,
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
    EMCursorResultListItemToJson<T>? listItemToJson,
  }) {
    final _data = <String, dynamic>{};
    _data['cursor'] = cursor;
    _data['list'] =
        listItemToJson != null ? list?.map((e) => listItemToJson(e)) : null;
    return _data;
  }

  /// 拷贝
  EMCursorResult<T> copyWith({
    String? cursor,
    List<T>? list,
  }) =>
      EMCursorResult<T>(
        cursor: cursor ?? this.cursor,
        list: list ?? this.list,
      );

  /// 合并
  EMCursorResult<T> merge(EMCursorResult<T>? other) => copyWith(
        cursor: other?.cursor,
        list: other?.list,
      );

  /// 打印
  void debugLog() => debugPrint('EMCursorResult<$T>: ${toString()}');

  @override
  String toString() => toJson().toString();

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      cursor,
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
    return other is EMCursorResult<T> &&
        other.cursor == cursor &&
        other.list == list;
  }
}
