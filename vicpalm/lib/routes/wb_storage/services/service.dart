// import 'package:collection/collection.dart';
//
// import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
// import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
// import 'package:com_weclubbing_vicpalm/routes/wb_storage/constants/cache_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/wb_storage/models/wb_get_clerk_list_response_entity.dart';
// import 'package:com_weclubbing_vicpalm/routes/wb_storage/models/wb_get_merchant_clerk_list_response_entity.dart';
// import 'package:com_weclubbing_vicpalm/routes/wb_storage/repositories/repositories.dart';
//
// /// 数据层服务
// mixin WBStorageService {
//   /// 从缓存中获取商家名片列表，不包含成员列表
//   List<WbGetClerkListResponseData> getMerchantClerksFromLocal() {
//     return _cachedResultWbGetClerkListResponse?.data ?? [];
//   }
//
//   /// 根据商家代码从缓存中获取商家名片详情，包含成员类别
//   WbGetClerkListResponseData? getMerchantClerkByCodeFromLocal(
//       String merchantCode) {
//     return _wbGetClerkMap[merchantCode];
//   }
//
//   /// 根据群聊id从缓存中获取商家名片详情，包含成员类别
//   WbGetClerkListResponseData? getMerchantClerkByGroupIdFromLocal(
//       String groupId) {
//     return _wbGetClerkGroupMap[groupId];
//   }
//
//   /// 根据商家代码从缓存中获取商家成员列表
//   List<WbGetMerchantClerkListResponseData> getMerchantMembersByCodeFromLocal(
//       String merchantCode) {
//     return _wbGetClerkMap[merchantCode]?.members ?? [];
//   }
//
//   /// 根据群聊id从缓存中获取商家成员列表
//   List<WbGetMerchantClerkListResponseData> getMerchantMembersByGroupIdFromLocal(
//       String groupId) {
//     return _wbGetClerkGroupMap[groupId]?.members ?? [];
//   }
//
//   /// 根据群聊id，用户id从缓存中获取商家成员
//   WbGetMerchantClerkListResponseData? getMerchantGroupMemberByIdFromLocal(
//       String groupId, String userId) {
//     final _members = getMerchantMembersByGroupIdFromLocal(groupId);
//     return _members
//         .firstWhereOrNull((item) => item.userId.toString() == userId);
//   }
//
//   /// 登录控制器
//   final _signController = Get.find<SignController>();
//
//   ///  缓存的用户企业名片列表结果
//   WbGetClerkListResponseEntity? _cachedResultWbGetClerkListResponse;
//
//   /// 用户企业名片列表map, <merchantCode, merchantData>
//   final _wbGetClerkMap = <String, WbGetClerkListResponseData>{}.obs;
//
//   /// 用户企业名片列表下群聊map, <groupId, merchantData>
//   final _wbGetClerkGroupMap = <String, WbGetClerkListResponseData>{}.obs;
//
//   /// 是否已初次获取用户企业名片列表
//   bool _isFirstAutoGetClerkList = false;
//
//   /// 从服务器获取用户商家名片列表
//   Future<void> autoGetMerchantClerkListFromServer() async {
//     if (!_signController.isSignIn || _signController.userId == null) {
//       return;
//     }
//     // 缓存字段
//     final _cacheKey =
//         WBStorageCacheKeys.getClerkListCacheKey(_signController.userId!);
//     // 当前缓存结果
//     _cachedResultWbGetClerkListResponse ??=
//         WbGetClerkListResponseEntity().fromCache(cacheKey: _cacheKey);
//     final _cachedResult = _cachedResultWbGetClerkListResponse;
//     // 数据版本，默认0
//     final _version = (_cachedResult?.version ?? 0).toString();
//     // 拿到缓存的数据版本号，请求服务器
//     final _result = await WBStorageRepositories().getClerkList(_version);
//     // 返回的数据列表
//     List<WbGetClerkListResponseData> _resultData = [];
//     // 非空，则处理新数据数据，否则复用旧数据
//     if (_result.isDataValid && _result.data!.isNotEmpty) {
//       _cachedResultWbGetClerkListResponse = _result;
//       _result.toCache(cacheKey: _cacheKey);
//       _resultData = _result.data!;
//     } else if (!_isFirstAutoGetClerkList && _cachedResult?.data != null) {
//       _isFirstAutoGetClerkList = true;
//       _resultData = _cachedResult!.data!;
//     }
//     // 数据列表非空
//     if (_resultData.isNotEmpty) {
//       // 新的数据源
//       final _newWBGetClerkMap = <String, WbGetClerkListResponseData>{};
//       // 新的数据源
//       final _newWBGetClerkGroupMap = <String, WbGetClerkListResponseData>{};
//       // [List] to [Map]
//       for (final item in _resultData) {
//         // 数据有效性判断
//         if (item.merchantCode != null && item.clerkId != null) {
//           _newWBGetClerkMap[item.merchantCode!] = item;
//           final _groupIds = (item.groupIds ?? '').split(',');
//           if (_groupIds.isNotEmpty) {
//             for (final id in _groupIds) {
//               // 数据有效性判断
//               if (id.isNotEmpty) {
//                 _newWBGetClerkGroupMap[id] = item;
//               }
//             }
//           }
//         }
//       }
//       // 更新
//       _wbGetClerkMap.assignAll(_newWBGetClerkMap);
//       _wbGetClerkGroupMap.assignAll(_newWBGetClerkGroupMap);
//     }
//     // 获取用户企业名片列表下所有企业成员列表
//     await autoGetMerchantMembersFromServer();
//   }
//
//   /// 从服务器获取用户商家名片列表下所有成员列表
//   Future<void> autoGetMerchantMembersFromServer() async {
//     if (!_signController.isSignIn ||
//         _signController.userId == null ||
//         _wbGetClerkMap.isEmpty) {
//       return;
//     }
//     final _merchantCodes = _wbGetClerkMap.values;
//     await Future.wait(
//         _merchantCodes.map((e) => getMerchantClerkList(e.merchantCode!, e)));
//     // 刷新数据源
//     _wbGetClerkMap.refresh();
//     _wbGetClerkGroupMap.refresh();
//   }
//
//   /// 获取企业成员列表
//   Future<void> getMerchantClerkList(
//       String merchantCode, WbGetClerkListResponseData merchant) async {
//     if (!_signController.isSignIn && _signController.userId == null) {
//       return;
//     }
//     // 缓存字段
//     final _cacheKey = WBStorageCacheKeys.getMerchantClerkListCacheKey(
//         _signController.userId!, merchantCode);
//     // 当前缓存结果
//     final _cachedResult =
//         WbGetMerchantClerkListResponseEntity().fromCache(cacheKey: _cacheKey);
//     // 数据版本，默认0
//     final _version =
//         (merchant.getMerchantClerkListVersion ?? _cachedResult.version)
//             .toString();
//     // 拿到缓存的数据版本号，请求服务器
//     final _result =
//         await WBStorageRepositories().getMerchantClerkList(merchantCode, '0');
//     // 返回的数据列表
//     List<WbGetMerchantClerkListResponseData> _members = [];
//     int _getMerchantClerkListVersion = 0;
//     // 非空，则处理新数据数据，否则复用旧数据
//     if (_result.isDataValid && _result.data!.isNotEmpty) {
//       _result.toCache(cacheKey: _cacheKey);
//       _getMerchantClerkListVersion = _result.version;
//       _members = _result.data!;
//     } else if (_cachedResult.isDataValid && _cachedResult.data!.isNotEmpty) {
//       _getMerchantClerkListVersion = _cachedResult.version;
//       _members = _cachedResult.data!;
//     }
//     // 更新数据版本号
//     merchant.getMerchantClerkListVersion = _getMerchantClerkListVersion;
//     // 更新成员列表
//     merchant.members = _members;
//     // 更新企业名片
//     _wbGetClerkMap[merchantCode] = merchant;
//     final _groupIds = (merchant.groupIds ?? '').split(',');
//     if (_groupIds.isNotEmpty) {
//       for (final id in _groupIds) {
//         // 数据有效性判断
//         if (id.isNotEmpty) {
//           _wbGetClerkGroupMap[id] = merchant;
//         }
//       }
//     }
//   }
// }
