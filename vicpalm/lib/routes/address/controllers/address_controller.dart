import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/services/address_service.dart';

/// 控制器
class AddressController extends GetxController with AddressService{
  /// 初始化
  AddressController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {

    getCachedCityList();
    await Future.wait([
      getCityList(),
    ]);

  }

  /// 城市选择的搜索关键字
  final cityChooseKeyword = "".obs;



}
