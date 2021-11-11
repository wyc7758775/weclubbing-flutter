import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_item.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/services/settle_in_service.dart';

/// 控制器
class SettleInController extends GetxController with SettleInService {
  /// 初始化
  SettleInController();

  /// 数据列表
  final _data = <FeeItem>[].obs;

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
  }
}
