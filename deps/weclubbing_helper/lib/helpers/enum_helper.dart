part of '../weclubbing_helper.dart';

/// 枚举类型转换为字符值
String? enumStringValue(dynamic o) => o?.toString().split('.').last;

/// 检测枚举类型是否包含字符值
T? enumHasStringValue<T>(Iterable<T> values, String value) {
  return values.firstWhere(
    (type) => enumStringValue(type) == value,
    orElse: () => null as T,
  );
}
