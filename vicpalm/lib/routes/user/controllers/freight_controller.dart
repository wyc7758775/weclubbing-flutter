import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city.dart';
import 'package:com_weclubbing_vicpalm/routes/address/services/address_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/freight/feright_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/freight_service.dart';
import 'package:weclubbing_design/widgets/picker/picker.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 运费模板控制器
class FreightController extends GetxController with AddressService ,FreightService{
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
    //获取城市级联列表
    cityData = await getCityChildren();
  }

  ///物流模板列表
  Future<FerightEntity> getfreightList({
    int? storeCode,
    int? ssdid,
    int? index,
  }) async {
    final temp = await getFreightList(storeCode!,1,index!);
    return temp;
  }

  ///  wzj 2021/9/7 11:18
  ///  数据提交
  Future<void> submit(Map<String, String> map) async {
    if (map['name'] == '') {
      DSToast.show(text: '请输入模板名称');
      return;
    }
    if (map['sourceAddress'] == '') {
      DSToast.show(text: '请输入详细地址');
      return;
    }
    if (map['sourceProvinceCode'] == '' ||
        map['sourceCityCode'] == '' ||
        map['sourceAreaCode'] == '') {
      DSToast.show(text: '请选择省市区');
      return;
    }
    //封装格式与后台数据一致
    final payAreaList = <Map<String, dynamic>>[];
    final freeShippAreaList = <Map<String, dynamic>>[];
    final notlogisticAreaList = <Map<String, dynamic>>[];
    for (final list in payCity) {
      if (list.proBasicNum == null ||
          list.basicPrice == null ||
          list.increaseNum == null ||
          list.increasePrice == null) {
        DSToast.show(text: "请输入买家付费");
        return;
      }
      final temp = {
        "provinceCode": list.code,
        "provinceName": list.name,
        "isArrival": 0,
        "proBasicNum": list.proBasicNum,
        "basicPrice": list.basicPrice,
        "increaseNum": list.increaseNum,
        "increasePrice": list.increasePrice,
        "freePostageNum": list.freePostageNum
      };
      if (map['chargeType'] == "1") {
        temp['proBasicNum'] = list.proBasicNum! * 1000;
        temp['increaseNum'] = list.increaseNum! * 1000;
      }
      payAreaList.add(temp);
    }
    for (final list in freeCity) {
      if (list.isSelect) {
        final temp = {
          "provinceCode": list.code,
          "provinceName": list.name,
        };
        freeShippAreaList.add(temp);
      }
    }
    for (final list in noSendCity) {
      final temp = {
        "provinceCode": list.code,
        "provinceName": list.name,
      };
      notlogisticAreaList.add(temp);
    }
    addTemplate(
      name: map['name']!,
      sourceProvinceCode: map['sourceProvinceCode']!,
      sourceAddress: map['sourceAddress'],
      sourceCityCode: map['sourceCityCode']!,
      sourceAreaCode: map['sourceAreaCode']!,
      chargeType: map['chargeType']!,
      freeShippAreaList: json.encode(freeShippAreaList),
      payAreaList: json.encode(payAreaList),
      notlogisticAreaList: json.encode(notlogisticAreaList),
    );
  }
}
