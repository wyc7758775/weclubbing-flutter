// import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
// import 'package:com_weclubbing_vicpalm/routes/wb_storage/models/wb_get_clerk_list_response_entity.dart';
// import 'package:com_weclubbing_vicpalm/routes/wb_storage/models/wb_get_merchant_clerk_list_response_entity.dart';
// import 'package:dio/dio.dart';
// import 'package:retrofit/retrofit.dart';
//
// part 'repositories.g.dart';
//
// /// 请求
// class WBStorageRepositories extends _WBStorageApis {
//   /// 构造
//   WBStorageRepositories() : super(ApiClient());
// }
//
// /// 请求
// @RestApi()
// abstract class WBStorageApis {
//   /// 构造
//   factory WBStorageApis(Dio dio) = _WBStorageApis;
//
//   /// 获取用户名片列表
//   @GET("/cloud/async/user/clerk/list/simple")
//   Future<WbGetClerkListResponseEntity> getClerkList(
//     /// 数据版本
//     @Query("async_cache_version") String asyncCacheVersion,
//   );
//
//   /// 获取企业成员列表
//   @GET("/cloud/async/merchant/clerk/list/simple")
//   Future<WbGetMerchantClerkListResponseEntity> getMerchantClerkList(
//     /// 商家代码
//     @Query("merchantCode") String merchantCode,
//
//     /// 数据版本
//     @Query("async_cache_version") String asyncCacheVersion,
//   );
// }
