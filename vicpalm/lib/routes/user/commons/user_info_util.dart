import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:date_format/date_format.dart';

/// 用户模型扩展
extension UserInfoExtension on UserInfoResponseData {
  /// 性别字符串
  String? get sexString {
    if (sex == null) {
      return null;
    }
    if (sex == 'male') {
      return '男';
    }
    if (sex == 'female') {
      return '女';
    }
    return '保密';
  }

  /// 性别字符串
  DateTime? get birthdayDateTime {
    if (birthday == null) {
      return null;
    }
    return DateTime.fromMillisecondsSinceEpoch(birthday!);
  }

  /// 性别字符串
  String? get birthdayString {
    if (birthdayDateTime == null) {
      return null;
    }
    return formatDate(birthdayDateTime!, [yyyy, '-', mm, '-', dd]);
  }
}

/// 用户模型扩展
extension UserInfoStringExtension on String {
  /// 性别字符串
  String? get sexString {
    if (this == 'male') {
      return '男';
    }
    if (this == 'female') {
      return '女';
    }
  }
}

/// 用户模型扩展
extension UserInfoDateTimeExtension on DateTime {
  /// 性别字符串
  String? get birthdayString {
    return formatDate(this, [yyyy, '-', mm, '-', dd]);
  }
}
