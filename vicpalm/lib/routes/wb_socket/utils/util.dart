import 'dart:convert';

/// 转换 [int]
int? tryParseInt(dynamic value) {
  if (value != null) {
    if (value is num) {
      return value.toInt();
    } else {
      return int.tryParse(value.toString());
    }
  }
}

/// 转换 [String]
String? tryParseString(dynamic value) {
  if (value != null) {
    return value.toString();
  }
}

/// 转换 [Map]
Map<String, dynamic>? tryParseJson(String value) {
  if (value.isNotEmpty) {
    try {
      return json.decode(value) as Map<String, dynamic>?;
    } catch (_) {}
  }
}
