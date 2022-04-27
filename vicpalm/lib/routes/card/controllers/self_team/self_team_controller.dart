import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_order_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_partner_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_product_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/self_team/self_team_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/self_team/sell_by_self_team_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/business_service.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/action_sheet/action_sheet.dart';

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

  final _partnersCount = '0'.obs;

  ///
  String get partnersCount => _partnersCount.value;

  ///
  set partnersCount(String value) {
    _partnersCount(value);
  }

  final _totalNumber = <String, String>{}.obs;

  ///
  Map<String, String> get totalNumber => _totalNumber;

  ///
  set totalNumber(Map<String, String> value) {
    _totalNumber(value);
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
      _partnersCount(_result?.subNum.toString());
      _role(_result?.role);
      _roleText(Util.getRoleText(_result?.role ?? -1));
      _selfData(_result?.selfData);
      _subData(_result?.subData);
      initTotalNumber(_result);
    } catch (error) {
      Logger().debug(
        'getPartnerInfo',
        error: error,
      );
    }
  }

  /// 计算累加的数据
  void initTotalNumber(BusinessTeamPartnerInfoEntity? result) {
    String orderAmount = Util.getPriceInFen2yuan(
        (result?.selfData?.orderAmount ??
                0 + (result?.subData?.orderAmount ?? 0))
            .toString());
    String brokerage = Util.getPriceInFen2yuan(
        (result?.selfData?.brokerage ?? 0 + (result?.subData?.brokerage ?? 0))
            .toString());
    String orderCount = ((result?.selfData?.orderCount ?? 0) +
            (result?.subData?.orderCount ?? 0))
        .toString();

    _totalNumber(<String, String>{
      'orderAmount': orderAmount,
      'brokerage ': brokerage,
      'orderCount ': orderCount,
    });
  }

  final _products = <BusinessTeamProductListList>[].obs;

  ///
  List<BusinessTeamProductListList> get products => _products;

  ///
  set products(List<BusinessTeamProductListList> value) {
    _products(value);
  }

  /// 获取商品列表
  Future<void> getProduct() async {
    final props = Get.arguments as SelfTeamPageProps;
    List<BusinessTeamProductListList>? _result;
    try {
      _result = await getProductListBySelfTeam(
        storeCode: props.storeCode,
        userCode: props.userCode,
        pageIndex: 1,
        pageLimit: 6,
      );
      _products(_result);
    } catch (error) {
      Logger().debug(
        'getProduct',
        error: error,
      );
    }
  }

  final _sells = <BusinessTeamOrderListList>[].obs;

  ///
  List<BusinessTeamOrderListList> get sells => _sells;

  ///
  set sells(List<BusinessTeamOrderListList> value) {
    _sells(value);
  }

  ///
  Future<void> getSell() async {
    final props = Get.arguments as SelfTeamPageProps;
    List<BusinessTeamOrderListList>? _result;
    try {
      _result = await getSellListBySelfTeam(
        storeCode: props.storeCode,
        userCode: props.userCode,
        pageIndex: 1,
        pageLimit: 4,
      );
      _sells(_result);
    } catch (error) {
      Logger().debug(
        'getProductList',
        error: error,
      );
    }
  }

  /// 跳转更多
  void navMoreList(int index) {
    final props = Get.arguments as SelfTeamPageProps;
    Get.toNamed<dynamic>(
      CardPageKeys.sellListByTeam,
      arguments: SellBySelfTeamProps(
        storeCode: props.storeCode,
        userCode: props.userCode,
        index: index,
      ),
    );
  }

  /// 我的团队更多的操作
  void handleAction() {
    DSActionSheet.show(
      actions: <DSActionSheetItem>[
        const DSActionSheetItem(
          name: '删除合伙人',
        ),
        const DSActionSheetItem(
          name: '降级为共享合伙人',
        ),
      ],
      onSelect: (item, index) async {
        if (index == 0) {
        } else if (index == 1) {}
      },
      cancelText: 'cancel'.tr,
      fullWidth: true,
    );
  }
}
