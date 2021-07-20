import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:com_weclubbing_vicpalm/routes/address/services/address_service.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

///编辑地址控制器
class EditAddressController extends GetxController with AddressService {
  ///初始化
  EditAddressController();

  final _addressController = AddressController();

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
    DSToast.show(text: '保存未实现');
    // print(_customerAddress.value.areaName! +
    //     _customerAddress.value.provinceName! +
    //     _customerAddress.value.isDefault.toString());
  }

  ///删除地址
  Future<void> deleteAddress() async {
    if (_customerAddress.value.id == null) {
      DSToast.show(text: '地址ID为空请重试');
      Get.back<dynamic>();
    } else {
      await delCustomerAddress('20060', _customerAddress.value.id!);
      //刷新地址列表
      await _addressController.refreshAddress();
      DSToast.show(text: '删除成功');
      Get.back<dynamic>();
    }
  }
}
