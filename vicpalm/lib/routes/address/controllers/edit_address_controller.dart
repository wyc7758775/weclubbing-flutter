import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/location_manager.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/regular.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:com_weclubbing_vicpalm/routes/address/services/address_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/widgets/picker/picker.dart';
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
  final _customerAddress = CustomerAddress().obs;

  ///取值
  CustomerAddress get customerAddress => _customerAddress.value;

  ///赋值
  set customerAddress(CustomerAddress value) {
    _customerAddress(value);
    _customerAddress.refresh();
  }

  ///switch values
  final _switchValues = false.obs;

  ///取值
  bool get switchValues => _switchValues.value;

  ///赋值
  set switchValues(bool val) {
    _switchValues(val);
  }

  /// 城市选择器数据
  final _cityData = <DSPickerCascadeDataItem>[].obs;

  ///
  List<DSPickerCascadeDataItem> get cityData => _cityData;

  ///
  set cityData(List<DSPickerCascadeDataItem> data) {
    _cityData.addAll(data);
  }

  /// 所有城市列表
  final _allCity = <City>[].obs;

  ///
  List<City> get allCity => _allCity;

  ///
  set allCity(List<City> data) {
    _allCity.addAll(data);
  }

  ///  初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    initData();
  }

  /// 初始化城市列表
  Future<void> initData() async {
    //获取城市级联列表
    cityData = await getCityChildren();
    allCity = await getCity() ?? [];
    //初始化控制器时直接拿用户定位
    getLocation();
  }

  ///  拿用户定位
  void getLocation() {
    if (LocationManager.locationInfo["city"] != null) {
      String adCode = LocationManager.locationInfo["adCode"].toString();
      String address = LocationManager.locationInfo["street"].toString() +
          LocationManager.locationInfo["streetNumber"].toString();
      resAdd(adCode, address);
    } else {
      LocationManager().getLocation(
          isOnce: true,
          success: (data) {
            String adCode = data["adCode"].toString();
            String address =
                data["street"].toString() + data["streetNumber"].toString();
            resAdd(adCode, address);
          });
    }
  }

  ///  刷新地址
  void resAdd(String adCode, String address) {
    var temp = customerAddress;
    //根据回来的txcode 拿区/县的信息
    var index = allCity.indexWhere((element) => element.txCode == adCode);
    temp.areaName = allCity[index].name;
    temp.areaCode = allCity[index].code;
    var code = "";
    // 遍历数据 拿区/县的信息获取市信息
    for (var city in allCity) {
      if (city.code == allCity[index].pcodeStr) {
        temp.cityName = city.name;
        temp.cityCode = city.code;
        code = city.pcodeStr ?? "";
        break;
      }
    }
    // 遍历数据 拿区/县的信息获取市信息
    for (var city in allCity) {
      if (city.code == code) {
        temp.provinceName = city.name;
        temp.provinceCode = city.code;
        break;
      }
    }
    temp.address = address;
    customerAddress = temp;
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

  ///  保存地址、编辑地址
  Future<void> saveAdder() async {
    if (customerAddress.areaCode != null &&
        customerAddress.areaName != null &&
        customerAddress.cityCode != null &&
        customerAddress.cityName != null &&
        customerAddress.provinceCode != null &&
        customerAddress.provinceName != null) {
      if (customerAddress.phone != null &&
          Regular.isChinaPhoneLegal(customerAddress.phone ?? "")) {
        var temp = "";
        temp = customerAddress.address?.trim() ?? "";
        customerAddress.address = temp;
        if (customerAddress.address != null && customerAddress.address != "") {
          temp = "";
          temp = customerAddress.linkman?.trim() ?? "";
          customerAddress.linkman = temp;
          if (customerAddress.linkman != null &&
              customerAddress.linkman != "") {
            var _result =
                await addCustomerAddress(customerAddress: customerAddress);
            DSToast.show(text: _result.message);

            if (_result.result) {
              // 成功后清空数据
              customerAddress = CustomerAddress();
              //刷新地址列表并返回
              Get.back<dynamic>(result: 'refresh');
            }
          } else {
            DSToast.show(text: '请输入收货人姓名且不能全为空格！', maxLines: 2);
          }
        } else {
          DSToast.show(text: '请填写详细地址');
        }
      } else {
        DSToast.show(text: '请正确填写电话号码');
      }
    } else {
      DSToast.show(text: '请将地址填写完整');
    }
  }

  ///删除地址
  Future<void> deleteAddress() async {
    if (_customerAddress.value.id != null &&
        _userController.userInfo.id != null) {
      delCustomerAddress(id: _customerAddress.value.id!);
      //刷新地址列表
      _addressController.refreshAddress();
      DSToast.show(text: '删除成功');
      //刷新地址列表并返回
      Get.back<dynamic>(result: 'refresh');
    } else {
      DSToast.show(text: '地址ID为空请登录后重试');
      Get.back<dynamic>();
    }
  }
}
