import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_groups_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_member_clerk_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_selected_merchants_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/pages/chat_setting.dart';
import 'package:com_weclubbing_vicpalm/routes/im/services/im_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:weclubbing_design/widgets/list/list.dart';

/// 控制器
class IMChatSettingController extends GetxController with IMService {
  /// 初始化
  IMChatSettingController();

  /// 群昵称
  final groupName = ''.obs;

  /// 禁止群成员聊天
  final _switchBanValue = false.obs;

  /// 屏蔽群信息
  final _switchShieldingValue = false.obs;

  /// 禁止群成员聊天
  bool get switchBanValue => _switchBanValue.value;

  /// 用户信息控制器
  final _userController = Get.find<UserController>();

  set switchBanValue(bool value) {
    _switchBanValue(value);
  }

  /// 屏蔽群信息
  bool get switchShieldingValue => _switchShieldingValue.value;

  set switchShieldingValue(bool value) {
    _switchShieldingValue(value);
  }

  /// 修改群昵称
  String get changeGroupName => groupName.value;

  set changeGroupName(String name) {
    groupName(name);
  }

  final members_20 = <EMUserInfo>[].obs;

  final members = <EMUserInfo>[].obs;

  final groupsClerks = <GetImMemberClerkInfoEntityDataList>[].obs;

  final imSelectedMerchants = <GetImSelectedMerchantsEntity>[].obs;

  /// 初始化
  Future<void> init() async {
    final _props = Get.arguments as IMChatSettingPageProps;
    getGroupMembers_20(_props.id);
    if (_userController.userInfo.merchantCode != null) {
      getImSelectedMerchants(_userController.userInfo.merchantCode.toString());
    }
  }

  /// 初始化
  @override
  void onInit() {
    init();
    super.onInit();
  }

  /// 获取群成员列表
  Future<List<EMUserInfo>> getGroupMembers_20(String groupId) async {
    try {
      final result = await requestGroupMembers(groupId, pageSize: 20);
      members_20(result.list ?? []);
      return result.list ?? [];
    } catch (error, stackTrace) {
      Logger().debug(
        'getGroupMembers_20',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return <EMUserInfo>[];
  }

  /// 获取所有群成员列表
  Future<List<EMUserInfo>> getAllGroupMembers(String groupId) async {
    try {
      final result = await requestGroupMembers(groupId, pageSize: 3000);
      members(result.list ?? []);
      return result.list ?? [];
    } catch (error, stackTrace) {
      Logger().debug(
        'getAllGroupMembers',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return <EMUserInfo>[];
  }

  /// 企业名片关联列表（添加群成员）
  Future<List<GetImMemberClerkInfoEntityDataList>> getMultipleGroupsClerks(
    int index,
    int limit,
    String groupId,
    String merchantCode,
    String userId,
    String condition,
  ) async {
    try {
      /// _userController.userInfo.id.toString临时，后面改
      final _result = await getMultipleGroupsClerkData(
          index,
          limit,
          groupId,
          merchantCode,
          userId = _userController.userInfo.id.toString(),
          condition);
      if (_result != null) {
        groupsClerks(_result.xList ?? []);
        return _result.xList ?? [];
      }
      // return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'getMultipleGroupsClerkData',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return <GetImMemberClerkInfoEntityDataList>[];
  }

  /// 添加群成员时选择一个企业
  Future<List<GetImSelectedMerchantsEntity>> getImSelectedMerchants(
      String merchantCode,
      {int hidden = 1,
      bool checkMerchantType = false}) async {
    try {
      final _result = await getImSelectedMerchantsList(merchantCode,
          hidden: hidden, checkMerchantType: checkMerchantType);
      if (_result.isNotEmpty) {
        imSelectedMerchants(_result);
        return _result;
      }
      // return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'getImSelectedMerchants',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return <GetImSelectedMerchantsEntity>[];
  }
}
