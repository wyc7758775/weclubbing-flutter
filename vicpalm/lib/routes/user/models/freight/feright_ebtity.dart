import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

/// 运费模板实体
class FerightEntity with JsonConvert<FerightEntity> {
  // dynamic? orderKey;
  // dynamic? orderSort;
  String? condition;
  // dynamic? filterKey;
  // dynamic? filter;
  // dynamic? extend;
  int? count;
  @JSONField(name: "list")
  List<FerightEbtityList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpEnable;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  // dynamic? searchValue;
}

class FerightEbtityList with JsonConvert<FerightEbtityList> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? name;
  String? storeCode;
  String? sourceAddress;
  String? sourceProvinceCode;
  String? sourceCityCode;
  String? sourceAreaCode;
  String? sourceProvinceName;
  String? sourceCityName;
  String? sourceAreaName;
  String? sourceAllAddress;
  String? createdUserId;
  String? createdUserName;
  // dynamic? modifiedUserId;
  // dynamic? modifiedUserName;
  // dynamic? productCode;
  int? chargeType;
  List<FerightEbtityListFreeShippAreaList>? freeShippAreaList;
  List<FerightEbtityListNotlogisticAreaList>? payAreaList;
  List<FerightEbtityListNotlogisticAreaList>? notlogisticAreaList;
  // dynamic? chargerDetailList;
  int? isAllFreeShipp;
}

class FerightEbtityListFreeShippAreaList
    with JsonConvert<FerightEbtityListFreeShippAreaList> {
  String? id;
  int? createdTime;
  // dynamic? modifiedTime;
  int? status;
  String? code;
  String? logistictempCode;
  String? provinceCode;
  String? provinceName;
  // dynamic? proBasicNum;
  // dynamic? basicPrice;
  // dynamic? increaseNum;
  // dynamic? increasePrice;
  int? areaType;
  int? isArrival;
  int? freePostageNum;
  String? createdUserId;
  // dynamic? modifiedUserId;
  int? isDelete;
  int? isHaveLogisticArea;
}

class FerightEbtityListNotlogisticAreaList
    with JsonConvert<FerightEbtityListNotlogisticAreaList> {
  String? id;
  int? createdTime;
  // dynamic? modifiedTime;
  int? status;
  String? code;
  String? logistictempCode;
  String? provinceCode;
  String? provinceName;
  // dynamic? proBasicNum;
  // dynamic? basicPrice;
  // dynamic? increaseNum;
  // dynamic? increasePrice;
  int? areaType;
  int? isArrival;
  int? freePostageNum;
  String? createdUserId;
  // dynamic? modifiedUserId;
  int? isDelete;
  int? isHaveLogisticArea;
}
