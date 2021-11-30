import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:com_weclubbing_vicpalm/routes/address/services/address_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class AddressController extends GetxController with AddressService {
  /// 初始化
  AddressController();

  ///用户控制器
  final _userController = UserController();

  /// 城市选择的搜索关键字
  final cityChooseKeyword = "".obs;

  /// 客户默认地址
  final _customerAddress = CustomerAddress().obs;

  ///取值
  CustomerAddress get customerAddress => _customerAddress.value;

  ///赋值
  set customerAddress(CustomerAddress value) {
    _customerAddress(value);
  }

  /// 客户选择地址
  final _customerChooseAddress = CustomerAddress().obs;

  ///取值
  CustomerAddress get customerChooseAddress => _customerChooseAddress.value;

  ///赋值
  set customerChooseAddress(CustomerAddress value) {
    _customerChooseAddress(value);
  }

  ///客户地址列表
  final _customerAddressList = <CustomerAddress>[].obs;

  ///取值
  List<CustomerAddress> get customerAddressList => _customerAddressList;

  ///赋值
  set customerAddressList(List<CustomerAddress> list) {
    _customerAddressList(list);
  }

  /// 客户默认地址
  late Rx<CustomerAddress> customerAddressObs;

  ///  列表控制器
  final _listController = DSListController<CustomerAddress>().obs;

  ///  列表控制器
  DSListController<CustomerAddress> get listController => _listController.value;

  ///  列表控制器
  set listController(DSListController<CustomerAddress> value) {
    _listController(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    customerAddressObs = _customerChooseAddress;
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    getCachedCityList();
    await Future.wait([
      getCityList(),
    ]);
    //初始用户地址列表并遍历获取默认地址
    if (_userController.userInfo.id != null) {
      _customerAddressList(await getCustomerAddressList());
      if (_customerAddressList.isNotEmpty) {
        // ignore: avoid_function_literals_in_foreach_calls
        _customerAddressList.forEach((element) {
          if (element.isDefault == 1) {
            _customerAddress(element);
            _customerChooseAddress(element);
          }
        });
      }
    }
  }

  ///选择地址
  void chooseAdder(int index) {
    _customerChooseAddress(customerAddressList[index]);
    Get.back<dynamic>();
  }

  ///编辑地址
  void toEditAdder(CustomerAddress item) async {
    final result =
        Get.toNamed<dynamic>(AddressPageKeys.editAddressPage, arguments: item);
    if (await result == 'refresh') {
      listController.refresh();
    }
  }

  ///刷新客户地址列表
  Future<void> refreshAddress() async {
    List<CustomerAddress> newList = _customerAddressList;
    newList = (await getCustomerAddressList());
    _customerAddressList.assignAll(newList);
    if (_customerAddressList.isNotEmpty) {
      for (var element in _customerAddressList) {
        if (element.isDefault == 1) {
          _customerAddress(element);
          _customerChooseAddress(element);
        }
      }
    }
  }
}
