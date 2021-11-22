import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/my_card_api.dart';

/// 数据层服务
mixin BusinessCardService {
  /// 查看当前名片的收藏情况
  /// @clerkId: 当前名片ID
  Future<bool> checkFollow({
    required String clerkId,
  }) async {
    try {
      final result = await ApiClient().getResult<bool>(
        path: MyCardApi.getStatusInCheckFollow,
        query: <String, String>{
          'clerkId': clerkId,
        },
      );
      if (result != null) {
        return result as bool;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return false;
  }

  /// 收藏
  /// @clerkId: 当前名片id
  /// @merchantCode: 当前名片merchantCode
  /// @userId: 当前登录用户userId
  Future<bool> addFollowStatus(
      {required String clerkId,
      required String merchantCode,
      required String userId}) async {
    try {
      final result = await ApiClient().postResult<bool>(
        path: MyCardApi.addFollowStatus,
        query: <String, String>{
          'userId': userId,
          'merchantCode': merchantCode,
          'clerkId': clerkId
        },
      );

      if (result != null) {
        return result as bool;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return false;
  }

  /// 取消收藏
  /// @clerkId: 当前名片id
  Future<bool> deleteFollowStatus({
    required String clerkId,
  }) async {
    try {
      final clerkIds = json.encode([clerkId]);
      final result = await ApiClient().postResult<bool>(
        path: MyCardApi.deleteFollowStatus,
        query: <String, String>{
          'clerkIds': clerkIds,
        },
      );

      if (result != null) {
        return result as bool;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return false;
  }
}
