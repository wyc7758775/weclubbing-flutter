import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_storage/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_storage/models/wb_get_clerk_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_storage/repositories/repositories.dart';

/// 数据层服务
mixin WBStorageService {
  final _signController = Get.find<SignController>();

  /// 用户名片列表
  final wbGetClerkList = <WbGetClerkListResponseData>[].obs;

  /// 获取用户名片列表
  Future<void> autoGetClerkList() async {
    if (!_signController.isSignIn && _signController.userId != null) {
      return;
    }
    final _cacheKey =
        WBStorageCacheKeys.getClerkListCacheKey(_signController.userId!);
    final _cachedResult =
        WbGetClerkListResponseEntity().fromCache(cacheKey: _cacheKey);
    final _version = _cachedResult.version.toString();
    final _result = await WBStorageRepositories().getClerkList(_version);
    if (_result.isDataValid) {
      if (_result.data!.isEmpty) {
        wbGetClerkList.assignAll(_result.data!);
      } else {
        wbGetClerkList.assignAll(_cachedResult.data!);
      }
    }
  }
}
