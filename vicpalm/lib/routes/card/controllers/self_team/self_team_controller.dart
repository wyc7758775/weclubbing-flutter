import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_partner_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_product_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/self_team/self_team_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/self_team/sell_by_self_team.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/business_service.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/list/list.dart';

/// 我的团队控制器
class SelfTeamController extends GetxController with BusinessCardService {
  /// 初始化
  SelfTeamController();

  /// 滑动构造函数实例化
  final scrollController = ScrollController();

  ///
  GlobalKey keyByMenusInSelfTeam = GlobalKey();

  ///
  final _headImage = ''.obs;

  ///
  String get headImage => _headImage.value;

  ///
  set headImage(String value) {
    _headImage(value);
  }

  ///
  final _merchantName = ''.obs;

  ///
  String get merchantName => _merchantName.value;

  ///
  set merchantName(String value) {
    _merchantName(value);
  }

  ///
  final _userName = ''.obs;

  ///
  String get userName => _userName.value;

  ///
  set userName(String value) {
    _userName(value);
  }

  final _role = 0.obs;

  ///
  int get role => _role.value;

  ///
  set role(int value) {
    _role(value);
  }

  final _roleText = ''.obs;

  ///
  String get roleText => _roleText.value;

  ///
  set roleText(String value) {
    _roleText(value);
  }

  final _selfData = BusinessTeamPartnerInfoSelfData().obs;

  ///
  BusinessTeamPartnerInfoSelfData get selfData => _selfData.value;

  ///
  set selfData(BusinessTeamPartnerInfoSelfData value) {
    _selfData(value);
  }

  final _subData = BusinessTeamPartnerInfoSubData().obs;

  ///
  BusinessTeamPartnerInfoSubData get subData => _subData.value;

  ///
  set subData(BusinessTeamPartnerInfoSubData value) {
    _subData(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    initData();
  }

  /// 获取用户数据
  Future<void> initData() async {
    final props = Get.arguments as SelfTeamPageProps;
    try {
      final _result = await getPartnerInfo(
        storeCode: props.storeCode,
        userCode: props.userCode,
      );
      _headImage(_result?.headImg);
      _userName(_result?.name);
      _merchantName(props.merchantName);
      _role(_result?.role);
      _roleText(Util.getRoleText(_result?.role ?? -1));
      _selfData(_result?.selfData);
      _subData(_result?.subData);
    } catch (error) {
      Logger().debug(
        'getPartnerInfo',
        error: error,
      );
    }
  }

  /// 跳转更多
  void navMoreList() {
    final props = Get.arguments as SelfTeamPageProps;
    Get.toNamed<dynamic>(
      CardPageKeys.sellListByTeam,
      arguments: SellBySelfTeamProps(
        storeCode: props.storeCode,
        userCode: props.userCode,
      ),
    );
  }
}
