import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_arrival_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_examine_info.dart';

/// 控制器
class ProfitController extends GetxController {
  /// 构造
  ProfitController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 获取未审核金额数据
  Future<UnExamineInfo> getUnExamineData(int pageIndex) async {
    return UnExamineInfo();
  }

  /// 获取未到账金额数据
  Future<UnArrivalInfo> getUnArrivalData(int pageIndex) async {
    return UnArrivalInfo();
  }
}
