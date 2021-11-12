import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city.dart';
import 'package:com_weclubbing_vicpalm/routes/address/services/address_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/freight/feright_ebtity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/freight_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/picker/picker.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 运费模板控制器
class FreightController extends GetxController
    with AddressService, FreightService {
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
  final _payCity = <UserPay>[].obs;

  /// 用户付费列表
  List<UserPay> get payCity => _payCity;

  /// 用户付费列表
  set payCity(List<UserPay> list) {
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
    int? index,
  }) async {
    final temp = await getFreightList(index: index);
    return temp;
  }

  /// 删除物流模板
  /// wzj 2021/9/30 14:23
  ///
  /// 参数：
  ///
  /// * [code] 类型: [String], 必填 物流模板编号
  ///
  /// 结果：
  ///
  /// * [int] - 模板存在仓储货源个数
  ///
  Future<void> del({required String code, Function? callBack}) async {
    int num = await delFreightBefore(logsTicTempCode: code);
    DSDialog.show(
      cancelText: '坚持删除',
      confirmText: '取消',
      onCancel: () async {
        String text = await delFreight(logsTicTempCode: code) ?? '';
        DSToast.show(text: text);
        if (callBack != null) {
          callBack();
        }
      },
      titleText: '模板删除提醒',
      messageText: "您要删除的运费模板正在被$num个仓储使用，如果删除模板对应的商品将全部变为'默认全部包邮'。",
    );
  }

  /// 数据提交
  /// wzj 2021/10/7 21:24
  ///
  /// 参数：
  ///
  /// * [map] 类型: [Map], 必填 根节点编号
  ///       {
  ///       'name': 模板名称,
  ///       'sourceAddress': 详细地址,
  ///       'sourceProvinceCode': 省code,
  ///       'sourceCityCode': 城市code,
  ///       'sourceAreaCode': 区code,
  ///       'chargeType': 付费类型 按件："2" 重量 : "1",
  ///      }
  /// 结果：
  ///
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
      if (list.basicNumController?.text == "" ||
          list.basicPriceController?.text == "" ||
          list.increaseNumController?.text == "" ||
          list.increasePriceController?.text == "") {
        DSToast.show(text: "请输入买家付费");
        return;
      }
      final temp = {
        "provinceCode": list.city?.code,
        "provinceName": list.city?.name,
        "isArrival": 0,
        "proBasicNum": list.basicNumController?.text,
        "basicPrice": double.parse(list.basicPriceController!.text) * 100,
        "increaseNum": list.increaseNumController?.text,
        "increasePrice": double.parse(list.increasePriceController!.text) * 100,
        "freePostageNum": list.freePostageNumController?.text,
      };
      if (map['chargeType'] == "1") {
        temp['proBasicNum'] =
            double.parse(list.basicNumController!.text) * 1000;
        temp['increaseNum'] =
            double.parse(list.increaseNumController!.text) * 1000;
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
    await addTemplate(
      code: map['code'],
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
    Get.back<dynamic>(result: true);
  }

  /// 物流模板使用情况
  /// wzj 2021/10/11 19:49
  ///
  /// 参数：
  ///
  /// * [logistictempCode] 类型: [String], 必填 根节点编号
  ///
  /// 结果：
  ///
  /// * [void] - 如果为null则返回空的实体
  ///
  Future<void> getUsagePage(
      {required String logistictempCode,
      int? pageLimit,
      int? pageIndex}) async {
    getUsage(
        logistictempCode: logistictempCode,
        pageIndex: pageIndex,
        pageLimit: pageLimit);
  }

  /// 根据商品物流模板ID，获取物流模板详情
  Future<FerightEbtityList> getFreightDetails({required String code}) async {
    return await getFreightDetailsService(code: code);
  }

  /// 根据商品物流模板ID，获取物流模板详情
  Future<FerightEbtityList> getFreightProDetails(
      String productCode, String provinceCodes) async {
    return await getFreightProDetailsService(productCode, provinceCodes);
  }
}
