import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///  房产项目列表
class EstateList with JsonConvert<EstateList> {
  dynamic? orderKey;
  dynamic? orderSort;
  String? condition;
  dynamic? filterKey;
  String? filter;
  dynamic? extend;
  int? count;
  @JSONField(name: "list")
  List<EstateListList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  bool? jumpEnable;
  String? searchValue;
}

class EstateListList with JsonConvert<EstateListList> {
  int? id;
  String? code;
  String? title;
  dynamic? description;
  dynamic? tagCode;
  dynamic? tagName;
  String? typeCode;
  String? addressType;
  String? fileJson;
  int? lng;
  int? lat;
  int? maxPrice;
  int? minPrice;
  int? total;
  int? totalNum;
  int? status;
  dynamic? storeCode;
  int? startTime;
  int? endTime;
  int? bonus;
  dynamic? product;
  dynamic? merchant;
  dynamic? onshelf;
  int? modifiedTime;
  dynamic? introduce;
  int? weightVideo;
  int? weightMerchantType;
  int? weightTypeCode;
  int? weightManual;
  int? weightBrower;
  int? weightTime;
  int? weightSale;
  int? weightTimeC;
  int? weightSaleC;
  int? numPerUser;
  dynamic? address;
  dynamic? onshelfCode;
  int? sort;
  dynamic? travelEventType;
  dynamic? travelEventTypeName;
  dynamic? estateInfo;
  int? hot;
  dynamic? distance;
  int? hasShareBonus;
  dynamic? activityInfo;
  int? productStatus;
  int? isPopular;
  dynamic? bizVideoOrderInfo;
  dynamic? productCode;
  String? productUrl;
  EstateListListOrderRealEstateAttach? orderRealEstateAttach;
  String? statusName;
  String? typeCodeName;
  int? weightTotal;
  String? maxPriceYuan;
  String? minPriceYuan;
}

class EstateListListOrderRealEstateAttach
    with JsonConvert<EstateListListOrderRealEstateAttach> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? code;
  String? productCode;
  String? merchantCode;
  String? title;
  int? estateStatus;
  int? sellingPriceType;
  String? price;
  int? isNegotiable;
  String? buildingArea;
  dynamic? panoramicUrl;
  String? editAddr;
  String? city;
  String? address;
  String? lng;
  String? lat;
  String? coverImg;
  String? type;
  String? unitDesc;
  dynamic? projectType;
  dynamic? propertyType;
  dynamic? qualification;
  List<EstateListListOrderRealEstateAttachEstateExpandModules>?
      estateExpandModules;
  List<EstateListListOrderRealEstateAttachEstateSurroundingInfos>?
      estateSurroundingInfos;
  List<EstateListListOrderRealEstateAttachEstateUnitInfos>? estateUnitInfos;
  List<EstateListListOrderRealEstateAttachEstateTags>? estateTags;
}

class EstateListListOrderRealEstateAttachEstateExpandModules
    with JsonConvert<EstateListListOrderRealEstateAttachEstateExpandModules> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? relatedCode;
  String? title;
  String? type;
  dynamic? contentJson;
  List<EstateListListOrderRealEstateAttachEstateExpandModulesEntry>? entry;
}

class EstateListListOrderRealEstateAttachEstateExpandModulesEntry
    with
        JsonConvert<
            EstateListListOrderRealEstateAttachEstateExpandModulesEntry> {
  String? title;
  String? details;
}

class EstateListListOrderRealEstateAttachEstateSurroundingInfos
    with
        JsonConvert<EstateListListOrderRealEstateAttachEstateSurroundingInfos> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? estateCode;
  String? title;
  dynamic? tag;
  dynamic? type;
  dynamic? description;
  dynamic? lng;
  dynamic? lat;
}

class EstateListListOrderRealEstateAttachEstateUnitInfos
    with JsonConvert<EstateListListOrderRealEstateAttachEstateUnitInfos> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? code;
  String? estateCode;
  String? title;
  String? sellingPriceType;
  String? price;
  int? isNegotiable;
  String? unitStructure;
  String? usageArea;
  String? panoramicUrl;
  dynamic? mediaJson;
  List<EstateListListOrderRealEstateAttachEstateUnitInfosMedias>? medias;
  String? buildingArea;
  String? availableArea;
  String? unitType;
  String? floorHeight;
  String? unitDistribution;
  String? downPaymentRatio;
  String? property;
  String? coverImg;
  dynamic? unitTags;
  dynamic? unitModules;
  List<dynamic>? unitExpandModulesList;
  List<EstateListListOrderRealEstateAttachEstateUnitInfosUnitTagsList>?
      unitTagsList;
}

class EstateListListOrderRealEstateAttachEstateUnitInfosMedias
    with JsonConvert<EstateListListOrderRealEstateAttachEstateUnitInfosMedias> {
  String? type;
  String? url;
}

class EstateListListOrderRealEstateAttachEstateUnitInfosUnitTagsList
    with
        JsonConvert<
            EstateListListOrderRealEstateAttachEstateUnitInfosUnitTagsList> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? relatedCode;
  String? type;
  String? tag;
}

class EstateListListOrderRealEstateAttachEstateTags
    with JsonConvert<EstateListListOrderRealEstateAttachEstateTags> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? relatedCode;
  String? type;
  String? tag;
}
