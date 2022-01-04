import 'dart:async';
import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/growth_and_integral.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_details_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/pre_charge.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/pre_charge_type.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/member_card_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/merchant_card_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// 控制器
class MemberCardDetailsController extends GetxController
    with MemberCardDetailsService, MerchantCardService {
  /// 构造
  MemberCardDetailsController();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 详情
  MemberCardDetailsEntity get memberCardDetails => _memberCardDetails.value;
  final _memberCardDetails = MemberCardDetailsEntity().obs;

  ///  预充值分类
  final _preChargeType = <PreChargeType>[].obs;

  ///  预充值分类
  List<PreChargeType> get preChargeType => _preChargeType;

  ///  预充值分类
  set preChargeType(List<PreChargeType> value) {
    _preChargeType.addAll(value);
  }

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is MemberCardListItem) {
      _memberCardDetails(
        MemberCardDetailsEntity()
            .fromJson((Get.arguments as MemberCardListItem).toJson()),
      );
    }
    initData();
  }

  ///  初始化数据
  void initData() async {
    preChargeType = await getBalanceType();
    var temp = PreChargeType();
    temp.value = "全部";
    preChargeType.insert(0, temp);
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

  ///  积分、成长值列表
  Future<GrowthAndIntegral> getIntegral({
    required int index,
    required int typeIndex,
    required DateTime dateTime,
    required String type,
  }) async {
    String? historySource;
    switch (typeIndex) {
      case 1:
        historySource = "pre_charge";
        break;
      case 2:
        historySource = "goods_pay";
        break;
      case 3:
        historySource = "every_day_login";
        break;
      case 4:
        historySource = "manual_operation";
        break;
    }
    var list = <String>[];
    list.add(historySource ?? "");
    return await getIntegralList(
      storeCode: memberCardDetails.storeCode ?? "",
      userCode: _userController.userInfo.code ?? "",
      type: type,
      historySource: historySource == null ? "" : json.encode(list),
      index: index,
      startTime: firstMonthDayOf(dateTime),
      endTime: lastMonthDayOf(dateTime),
    );
  }

  ///  预充值列表
  Future<PreCharge> getPreChargeData({
    required int index,
    required DateTime dateTime,
    String? type,
  }) async {
    return getPreCharge(
        userCode: _userController.userInfo.code ?? "",
        storeCode: memberCardDetails.storeCode ?? "",
        startTime: firstMonthDayOf(dateTime),
        endTime: lastMonthDayOf(dateTime),
        types: type,
        index: index);
  }

  ///  我的券-可用券、已使用、失效券
  Future<CouponEntity> getCanUse(int page, int tabIndex) async {
    //0：未生效，1：未使用，2：已使用，3：已过期，4：已失效;被禁用,示例(默认)：["0","1"]
    var list = <String>[];
    switch (tabIndex) {
      case 0:
        list = ["1"];
        break;
      case 1:
        list = ["2"];
        break;
      case 2:
        list = ["3", "4"];
        break;
    }
    return getMyCoupon(
      index: page,
      storeCode: memberCardDetails.storeCode ?? "",
      userCode: _userController.userInfo.code ?? "",
      status: json.encode(list),
    );
  }

  ///  删除券
  /// * [index] 类型: [int], 必填 tabIndex
  Future<bool> delete(int index) async {
    var type = "";
    index == 1 ? type = "used" : type = "invalid";
    final result = await deleteTicket(
      type: type,
      userCode: _userController.userInfo.code ?? "",
      storeCode: memberCardDetails.storeCode ?? "",
    );
    DSToast.show(text: result.message);
    return result.result;
  }

  ///  月的第一天
  String firstMonthDayOf(DateTime time) =>
      DateTime(time.year, time.month, 1).format(format: "yyyy-MM-dd");

  ///  月的最后一天
  String lastMonthDayOf(DateTime time) =>
      DateTime(time.year, time.month + 1, 0).format(format: "yyyy-MM-dd");
}
