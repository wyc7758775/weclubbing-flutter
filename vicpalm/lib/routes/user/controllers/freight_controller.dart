import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city.dart';
import 'package:com_weclubbing_vicpalm/routes/address/services/address_service.dart';
import 'package:weclubbing_design/widgets/picker/picker.dart';

/// 运费模板控制器
class FreightController extends GetxController with AddressService {
  /// 构造
  FreightController();

  /// 包邮列表
  final _freeCity = <City>[].obs;

  /// 包邮列表
  List<City> get freeCity => _freeCity;

  /// 包邮列表
  set freeCity(List<City> list) {
    _freeCity.addAll(list);
  }

  /// 用户付费列表
  final _payCity = <City>[].obs;

  /// 用户付费列表
  List<City> get payCity => _payCity;

  /// 用户付费列表
  set payCity(List<City> list) {
    _payCity.addAll(list);
  }

  /// 不配送列表
  final _noSendCity = <City>[].obs;

  /// 不配送列表
  List<City> get noSendCity => _noSendCity;

  /// 不配送列表
  set noSendCity(List<City> list) {
    _noSendCity.addAll(list);
  }

  /// 城市选择器数据
  final _cityData = <DSPickerCascadeDataItem>[].obs;

  ///
  List<DSPickerCascadeDataItem> get cityData => _cityData;

  ///
  set cityData(List<DSPickerCascadeDataItem> data) {
    _cityData.addAll(data);
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    initData();
  }

  /// 初始化城市列表
  Future<void> initData() async {
    //初始化城市列表
    await getCityList();
    _freeCity(cityList);

    cityData = await getCityChildren();

    // for (final list in cityList) {
    //   cityData.add(DSPickerCascadeDataItem(
    //       name: list.name ?? '', value: list.code ?? ''));
    // }
    // for (var list in cityData) {
    //   if (list.name == "广西") {
    //     // print(list.name);
    //     // print(list.value);
    //
    //     // getCityChildren(pcode: list.value);
    //   }
    // }
  }
}
