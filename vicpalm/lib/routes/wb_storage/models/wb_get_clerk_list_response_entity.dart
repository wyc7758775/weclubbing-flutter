// import 'dart:convert';
//
// import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
// import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
// import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
// import 'package:com_weclubbing_vicpalm/routes/wb_storage/models/wb_get_merchant_clerk_list_response_entity.dart';
// import 'package:weclubbing_storage/weclubbing_storage.dart';
//
// /// data 类型
// typedef WbGetClerkListResponseDataType = List<WbGetClerkListResponseData>;
//
// /// 获取用户名片列表结果类
// class WbGetClerkListResponseEntity
//     extends ApiClientResult<WbGetClerkListResponseDataType> {
//   /// 构造
//   WbGetClerkListResponseEntity({
//     bool result = false,
//     String? resultCode,
//     String? message,
//     WbGetClerkListResponseDataType? data,
//     this.version = 0,
//   }) : super(
//           result: result,
//           resultCode: resultCode,
//           message: message,
//           data: data,
//         );
//
//   /// 数据版本
//   int version;
//
//   /// 序列化
//   factory WbGetClerkListResponseEntity.fromJson(Map<String, dynamic>? json) {
//     final _result =
//         ApiClientResult<WbGetClerkListResponseDataType>.fromJson(json);
//     return WbGetClerkListResponseEntity(
//       result: _result.result,
//       resultCode: _result.resultCode,
//       message: _result.message,
//       data: _result.data,
//       version: (json?['version'] ?? 0) as int,
//     );
//   }
//
//   /// 序列化
//   @override
//   Map<String, dynamic> toJson() {
//     final _result = super.toJson();
//     _result['version'] = version;
//     return _result;
//   }
//
//   /// 获取缓存 data
//   @override
//   WbGetClerkListResponseDataType? dataFromCache({String? cacheKey}) {
//     return fromCache(cacheKey: cacheKey).data;
//   }
//
//   /// 获取缓存, 失败则返回原值
//   @override
//   WbGetClerkListResponseEntity fromCache({String? cacheKey}) {
//     final _cacheKey = cacheKey ?? toString();
//     try {
//       // 从缓存获取
//       final jsonString = _cacheKey.cacheKeyFromCache;
//       // 序列化
//       if (jsonString != null && jsonString != '') {
//         return WbGetClerkListResponseEntity.fromJson(
//           json.decode(jsonString) as Map<String, dynamic>,
//         );
//       }
//     } catch (error, stackTrace) {
//       Logger().debug(
//         '$_cacheKey fromCache error',
//         error: error,
//         stackTrace: stackTrace,
//       );
//     }
//     return this;
//   }
//
//   /// 缓存本地, 返回是否成功
//   @override
//   bool toCache({String? cacheKey}) {
//     final _cacheKey = cacheKey ?? toString();
//     try {
//       // 序列化
//       final jsonString = json.encode(toJson());
//       return _cacheKey.cacheKeyToCache(jsonString);
//     } catch (error, stackTrace) {
//       Logger().debug(
//         '$_cacheKey toCache error',
//         error: error,
//         stackTrace: stackTrace,
//       );
//     }
//     return false;
//   }
//
//   /// 删除本地缓存, 返回是否成功
//   @override
//   bool removeCache({String? cacheKey}) {
//     final _cacheKey = cacheKey ?? toString();
//     return _cacheKey.cacheKeyRemoveCache;
//   }
// }
//
// /// 用户商家名片数据项
// class WbGetClerkListResponseData with JsonConvert<WbGetClerkListResponseData> {
//   /// 商家代码
//   String? merchantCode;
//
//   /// 商家状态
//   int? merchantStatus;
//
//   /// 权限
//   int? role;
//
//   /// 成员数量
//   int? memberCount;
//
//   /// 名称
//   String? name;
//
//   /// 名片id
//   int? clerkId;
//
//   /// 是否隐藏
//   int? merchantHidden;
//
//   ///
//   String? position;
//
//   /// 商家类型
//   String? merchantType;
//
//   /// 商家头像
//   String? merchantHeadimg;
//
//   /// 状态
//   int? status;
//
//   /// 商家名称
//   String? merchantName;
//
//   /// 群聊id数组字符串，以逗号(,)分割
//   String? groupIds;
//
//   /// 自定义-成员列表数据版本
//   int? getMerchantClerkListVersion;
//
//   /// 自定义-成员列表
//   List<WbGetMerchantClerkListResponseData>? members;
// }
