import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_details_info_data_entity.dart';

customerDetailsInfoDataEntityFromJson(
    CustomerDetailsInfoDataEntity data, Map<String, dynamic> json) {
  if (json['clerk_30'] != null) {
    data.clerk30 = json['clerk_30'] is String
        ? int.tryParse(json['clerk_30'])
        : json['clerk_30'].toInt();
  }
  if (json['news_30'] != null) {
    data.news30 = json['news_30'] is String
        ? int.tryParse(json['news_30'])
        : json['news_30'].toInt();
  }
  if (json['detail_list_7'] != null) {
    data.detailList7 = (json['detail_list_7'] as List)
        .map((v) => CustomerDetailsInfoDataDetailList7().fromJson(v))
        .toList();
  }
  if (json['bindings'] != null) {
    data.bindings = json['bindings'] is String
        ? int.tryParse(json['bindings'])
        : json['bindings'].toInt();
  }
  if (json['order_7'] != null) {
    data.order7 = json['order_7'] is String
        ? int.tryParse(json['order_7'])
        : json['order_7'].toInt();
  }
  if (json['live_30'] != null) {
    data.live30 = json['live_30'] is String
        ? int.tryParse(json['live_30'])
        : json['live_30'].toInt();
  }
  if (json['merchant_30'] != null) {
    data.merchant30 = json['merchant_30'] is String
        ? int.tryParse(json['merchant_30'])
        : json['merchant_30'].toInt();
  }
  if (json['live_7'] != null) {
    data.live7 = json['live_7'] is String
        ? int.tryParse(json['live_7'])
        : json['live_7'].toInt();
  }
  if (json['detail_list_30'] != null) {
    data.detailList30 = (json['detail_list_30'] as List)
        .map((v) => CustomerDetailsInfoDataDetailList30().fromJson(v))
        .toList();
  }
  if (json['clerk_7'] != null) {
    data.clerk7 = json['clerk_7'] is String
        ? int.tryParse(json['clerk_7'])
        : json['clerk_7'].toInt();
  }
  if (json['merchant_7'] != null) {
    data.merchant7 = json['merchant_7'] is String
        ? int.tryParse(json['merchant_7'])
        : json['merchant_7'].toInt();
  }
  if (json['news_7'] != null) {
    data.news7 = json['news_7'] is String
        ? int.tryParse(json['news_7'])
        : json['news_7'].toInt();
  }
  if (json['detail'] != null) {
    data.detail = CustomerDetailsInfoDataDetail().fromJson(json['detail']);
  }
  if (json['user'] != null) {
    data.user = CustomerDetailsInfoDataUser().fromJson(json['user']);
  }
  if (json['order_30'] != null) {
    data.order30 = json['order_30'] is String
        ? int.tryParse(json['order_30'])
        : json['order_30'].toInt();
  }
  return data;
}

Map<String, dynamic> customerDetailsInfoDataEntityToJson(
    CustomerDetailsInfoDataEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['clerk_30'] = entity.clerk30;
  data['news_30'] = entity.news30;
  data['detail_list_7'] = entity.detailList7?.map((v) => v.toJson())?.toList();
  data['bindings'] = entity.bindings;
  data['order_7'] = entity.order7;
  data['live_30'] = entity.live30;
  data['merchant_30'] = entity.merchant30;
  data['live_7'] = entity.live7;
  data['detail_list_30'] =
      entity.detailList30?.map((v) => v.toJson())?.toList();
  data['clerk_7'] = entity.clerk7;
  data['merchant_7'] = entity.merchant7;
  data['news_7'] = entity.news7;
  data['detail'] = entity.detail?.toJson();
  data['user'] = entity.user?.toJson();
  data['order_30'] = entity.order30;
  return data;
}

customerDetailsInfoDataDetailList7FromJson(
    CustomerDetailsInfoDataDetailList7 data, Map<String, dynamic> json) {
  if (json['year'] != null) {
    data.year = json['year'].toString();
  }
  if (json['month'] != null) {
    data.month = json['month'].toString();
  }
  if (json['day'] != null) {
    data.day = json['day'].toString();
  }
  if (json['amount'] != null) {
    data.amount = json['amount'] is String
        ? int.tryParse(json['amount'])
        : json['amount'].toInt();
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

Map<String, dynamic> customerDetailsInfoDataDetailList7ToJson(
    CustomerDetailsInfoDataDetailList7 entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['year'] = entity.year;
  data['month'] = entity.month;
  data['day'] = entity.day;
  data['amount'] = entity.amount;
  data['income'] = entity.income;
  data['dayTime'] = entity.dayTime;
  return data;
}

customerDetailsInfoDataDetailList30FromJson(
    CustomerDetailsInfoDataDetailList30 data, Map<String, dynamic> json) {
  if (json['year'] != null) {
    data.year = json['year'].toString();
  }
  if (json['month'] != null) {
    data.month = json['month'].toString();
  }
  if (json['day'] != null) {
    data.day = json['day'].toString();
  }
  if (json['amount'] != null) {
    data.amount = json['amount'] is String
        ? int.tryParse(json['amount'])
        : json['amount'].toInt();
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

Map<String, dynamic> customerDetailsInfoDataDetailList30ToJson(
    CustomerDetailsInfoDataDetailList30 entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['year'] = entity.year;
  data['month'] = entity.month;
  data['day'] = entity.day;
  data['amount'] = entity.amount;
  data['income'] = entity.income;
  data['dayTime'] = entity.dayTime;
  return data;
}

customerDetailsInfoDataDetailFromJson(
    CustomerDetailsInfoDataDetail data, Map<String, dynamic> json) {
  if (json['amount'] != null) {
    data.amount = json['amount'] is String
        ? int.tryParse(json['amount'])
        : json['amount'].toInt();
  }
  if (json['income'] != null) {
    data.income = json['income'] is String
        ? int.tryParse(json['income'])
        : json['income'].toInt();
  }
  return data;
}

Map<String, dynamic> customerDetailsInfoDataDetailToJson(
    CustomerDetailsInfoDataDetail entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['amount'] = entity.amount;
  data['income'] = entity.income;
  return data;
}

customerDetailsInfoDataUserFromJson(
    CustomerDetailsInfoDataUser data, Map<String, dynamic> json) {
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['customerId'] != null) {
    data.customerId = json['customerId'].toString();
  }
  if (json['customer'] != null) {
    data.customer = json['customer'].toString();
  }
  if (json['customerHeadimg'] != null) {
    data.customerHeadimg = json['customerHeadimg'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['time'] != null) {
    data.time = json['time'] is String
        ? int.tryParse(json['time'])
        : json['time'].toInt();
  }
  if (json['keyPoint'] != null) {
    data.keyPoint = json['keyPoint'] is String
        ? int.tryParse(json['keyPoint'])
        : json['keyPoint'].toInt();
  }
  if (json['batch'] != null) {
    data.batch = json['batch'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['locationName'] != null) {
    data.locationName = json['locationName'].toString();
  }
  if (json['locationAddr'] != null) {
    data.locationAddr = json['locationAddr'].toString();
  }
  if (json['role'] != null) {
    data.role = json['role'];
  }
  if (json['loginTime'] != null) {
    data.loginTime = json['loginTime'] is String
        ? int.tryParse(json['loginTime'])
        : json['loginTime'].toInt();
  }
  if (json['liveness'] != null) {
    data.liveness = json['liveness'] is String
        ? int.tryParse(json['liveness'])
        : json['liveness'].toInt();
  }
  if (json['views'] != null) {
    data.views = json['views'] is String
        ? int.tryParse(json['views'])
        : json['views'].toInt();
  }
  return data;
}

Map<String, dynamic> customerDetailsInfoDataUserToJson(
    CustomerDetailsInfoDataUser entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['userId'] = entity.userId;
  data['merchantCode'] = entity.merchantCode;
  data['customerId'] = entity.customerId;
  data['customer'] = entity.customer;
  data['customerHeadimg'] = entity.customerHeadimg;
  data['phone'] = entity.phone;
  data['time'] = entity.time;
  data['keyPoint'] = entity.keyPoint;
  data['batch'] = entity.batch;
  data['type'] = entity.type;
  data['locationName'] = entity.locationName;
  data['locationAddr'] = entity.locationAddr;
  data['role'] = entity.role;
  data['loginTime'] = entity.loginTime;
  data['liveness'] = entity.liveness;
  data['views'] = entity.views;
  return data;
}
