import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:com_weclubbing_vicpalm/routes/address/services/address_service.dart';

/// 控制器
class AddressController extends GetxController with AddressService {
  /// 初始化
  AddressController();

  /// 客户默认地址
  final _customerAddress =
      CustomerAddress('', 0, '', '', '', '', '', '', '', '', '', '', 0, '').obs;

  ///取值
  CustomerAddress get customerAddress => _customerAddress.value;

  ///赋值
  set customerAddress(CustomerAddress value) {
    _customerAddress(value);
  }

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
    _customerAddress(await getCustomerDefaultAddress());
    print(_customerAddress.value.phone);
  }

  /// 城市选择的搜索关键字
  final cityChooseKeyword = "".obs;
}
