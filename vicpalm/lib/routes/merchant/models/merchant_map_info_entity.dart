import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class MerchantMapInfo with JsonConvert<MerchantMapInfo> {
  //dynamic orderKey;
  //dynamic orderSort;
  String? condition;
  //dynamic filterKey;
  //dynamic filter;
  //dynamic extend;
  int? count;
  @JSONField(name: "list")
  List<MerchantMapItem>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpEnable;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  //dynamic searchValue;
}

class MerchantMapItem with JsonConvert<MerchantMapItem> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? userId;
  String? checkInType;
  int? checkInFee;
  int? checkInST;
  int? checkInET;
  //dynamic channelType;
  //dynamic reason;
  //dynamic reasonUrl;
  String? merchantType;
  //dynamic merchantTypeAudit;
  //dynamic merchantTypeAuditTime;
  String? promoterId;
  //dynamic promoterCT;
  //dynamic merchantCity;
  //dynamic merchantProvince;
  //dynamic merchantArea;
  String? merchantCityId;
  String? name;
  String? shortName;
  String? phone;
  int? hiddenPhone;
  String? addr;
  String? bg;
  List<String>? bgUrls;
  //dynamic openingTime;
  double? lng;
  double? lat;
  //dynamic intro;
  //dynamic userName;
  //dynamic userNickname;
  //dynamic userPhone;
  int? hot;
  //dynamic userHeadimg;
  int? hotRankLocal;
  int? hotRankProvince;
  int? hotRankCountry;
  String? tagCode;
  String? tagName;
  String? tagNameBig;
  int? tagRankLocal;
  int? tagRankProvince;
  int? tagRankCountry;
  int? hidden;
  int? distance;
  String? tagCodeBig;
  int? lookEachOther;
  int? isFavorites;
  //dynamic favoritesUserId;
  int? nature;
  String? incharge;
  String? inchargePhone;
  String? headimg;
  //dynamic docs;
  //dynamic albumBg;
  int? certified;
  //dynamic template;
  //dynamic templates;
  int? offlinePayment;
  int? trial;
  //dynamic trialET;
  int? trialMerchant;
  int? trialChannel;
  int? trialUltimate;
  int? trialDemotionMerchant;
  int? trialDemotionChannel;
  int? isLive;
  //dynamic recordingUrl;
  String? liveDesc;
  int? cardNum;
  String? amapGeo;
  bool? eventNews;
  //dynamic vr;
  String? userCode;
  //dynamic tagTemplate;
  //dynamic dataShow;
  String? mainStoreCode;
  String? chainName;
  int? chainSort;
  String? branchStoreSelfStatus;
  String? statusName;
  String? natureName;
  String? hiddenPhoneSrc;
  int? official;
  int? ultimate;
  int? merchantTypeStatus;
  int? channelET;
  int? ultimateET;
  int? channel;
}

class MerchantTempEntity with JsonConvert<MerchantTempEntity> {
  MerchantTempLnglat? lnglat;
  MerchantTempAddressComponent? addressComponent;
  String? formattedAddress;
  MerchantTempProvincedata? provincedata;
  MerchantTempCitydata? citydata;
}

class MerchantTempLnglat with JsonConvert<MerchantTempLnglat> {
  @JSONField(name: "Q")
  double? q;
  @JSONField(name: "R")
  double? r;
  double? lng;
  double? lat;
}

class MerchantTempAddressComponent
    with JsonConvert<MerchantTempAddressComponent> {
  String? citycode;
  String? adcode;
  List<MerchantTempAddressComponentBusinessAreas>? businessAreas;
  String? neighborhoodType;
  String? neighborhood;
  String? building;
  String? buildingType;
  String? street;
  String? streetNumber;
  String? country;
  String? province;
  String? city;
  String? district;
  String? township;
}

class MerchantTempAddressComponentBusinessAreas
    with JsonConvert<MerchantTempAddressComponentBusinessAreas> {
  String? name;
  String? id;
  MerchantTempAddressComponentBusinessAreasLocation? location;
}

class MerchantTempAddressComponentBusinessAreasLocation
    with JsonConvert<MerchantTempAddressComponentBusinessAreasLocation> {
  @JSONField(name: "Q")
  double? q;
  @JSONField(name: "R")
  double? r;
  double? lng;
  double? lat;
}

class MerchantTempProvincedata with JsonConvert<MerchantTempProvincedata> {
  String? adcode;
  MerchantTempProvincedataCenter? center;
  String? level;
  String? name;
}

class MerchantTempProvincedataCenter
    with JsonConvert<MerchantTempProvincedataCenter> {
  @JSONField(name: "Q")
  double? q;
  @JSONField(name: "R")
  double? r;
  double? lng;
  double? lat;
}

class MerchantTempCitydata with JsonConvert<MerchantTempCitydata> {
  String? adcode;
  MerchantTempCitydataCenter? center;
  String? level;
  String? name;
}

class MerchantTempCitydataCenter with JsonConvert<MerchantTempCitydataCenter> {
  @JSONField(name: "Q")
  double? q;
  @JSONField(name: "R")
  double? r;
  double? lng;
  double? lat;
}

class MerchantMapPoint {
  double? lat;
  double? lng;
  String? name;
  String? level;
  int? count;
  String? adCode;
  double? sourceLat;
  double? sourceLng;

  List<MerchantMapPoint> children = <MerchantMapPoint>[];
}
