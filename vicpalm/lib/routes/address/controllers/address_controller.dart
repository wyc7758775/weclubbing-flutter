import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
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

  /// 客户选择地址
  final _customerChooseAddress =
      CustomerAddress('', 0, '', '', '', '', '', '', '', '', '', '', 0, '').obs;

  ///取值
  CustomerAddress get customerChooseAddress => _customerChooseAddress.value;

  ///赋值
  set customerChooseAddress(CustomerAddress value) {
    _customerChooseAddress(value);
  }

  ///客户地址列表
  final _customerAddressList = <CustomerAddress>[].obs;

  ///取值
  // ignore: invalid_use_of_protected_member
  List<CustomerAddress> get customerAddressList => _customerAddressList.value;

  ///赋值
  set customerAddressList(List<CustomerAddress> list) {
    _customerAddressList(list);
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
      // getCityList(),
    ]);
    //初始用户地址列表并遍历获取默认地址
    _customerAddressList(await getCustomerAddressList());
    // ignore: avoid_function_literals_in_foreach_calls
    _customerAddressList.forEach((element) {
      if (element.isDefault == 1) {
        _customerAddress(element);
        _customerChooseAddress(element);
      }
    });
  }

  /// 城市选择的搜索关键字
  final cityChooseKeyword = "".obs;

  ///选择地址
  void chooseAdder(int index) {
    _customerChooseAddress(customerAddressList[index]);
    Get.back<dynamic>();
  }

  ///编辑地址
  void toEditAdder(int index) {
    Get.toNamed<dynamic>(AddressPageKeys.editAddressPage,
        arguments: _customerAddressList[index]);
  }

  ///添加地址
  void toAddAdder() {
    Get.toNamed<dynamic>(
      AddressPageKeys.addAddressPage,
    );
  }

  ///刷新客户地址列表
  Future<void> refreshAddress() async {
    List<CustomerAddress> newList = _customerAddressList;
    newList = (await getCustomerAddressList())!;
    _customerAddressList.assignAll(newList);
    // print(_customerAddressList);
  }
}
