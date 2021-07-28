import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/logistics_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/service.dart';

///物流控制器
class LogisticsController extends GetxController with OrderService {
  ///初始化
  LogisticsController();

  /// 初始化
  @override
  Future<void> onInit() async {
    super.onInit();
    await getDate();
    print("_dataList");
    print(_dataList);
  }

  ///物流信息
  final _dataList = LogisticsEntity().obs;

  ///获取物流信息
  LogisticsEntity get dataList => _dataList.value;

  ///设置物流信息
  set dataList(LogisticsEntity val) {
    _dataList(val);
  }

  ///获取物流信息
  Future<void> getDate() async {
    _dataList(await getLogisticsInformation("777038375497369"));
  }
}
