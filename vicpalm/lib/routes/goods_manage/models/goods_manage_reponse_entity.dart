import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class GoodsManageReponseData with JsonConvert<GoodsManageReponseData> {
  dynamic? orderKey;
  dynamic? orderSort;
  String? condition;
  dynamic? filterKey;
  dynamic? filter;
  dynamic? extend;
  int? count;
  @JSONField(name: "list")
  List<GoodsManageReponseList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpEnable;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  dynamic? searchValue;
}

class GoodsManageReponseList with JsonConvert<GoodsManageReponseList> {
  int? id;
  String? code;
  String? onshelfCode;
  String? title;
  String? tagCode;
  String? tagName;
  String? typeCode;
  String? addressType;
  String? fileJson;
  double? lng;
  double? lat;
  int? total;
  int? totalNum;
  int? status;
  int? draft;
  int? priceChanged;
  int? maxPrice;
  int? minPrice;
  int? maxProfit;
  int? minProfit;
  int? stock;
  int? startTime;
  int? endTime;
  GoodsManageReponseListProduct? product;
  GoodsManageReponseListMerchant? merchant;
  dynamic? onshelf;
  GoodsManageAuditEventSub? currentAuditEventSub;
  int? createdUserId;
  String? createdUserName;
  int? sort;
  dynamic? isRead;
  String? merchantType;
  dynamic? merchantTypeAudit;
  int? merchantTypeStatus;
  dynamic? travelEventType;
  dynamic? travelEventTypeName;
  int? houseEventCount;
  dynamic? newsId;
  int? channelStatus;
  String? statusName;
  String? typeCodeName;
  String? maxPriceYuan;
  String? minPriceYuan;
  String? memo;

  ///  wzj 2021/9/17 17:05
  ///  是否选择,发布动态选择商品用
  bool? isChoose = false;
}

class GoodsManageReponseListProduct
    with JsonConvert<GoodsManageReponseListProduct> {
  int? returnAble;
  String? code;
  String? sourceType;
  int? id;
  String? typeCode;
  int? status;
}

class GoodsManageReponseListMerchant
    with JsonConvert<GoodsManageReponseListMerchant> {
  int? isRecommend;
  String? code;
  double? lng;
  List<String>? bgUrls;
  String? name;
  int? id;
  int? userId;
  double? lat;
}

class GoodsManageAuditEventSub
    with JsonConvert<GoodsManageAuditEventSub> {
  String? resultName;
  String? reasonName;
  String? suggestion;
  int? status;
}