/// 人员角色类型
/// 'merchant_owner': '企业管理',
/// 'clerk_normal': '共享合伙人',
/// 'clerk_manager': '事业合伙人',
/// 'clerk_owner': '企业管理',
enum CustomerDataMemberType {
  /// 共享合伙人 - 0
  clerkNormal,

  /// 事业合伙人 - 1
  clerkManager,

  /// 企业管理 - 2
  merchantOwner,
}

/// 扩展
extension CustomerDataMemberTypeExtension on String {
  /// 从 role 字段返回类型
  CustomerDataMemberType get customerDataMemberTypeFromRole {
    switch (this) {
      case "merchant_owner":
      case "clerk_owner":
      case "2":
        return CustomerDataMemberType.merchantOwner;
      case "clerk_manager":
      case "1":
        return CustomerDataMemberType.clerkManager;
      case "clerk_normal":
      case "0":
        return CustomerDataMemberType.clerkNormal;
      default:
        return CustomerDataMemberType.merchantOwner;
    }
  }
}
