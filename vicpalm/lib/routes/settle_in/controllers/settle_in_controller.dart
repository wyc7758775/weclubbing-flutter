import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/settle_key.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_item.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/services/settle_in_service.dart';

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
      _chooseItem(data[0]);
    }
  }

  ///获取资费,把页面传值传进来
  void getFeeInfo(String promoterCode, String ticketCode,
      List<FeePayInfoServices> services) async {
    final merchantType = chooseItem.merchantType ?? "";
    final pCode = promoterCode; // ?? "";
    final tCode = ticketCode; // ?? "";

    final result = getFeePayInfo(merchantType, pCode, tCode, services);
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
