// import 'dart:convert';
//
// import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
// import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
// import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
// import 'package:weclubbing_storage/weclubbing_storage.dart';
//
// /// data 类型
// typedef WbGetMerchantClerkListResponseDataType
//     = List<WbGetMerchantClerkListResponseData>;
//
// /// 获取企业成员列表结果类
// class WbGetMerchantClerkListResponseEntity
//     extends ApiClientResult<WbGetMerchantClerkListResponseDataType> {
//   /// 构造
//   WbGetMerchantClerkListResponseEntity({
//     bool result = false,
//     String? resultCode,
//     String? message,
//     WbGetMerchantClerkListResponseDataType? data,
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
//   factory WbGetMerchantClerkListResponseEntity.fromJson(
//       Map<String, dynamic>? json) {
//     final _result =
//         ApiClientResult<WbGetMerchantClerkListResponseDataType>.fromJson(json);
//     return WbGetMerchantClerkListResponseEntity(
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
//   WbGetMerchantClerkListResponseDataType? dataFromCache({String? cacheKey}) {
//     return fromCache(cacheKey: cacheKey).data;
//   }
//
//   /// 获取缓存, 失败则返回原值
//   @override
//   WbGetMerchantClerkListResponseEntity fromCache({String? cacheKey}) {
//     final _cacheKey = cacheKey ?? toString();
//     try {
//       // 从缓存获取
//       final jsonString = _cacheKey.cacheKeyFromCache;
//       // 序列化
//       if (jsonString != null && jsonString != '') {
//         return WbGetMerchantClerkListResponseEntity.fromJson(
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
// /// 用户商家成员数据项
// class WbGetMerchantClerkListResponseData
//     with JsonConvert<WbGetMerchantClerkListResponseData> {
//   /// 商家代码
//   String? merchantCode;
//
//   /// 权限
//   int? role;
//
//   /// 头像
//   String? headimg;
//
//   /// 名称
//   String? name;
//
//   /// 名片id
//   int? clerkId;
//
//   /// 用户id
//   int? userId;
//
//   /// 用户代码
//   String? userCode;
//
//   /// 用户状态
//   int? status;
//
//   /// 事业合伙人id
//   int? parentUserId;
// }
