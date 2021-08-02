import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///我的收藏返回
class MyCollectionResponseEntity with JsonConvert<MyCollectionResponseEntity> {
  // late dynamic orderKey;
  // late dynamic orderSort;
  late String condition;
  // late dynamic filterKey;
  // late dynamic filter;
  // late dynamic extend;
  late int count;
  @JSONField(name: "list")
  late List<MyCollectionResponseList> xList;
  late int index;
  late int limit;
  late int page;
  late bool jumpDisable;
  late bool firstDisable;
  late bool prevDisable;
  late bool nextDisable;
  late bool lastDisable;
  late bool jumpEnable;
  // late dynamic searchValue;
}

class MyCollectionResponseList with JsonConvert<MyCollectionResponseList> {
  // late dynamic id;
  late String code;
  late int type;
  late String storeCode;
  late String storeName;
  late String storeImg;
  late String bg;
  late int createdTime;
  late String contentCode;
  late MyCollectionResponseListInfo info;
  late String typeName;
}

class MyCollectionResponseListInfo
    with JsonConvert<MyCollectionResponseListInfo> {
  late String description;
  late List<String> fileUrls;
  late String json;
  late String id;
  // late dynamic title;
  late int status;
}
