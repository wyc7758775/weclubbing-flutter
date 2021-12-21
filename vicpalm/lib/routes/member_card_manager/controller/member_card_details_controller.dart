import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_details_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/member_card_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class MemberCardDetailsController extends GetxController
    with MemberCardDetailsService {
  /// 构造
  MemberCardDetailsController();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 详情
  MemberCardDetailsEntity get memberCardDetails => _memberCardDetails.value;
  final _memberCardDetails = MemberCardDetailsEntity().obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is MemberCardListItem) {
      _memberCardDetails(
        MemberCardDetailsEntity()
            .fromJson((Get.arguments as MemberCardListItem).toJson()),
      );
    }
  }

  /// 获取会员卡详情
  Future<DSLoaderEvent> getMemberCardDetails({
    bool forceRefresh = false,
  }) async {
    final _userCode = _userController.userInfo.code;
    if (_userCode == null || _userCode.isEmpty) {
      return const DSLoaderEvent.error(message: '无权限访问');
    }
    final _vipStoreCode = memberCardDetails.vipStoreCode;
    if (_vipStoreCode == null || _vipStoreCode.isEmpty) {
      return const DSLoaderEvent.error(message: '会员卡不存在');
    }

    final _result = await getMemberCardDetailsService(
      userCode: _userCode,
      vipStoreCode: _vipStoreCode,
      forceRefresh: forceRefresh,
    );

    if (_result == null || !_result.isDataValid) {
      return DSLoaderEvent.error(message: _result?.message ?? '获取会员卡失败');
    }

    _memberCardDetails(_result.data);

    return const DSLoaderEvent.done();
  }

  /// 刷新会员卡详情
  Future<void> refreshMemberCardDetails({
    bool forceRefresh = false,
  }) {
    return getMemberCardDetails(forceRefresh: forceRefresh);
  }
}
