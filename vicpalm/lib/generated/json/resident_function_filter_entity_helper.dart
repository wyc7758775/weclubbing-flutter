import 'package:com_weclubbing_vicpalm/routes/settle_in/models/resident_function_filter_entity.dart';

residentFunctionFilterEntityFromJson(
    ResidentFunctionFilterEntity data, Map<String, dynamic> json) {
  if (json['orderKey'] != null) {
    data.orderKey = json['orderKey'].toString();
  }
  if (json['nextDisable'] != null) {
    data.nextDisable = json['nextDisable'];
  }
  if (json['orderSort'] != null) {
    data.orderSort = json['orderSort'];
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['index'] != null) {
    data.index = json['index'] is String
        ? int.tryParse(json['index'])
        : json['index'].toInt();
  }
  if (json['list'] != null) {
    data.xList = (json['list'] as List)
        .map((v) => ResidentFunctionFilterList().fromJson(v))
        .toList();
  }
  if (json['extend'] != null) {
    data.extend = json['extend'];
  }
  if (json['filter'] != null) {
    data.filter = json['filter'];
  }
  if (json['filterKey'] != null) {
    data.filterKey = json['filterKey'];
  }
  if (json['condition'] != null) {
    data.condition = json['condition'].toString();
  }
  if (json['jumpEnable'] != null) {
    data.jumpEnable = json['jumpEnable'];
  }
  if (json['prevDisable'] != null) {
    data.prevDisable = json['prevDisable'];
  }
  if (json['limit'] != null) {
    data.limit = json['limit'] is String
        ? int.tryParse(json['limit'])
        : json['limit'].toInt();
  }
  if (json['jumpDisable'] != null) {
    data.jumpDisable = json['jumpDisable'];
  }
  if (json['page'] != null) {
    data.page = json['page'] is String
        ? int.tryParse(json['page'])
        : json['page'].toInt();
  }
  if (json['searchValue'] != null) {
    data.searchValue = json['searchValue'].toString();
  }
  if (json['firstDisable'] != null) {
    data.firstDisable = json['firstDisable'];
  }
  if (json['lastDisable'] != null) {
    data.lastDisable = json['lastDisable'];
  }
  return data;
}

Map<String, dynamic> residentFunctionFilterEntityToJson(
    ResidentFunctionFilterEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['orderKey'] = entity.orderKey;
  data['nextDisable'] = entity.nextDisable;
  data['orderSort'] = entity.orderSort;
  data['count'] = entity.count;
  data['index'] = entity.index;
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['extend'] = entity.extend;
  data['filter'] = entity.filter;
  data['filterKey'] = entity.filterKey;
  data['condition'] = entity.condition;
  data['jumpEnable'] = entity.jumpEnable;
  data['prevDisable'] = entity.prevDisable;
  data['limit'] = entity.limit;
  data['jumpDisable'] = entity.jumpDisable;
  data['page'] = entity.page;
  data['searchValue'] = entity.searchValue;
  data['firstDisable'] = entity.firstDisable;
  data['lastDisable'] = entity.lastDisable;
  return data;
}

residentFunctionFilterListFromJson(
    ResidentFunctionFilterList data, Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['icon'] != null) {
    data.icon = json['icon'].toString();
  }
  if (json['isNew'] != null) {
    data.isNew = json['isNew'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['isType'] != null) {
    data.isType = json['isType'].toString();
  }
  if (json['isShow'] != null) {
    data.isShow = json['isShow'].toString();
  }
  if (json['cateArray'] != null) {
    data.cateArray = (json['cateArray'] as List)
        .map((v) => ResidentFunctionFilterListCateArray().fromJson(v))
        .toList();
  }
  if (json['countCate'] != null) {
    data.countCate = json['countCate'] is String
        ? int.tryParse(json['countCate'])
        : json['countCate'].toInt();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['cateList'] != null) {
    data.cateList = (json['cateList'] as List)
        .map((v) => ResidentFunctionFilterListCateList().fromJson(v))
        .toList();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['remarks'] != null) {
    data.remarks = json['remarks'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'].toString();
  }
  return data;
}

Map<String, dynamic> residentFunctionFilterListToJson(
    ResidentFunctionFilterList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['icon'] = entity.icon;
  data['isNew'] = entity.isNew;
  data['title'] = entity.title;
  data['isType'] = entity.isType;
  data['isShow'] = entity.isShow;
  data['cateArray'] = entity.cateArray?.map((v) => v.toJson())?.toList();
  data['countCate'] = entity.countCate;
  data['createdTime'] = entity.createdTime;
  data['cateList'] = entity.cateList?.map((v) => v.toJson())?.toList();
  data['id'] = entity.id;
  data['remarks'] = entity.remarks;
  data['status'] = entity.status;
  return data;
}

residentFunctionFilterListCateArrayFromJson(
    ResidentFunctionFilterListCateArray data, Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['channelPro'] != null) {
    data.channelPro = json['channelPro'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['branchStore'] != null) {
    data.branchStore = json['branchStore'].toString();
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  if (json['mainStore'] != null) {
    data.mainStore = json['mainStore'].toString();
  }
  if (json['store365'] != null) {
    data.store365 = json['store365'].toString();
  }
  if (json['merchant'] != null) {
    data.merchant = json['merchant'].toString();
  }
  if (json['store1365'] != null) {
    data.store1365 = json['store1365'].toString();
  }
  if (json['isNew'] != null) {
    data.isNew = json['isNew'].toString();
  }
  if (json['store365Small'] != null) {
    data.store365Small = json['store365Small'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['isType'] != null) {
    data.isType = json['isType'].toString();
  }
  if (json['content'] != null) {
    data.content = json['content'].toString();
  }
  if (json['pCode'] != null) {
    data.pCode = json['pCode'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['cateIcon'] != null) {
    data.cateIcon = json['cateIcon'].toString();
  }
  if (json['remarks'] != null) {
    data.remarks = json['remarks'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'].toString();
  }
  return data;
}

Map<String, dynamic> residentFunctionFilterListCateArrayToJson(
    ResidentFunctionFilterListCateArray entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime;
  data['channelPro'] = entity.channelPro;
  data['code'] = entity.code;
  data['branchStore'] = entity.branchStore;
  data['ultimate'] = entity.ultimate;
  data['channel'] = entity.channel;
  data['mainStore'] = entity.mainStore;
  data['store365'] = entity.store365;
  data['merchant'] = entity.merchant;
  data['store1365'] = entity.store1365;
  data['isNew'] = entity.isNew;
  data['store365Small'] = entity.store365Small;
  data['title'] = entity.title;
  data['isType'] = entity.isType;
  data['content'] = entity.content;
  data['pCode'] = entity.pCode;
  data['createdTime'] = entity.createdTime;
  data['id'] = entity.id;
  data['cateIcon'] = entity.cateIcon;
  data['remarks'] = entity.remarks;
  data['status'] = entity.status;
  return data;
}

residentFunctionFilterListCateListFromJson(
    ResidentFunctionFilterListCateList data, Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['channelPro'] != null) {
    data.channelPro = json['channelPro'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['branchStore'] != null) {
    data.branchStore = json['branchStore'].toString();
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  if (json['mainStore'] != null) {
    data.mainStore = json['mainStore'].toString();
  }
  if (json['store365'] != null) {
    data.store365 = json['store365'].toString();
  }
  if (json['merchant'] != null) {
    data.merchant = json['merchant'].toString();
  }
  if (json['store1365'] != null) {
    data.store1365 = json['store1365'].toString();
  }
  if (json['isNew'] != null) {
    data.isNew = json['isNew'].toString();
  }
  if (json['store365Small'] != null) {
    data.store365Small = json['store365Small'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['isType'] != null) {
    data.isType = json['isType'].toString();
  }
  if (json['content'] != null) {
    data.content = json['content'].toString();
  }
  if (json['pCode'] != null) {
    data.pCode = json['pCode'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'].toString();
  }
  if (json['cateIcon'] != null) {
    data.cateIcon = json['cateIcon'].toString();
  }
  if (json['remarks'] != null) {
    data.remarks = json['remarks'].toString();
  }
  return data;
}

Map<String, dynamic> residentFunctionFilterListCateListToJson(
    ResidentFunctionFilterListCateList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime;
  data['channelPro'] = entity.channelPro;
  data['code'] = entity.code;
  data['branchStore'] = entity.branchStore;
  data['ultimate'] = entity.ultimate;
  data['channel'] = entity.channel;
  data['mainStore'] = entity.mainStore;
  data['store365'] = entity.store365;
  data['merchant'] = entity.merchant;
  data['store1365'] = entity.store1365;
  data['isNew'] = entity.isNew;
  data['store365Small'] = entity.store365Small;
  data['title'] = entity.title;
  data['isType'] = entity.isType;
  data['content'] = entity.content;
  data['pCode'] = entity.pCode;
  data['createdTime'] = entity.createdTime;
  data['id'] = entity.id;
  data['status'] = entity.status;
  data['cateIcon'] = entity.cateIcon;
  data['remarks'] = entity.remarks;
  return data;
}
