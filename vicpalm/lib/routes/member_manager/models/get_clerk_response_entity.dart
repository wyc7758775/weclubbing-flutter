import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class GetClerkResponseEntity with JsonConvert<GetClerkResponseEntity> {
  late bool result;
  late String resultCode;
  late String message;
  late GetClerkResponseData data;
}

class GetClerkResponseData with JsonConvert<GetClerkResponseData> {

  late dynamic orderKey;
  late dynamic orderSort;
  late String condition;
  late dynamic filterKey;
  late dynamic filter;
  late dynamic extend;
  late int count;
  late List<ClerkModel> list;
  late dynamic index;
  late dynamic limit;
  late dynamic page;
  late dynamic firstDisable;
  late dynamic prevDisable;
  late dynamic nextDisable;
  late dynamic lastDisable;
  late dynamic jumpDisable;
  late dynamic jumpEnable;
  late dynamic searchValue;

}

class ClerkModel with JsonConvert<ClerkModel> {

  late dynamic id;
  late String userId;
  late String targetId;
  late String merchantCode;
  late String headImg;
  late String phone;
  late String name;
  late dynamic customerId;
  late dynamic customer;
  late dynamic customerHeadimg;
  late String role;
  late String addr;
  late dynamic keyPoint;
  late int views;
  late int time;
  late int viewUserCount;
  late int stayTime;
  late int shares;
  late int customerNum;
  late int lastViewTime;
  late int income;
  late int amount;
  late int orderCount;
  late int parent_income;
  late int merchant_income;
  late int clerk_income;
  late int latest_buy_time;
  late dynamic title;
  late int liveShares;
  late int orderShares;
  late int userCount;


}
