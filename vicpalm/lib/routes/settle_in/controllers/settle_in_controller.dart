import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/settle_key.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_item.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_services_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/services/settle_in_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// 入驻控制器
class SettleInController extends GetxController with SettleInService {
  /// 初始化
  SettleInController();

  /// 数据列表
  final _data = <FeeItem>[].obs;

  ///资费详情
  final _feedPayInfo = FeePayInfoEntity().obs;

  /// get
  FeePayInfoEntity get feedPayInfo => _feedPayInfo.value;

  final _settleTitle = "企业入驻".obs;

  /// 入驻标题
  String get settleTitle => _settleTitle.value;

  /// get
  List<FeeItem> get data => _data;

  /// set
  set data(List<FeeItem> val) {
    _data.clear();
    _data(val);
  }

  ///
  final _chooseItem = FeeItem().obs;

  /// get
  FeeItem get chooseItem => _chooseItem.value;

  /// set
  set chooseItem(FeeItem val) {
    _chooseItem(val);
    _chooseItem.refresh();
  }

  //////////////////////////////
  ///姓名控制器
  final nickNameController = TextEditingController();

  ///姓名控制器
  final phoneController = TextEditingController();

  ///微信控制器
  final wechatController = TextEditingController();

  ///公司名控制器
  final companyController = TextEditingController();

  ///职位名控制器
  final positionController = TextEditingController();

  ///推广员工号
  final promoterController = TextEditingController();

  ///推广员工号
  final ticketCodeController = TextEditingController();

  ///负责人姓名
  final inChargeController = TextEditingController();

  ///负责人电话
  final inChargePhoneController = TextEditingController();

  ///地图控制器
  AMapController? mapController;

  ///企业名称
  final merchantName = "".obs;

  ///企业短名称
  final merchantShortName = "".obs;

  ///企业分类
  final tagList = <String>[].obs;

  ///
  final tagName = "".obs;

  ///入驻烈性
  final checkInType = "".obs;

  ///推广人code
  final promoterCode = "".obs;

  ///优惠券
  final ticketCode = "".obs;

  ///
  final inCharge = "".obs;

  ///
  final inChargePhone = "".obs;

  ///增值服务
  final services = <FeePayInfoServices>[].obs;

  ///增值服务
  final servicesSelected = <FeeItemDefaultSelect>[].obs;

  ///头像
  final headImg = "".obs;

  ///  初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    init();
  }

  ///  初始化
  void init() async {
    data = await getFeeList();

    ///赋值第一个
    if (data.isNotEmpty) {
      chooseSettleIn(data[0]);
    }
  }

  ///选择哪一个
  void chooseSettleIn(FeeItem? item) {
    if (item != null) {
      _chooseItem(item);
      final defaultSelect = item.defaultSelect;
      if (defaultSelect != null) {
        servicesSelected.clear();
        servicesSelected.add(defaultSelect);

        ///初始化请求一次资费
        final array = <FeePayServicesEntity>[];
        final entity = FeePayServicesEntity();
        entity.ticketCode = defaultSelect.ticketCode;
        entity.code = defaultSelect.code;
        array.add(entity);

        ///请求资费
        getFeeInfo(promoterCode.value, ticketCode.value, array);
      }
    }
  }

  ///获取资费,把页面传值传进来
  void getFeeInfo(String? promoterCode, String? ticketCode,
      List<FeePayServicesEntity>? services) async {
    final merchantType = chooseItem.merchantType ?? "";
    final pCode = promoterCode ?? "";
    final tCode = ticketCode ?? "";
    final service = services ?? <FeePayServicesEntity>[];
    final result = getFeePayInfo(merchantType, pCode, tCode, service);
    _feedPayInfo(await result);
  }

  ///标题
  void setSettleTitle() {
    String title = "企业入驻";
    final type = chooseItem.merchantType ?? "";
    if (type == SettleTypeKeys.channel || type == SettleTypeKeys.channelPro) {
      title = "品牌入驻";
    } else if (type == SettleTypeKeys.official) {
      title = '公共事务入驻';
    } else if (type == SettleTypeKeys.ultimate) {
      title = '旗舰入驻';
    }
    _settleTitle(title);
  }
}
