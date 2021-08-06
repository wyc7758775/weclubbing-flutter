/// 缓存字段集
class WBStorageCacheKeys {
  /// 获取用户名片列表缓存字段
  static String getClerkListCacheKey(String userId) =>
      'WB_STORAGE_GET_CLERK_LIST_CACHE_KEY_user_$userId';

  /// 获取企业成员列表缓存字段
  static String getMerchantClerkListCacheKey(
          String userId, String merchantCode) =>
      'WB_STORAGE_GET_MERCHANT_CLERK_LIST_CACHE_KEY_user_${userId}_merchant_$merchantCode';
}
