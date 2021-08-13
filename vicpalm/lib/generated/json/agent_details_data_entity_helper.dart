import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';

agentDetailsDataEntityFromJson(
    AgentDetailsDataEntity data, Map<String, dynamic> json) {
  if (json['allViewCount'] != null) {
    data.allViewCount = json['allViewCount'] is String
        ? int.tryParse(json['allViewCount'])
        : json['allViewCount'].toInt();
  }
  if (json['mangerCount'] != null) {
    data.mangerCount = json['mangerCount'] is String
        ? int.tryParse(json['mangerCount'])
        : json['mangerCount'].toInt();
  }
  if (json['newsViewCount'] != null) {
    data.newsViewCount = json['newsViewCount'] is String
        ? int.tryParse(json['newsViewCount'])
        : json['newsViewCount'].toInt();
  }
  if (json['headImg'] != null) {
    data.headImg = json['headImg'].toString();
  }
  if (json['orderViewCount'] != null) {
    data.orderViewCount = json['orderViewCount'] is String
        ? int.tryParse(json['orderViewCount'])
        : json['orderViewCount'].toInt();
  }
  if (json['incomeList_7'] != null) {
    data.incomelist7 = (json['incomeList_7'] as List)
        .map((v) => AgentDetailsDataIncomelist7().fromJson(v))
        .toList();
  }
  if (json['indexViewCount'] != null) {
    data.indexViewCount = json['indexViewCount'] is String
        ? int.tryParse(json['indexViewCount'])
        : json['indexViewCount'].toInt();
  }
  if (json['datumViewCount'] != null) {
    data.datumViewCount = json['datumViewCount'] is String
        ? int.tryParse(json['datumViewCount'])
        : json['datumViewCount'].toInt();
  }
  if (json['merchantName'] != null) {
    data.merchantName = json['merchantName'].toString();
  }
  if (json['count_list_7'] != null) {
    data.countList7 = (json['count_list_7'] as List)
        .map((v) => AgentDetailsDataCountList7().fromJson(v))
        .toList();
  }
  if (json['shareCount'] != null) {
    data.shareCount = json['shareCount'] is String
        ? int.tryParse(json['shareCount'])
        : json['shareCount'].toInt();
  }
  if (json['liveViewCount'] != null) {
    data.liveViewCount = json['liveViewCount'] is String
        ? int.tryParse(json['liveViewCount'])
        : json['liveViewCount'].toInt();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['clerkViewCount'] != null) {
    data.clerkViewCount = json['clerkViewCount'] is String
        ? int.tryParse(json['clerkViewCount'])
        : json['clerkViewCount'].toInt();
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  return data;
}

Map<String, dynamic> agentDetailsDataEntityToJson(
    AgentDetailsDataEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['allViewCount'] = entity.allViewCount;
  data['mangerCount'] = entity.mangerCount;
  data['newsViewCount'] = entity.newsViewCount;
  data['headImg'] = entity.headImg;
  data['orderViewCount'] = entity.orderViewCount;
  data['incomeList_7'] = entity.incomelist7?.map((v) => v.toJson())?.toList();
  data['indexViewCount'] = entity.indexViewCount;
  data['datumViewCount'] = entity.datumViewCount;
  data['merchantName'] = entity.merchantName;
  data['count_list_7'] = entity.countList7?.map((v) => v.toJson())?.toList();
  data['shareCount'] = entity.shareCount;
  data['liveViewCount'] = entity.liveViewCount;
  data['phone'] = entity.phone;
  data['clerkViewCount'] = entity.clerkViewCount;
  data['addr'] = entity.addr;
  return data;
}

agentDetailsDataIncomelist7FromJson(
    AgentDetailsDataIncomelist7 data, Map<String, dynamic> json) {
  if (json['year'] != null) {
    data.year = json['year'].toString();
  }
  if (json['month'] != null) {
    data.month = json['month'].toString();
  }
  if (json['day'] != null) {
    data.day = json['day'].toString();
  }
  if (json['income'] != null) {
    data.income = json['income'] is String
        ? int.tryParse(json['income'])
        : json['income'].toInt();
  }
  if (json['dayTime'] != null) {
    data.dayTime = json['dayTime'].toString();
  }
  return data;
}

Map<String, dynamic> agentDetailsDataIncomelist7ToJson(
    AgentDetailsDataIncomelist7 entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['year'] = entity.year;
  data['month'] = entity.month;
  data['day'] = entity.day;
  data['income'] = entity.income;
  data['dayTime'] = entity.dayTime;
  return data;
}

agentDetailsDataCountList7FromJson(
    AgentDetailsDataCountList7 data, Map<String, dynamic> json) {
  if (json['year'] != null) {
    data.year = json['year'].toString();
  }
  if (json['month'] != null) {
    data.month = json['month'].toString();
  }
  if (json['day'] != null) {
    data.day = json['day'].toString();
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['dayTime'] != null) {
    data.dayTime = json['dayTime'].toString();
  }
  return data;
}

Map<String, dynamic> agentDetailsDataCountList7ToJson(
    AgentDetailsDataCountList7 entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['year'] = entity.year;
  data['month'] = entity.month;
  data['day'] = entity.day;
  data['count'] = entity.count;
  data['dayTime'] = entity.dayTime;
  return data;
}
