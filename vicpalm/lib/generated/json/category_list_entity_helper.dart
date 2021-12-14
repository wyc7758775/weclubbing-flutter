import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/category_list_entity.dart';

categoryListEntityFromJson(CategoryListEntity data, Map<String, dynamic> json) {
  if (json['typeList'] != null) {
    data.typeList = (json['typeList'] as List)
        .map((v) => CategoryListItemEntity().fromJson(v))
        .toList();
  }
  if (json['otherCount'] != null) {
    data.otherCount = json['otherCount'] is String
        ? int.tryParse(json['otherCount'])
        : json['otherCount'].toInt();
  }
  if (json['allCount'] != null) {
    data.allCount = json['allCount'] is String
        ? int.tryParse(json['allCount'])
        : json['allCount'].toInt();
  }
  return data;
}

Map<String, dynamic> categoryListEntityToJson(CategoryListEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['typeList'] = entity.typeList?.map((v) => v.toJson())?.toList();
  data['otherCount'] = entity.otherCount;
  data['allCount'] = entity.allCount;
  return data;
}

categoryListItemEntityFromJson(
    CategoryListItemEntity data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  return data;
}

Map<String, dynamic> categoryListItemEntityToJson(
    CategoryListItemEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['count'] = entity.count;
  return data;
}
