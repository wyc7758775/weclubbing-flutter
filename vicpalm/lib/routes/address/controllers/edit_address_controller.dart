import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:com_weclubbing_vicpalm/routes/address/services/address_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

///编辑地址控制器
class EditAddressController extends GetxController with AddressService {
  ///初始化
  EditAddressController();

  ///收货地址控制器
  final _addressController = AddressController();

  ///用户控制器
  final _userController = UserController();

  /// 编辑地址
  final _customerAddress =
      CustomerAddress('', 0, '', '', '', '', '', '', '', '', '', '', 0, '').obs;

  ///取值
  CustomerAddress get customerAddress => _customerAddress.value;

  ///赋值
  set customerAddress(CustomerAddress value) {
    _customerAddress(value);
  }

  ///switch values
  final _switchValues = false.obs;

  ///取值
  bool get switchValues => _switchValues.value;

  ///赋值
  set switchValues(bool val) {
    _switchValues(val);
  }

  ///修改是否默认
  // ignore: avoid_positional_boolean_parameters
  void changeDefault(bool val) {
    if (val) {
      _customerAddress.value.isDefault = 1;
      _switchValues.value = val;
    } else {
      _customerAddress.value.isDefault = 0;
      _switchValues.value = false;
    }
  }

  ///保存地址
  Future<void> saveAdder() async {
    //地址写死广西南宁市宾阳县
    customerAddress.provinceName = '广西';
    customerAddress.provinceCode = '01020';
    customerAddress.cityName = '南宁市';
    customerAddress.cityCode = '01020001';
    customerAddress.areaName = '宾阳县';
    customerAddress.areaCode = '01020001013';

    // print(customerAddress.isDefault!.toString() +
    //     customerAddress.areaCode! +
    //     customerAddress.areaName! +
    //     customerAddress.cityCode! +
    //     customerAddress.cityName! +
    //     customerAddress.provinceCode! +
    //     customerAddress.provinceName! +
    //     customerAddress.phone! +
    //     customerAddress.address! +
    //     customerAddress.linkman! +
    //     _userController.userInfo.id!.toString());

    if (customerAddress.isDefault != null &&
        customerAddress.areaCode != '' &&
        customerAddress.areaName != '' &&
        customerAddress.cityCode != '' &&
        customerAddress.cityName != '' &&
        customerAddress.provinceCode != '' &&
        customerAddress.provinceName != '' &&
        customerAddress.phone != '' &&
        customerAddress.address != '' &&
        customerAddress.linkman != '' &&
        _userController.userInfo.id != '') {
      final b = await addCustomerAddress(
          _userController.userInfo.id!, customerAddress);
      if (b) {
        DSToast.show(text: '添加成功');
        Get.back<dynamic>();
      }
    }
  }

  ///编辑
  Future<void> editAddress() async {
    //地址写死广西南宁市宾阳县
    customerAddress.provinceName = '广西';
    customerAddress.provinceCode = '01020';
    customerAddress.cityName = '南宁市';
    customerAddress.cityCode = '01020001';
    customerAddress.areaName = '宾阳县';
    customerAddress.areaCode = '01020001013';
    if (customerAddress.isDefault != null &&
        customerAddress.areaCode != '' &&
        customerAddress.areaName != '' &&
        customerAddress.cityCode != '' &&
        customerAddress.cityName != '' &&
        customerAddress.provinceCode != '' &&
        customerAddress.provinceName != '' &&
        customerAddress.phone != '' &&
        customerAddress.address != '' &&
        customerAddress.linkman != '' &&
        _userController.userInfo.id != '') {
      final b = await editCustomerAddress(
          _userController.userInfo.id!, customerAddress);
      if (b) {
        DSToast.show(text: '编辑成功');
        Get.back<dynamic>();
      }
    }
  }

  ///删除地址
  Future<void> deleteAddress() async {
    if (_customerAddress.value.id != null &&
        _userController.userInfo.id != null) {
      delCustomerAddress(
          _userController.userInfo.id!, _customerAddress.value.id!);
      //刷新地址列表
      _addressController.refreshAddress();
      DSToast.show(text: '删除成功');
      Get.back<dynamic>();
    } else {
      DSToast.show(text: '地址ID为空请登录后重试');
      Get.back<dynamic>();
    }
  }
}
