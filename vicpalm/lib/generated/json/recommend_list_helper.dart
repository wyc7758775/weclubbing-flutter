import 'package:com_weclubbing_vicpalm/routes/user/models/recommend_list.dart';

recommendListFromJson(RecommendList data, Map<String, dynamic> json) {
  if (json['condition'] != null) {
    data.condition = json['condition'].toString();
  }
  if (json['filter'] != null) {
    data.filter = json['filter'].toString();
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['list'] != null) {
    data.xList = (json['list'] as List)
        .map((v) => RecommendListList().fromJson(v))
        .toList();
  }
  if (json['index'] != null) {
    data.index = json['index'] is String
        ? int.tryParse(json['index'])
        : json['index'].toInt();
  }
  if (json['limit'] != null) {
    data.limit = json['limit'] is String
        ? int.tryParse(json['limit'])
        : json['limit'].toInt();
  }
  if (json['page'] != null) {
    data.page = json['page'] is String
        ? int.tryParse(json['page'])
        : json['page'].toInt();
  }
  if (json['nextDisable'] != null) {
    data.nextDisable = json['nextDisable'];
  }
  if (json['lastDisable'] != null) {
    data.lastDisable = json['lastDisable'];
  }
  if (json['firstDisable'] != null) {
    data.firstDisable = json['firstDisable'];
  }
  if (json['prevDisable'] != null) {
    data.prevDisable = json['prevDisable'];
  }
  if (json['jumpDisable'] != null) {
    data.jumpDisable = json['jumpDisable'];
  }
  if (json['jumpEnable'] != null) {
    data.jumpEnable = json['jumpEnable'];
  }
  if (json['searchValue'] != null) {
    data.searchValue = json['searchValue'].toString();
  }
  return data;
}

Map<String, dynamic> recommendListToJson(RecommendList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['condition'] = entity.condition;
  data['filter'] = entity.filter;
  data['count'] = entity.count;
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['jumpDisable'] = entity.jumpDisable;
  data['jumpEnable'] = entity.jumpEnable;
  data['searchValue'] = entity.searchValue;
  return data;
}

recommendListListFromJson(RecommendListList data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['pid'] != null) {
    data.pid =
        json['pid'] is String ? int.tryParse(json['pid']) : json['pid'].toInt();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['htmlData'] != null) {
    data.htmlData = json['htmlData'].toString();
  }
  if (json['content'] != null) {
    data.content = json['content'].toString();
  }
  if (json['context'] != null) {
    data.context = json['context'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['icon'] != null) {
    data.icon = json['icon'].toString();
  }
  if (json['sourceImage'] != null) {
    data.sourceImage = json['sourceImage'].toString();
  }
  if (json['media'] != null) {
    data.media = json['media'].toString();
  }
  if (json['reading'] != null) {
    data.reading = json['reading'] is String
        ? int.tryParse(json['reading'])
        : json['reading'].toInt();
  }
  if (json['sharing'] != null) {
    data.sharing = json['sharing'] is String
        ? int.tryParse(json['sharing'])
        : json['sharing'].toInt();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'].toString();
  }
  if (json['isWeb'] != null) {
    data.isWeb = json['isWeb'] is String
        ? int.tryParse(json['isWeb'])
        : json['isWeb'].toInt();
  }
  if (json['webVisible'] != null) {
    data.webVisible = json['webVisible'] is String
        ? int.tryParse(json['webVisible'])
        : json['webVisible'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['isFavorites'] != null) {
    data.isFavorites = json['isFavorites'] is String
        ? int.tryParse(json['isFavorites'])
        : json['isFavorites'].toInt();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['toMerchantIndex'] != null) {
    data.toMerchantIndex = json['toMerchantIndex'].toString();
  }
  if (json['editor'] != null) {
    data.editor = json['editor'];
  }
  return data;
}

Map<String, dynamic> recommendListListToJson(RecommendListList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['pid'] = entity.pid;
  data['title'] = entity.title;
  data['htmlData'] = entity.htmlData;
  data['content'] = entity.content;
  data['context'] = entity.context;
  data['url'] = entity.url;
  data['icon'] = entity.icon;
  data['sourceImage'] = entity.sourceImage;
  data['media'] = entity.media;
  data['reading'] = entity.reading;
  data['sharing'] = entity.sharing;
  data['tag'] = entity.tag;
  data['isWeb'] = entity.isWeb;
  data['webVisible'] = entity.webVisible;
  data['status'] = entity.status;
  data['isFavorites'] = entity.isFavorites;
  data['sort'] = entity.sort;
  data['toMerchantIndex'] = entity.toMerchantIndex;
  data['editor'] = entity.editor;
  return data;
}
