import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 购物车物流模板
class CartLogisticsTempleEntity with JsonConvert<CartLogisticsTempleEntity> {
  ///物流模板id
  String? id;

  ///创建时间
  String? createdTime;

  ///编辑时间
  String? modifiedTime;

  ///状态
  int? status;

  ///物流code
  String? code;

  ///模板code
  String? logistictempCode;

  ///省code
  String? provinceCode;

  ///省名字
  String? provinceName;

  ///
  int? proBasicNum;

  ///
  String? basicPrice;

  ///
  int? increaseNum;

  ///
  String? increasePrice;

  ///
  int? areaType;

  ///
  int? isArrival;

  ///
  int? freePostageNum;

  ///
  String? createdUserId;

  ///
  String? modifiedUserId;

  ///
  int? isDelete;

  ///
  String? productCode;

  ///
  CartLogisticsTempleLogisticsTemple? logisticsTemple;

  ///
  int? isHaveLogisticArea;

  ///是否支持配送
  bool? delivery;

  ///配送总价
  double? deliveryPrice;
}

///
class CartLogisticsTempleLogisticsTemple
    with JsonConvert<CartLogisticsTempleLogisticsTemple> {
  ///
  String? id;

  ///
  int? createdTime;

  ///
  int? modifiedTime;

  ///
  int? status;

  ///
  String? code;

  ///
  String? name;

  ///
  String? storeCode;

  ///
  String? sourceAddress;

  ///
  String? sourceProvinceCode;

  ///
  String? sourceCityCode;

  ///
  String? sourceAreaCode;

  ///
  String? sourceProvinceName;

  ///
  String? sourceCityName;

  ///
  String? sourceAreaName;

  ///
  String? sourceAllAddress;

  ///
  String? createdUserId;

  ///
  String? createdUserName;

  ///
  String? modifiedUserId;

  ///
  String? modifiedUserName;

  ///
  String? productCode;

  ///
  int? chargeType;

  ///
  List<dynamic>? freeShippAreaList;

  ///
  List<dynamic>? payAreaList;

  ///
  List<dynamic>? notlogisticAreaList;

  ///
  List<dynamic>? chargerDetailList;

  ///
  int? isAllFreeShipp;
}
