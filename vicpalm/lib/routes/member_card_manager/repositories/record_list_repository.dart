import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_details_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'record_list_repository.g.dart';

///请求
class RecordListRepository extends _RecordListApis {
  ///构造
  RecordListRepository() : super(ApiClient());
}

///
@RestApi()
abstract class RecordListApis {
  ///构造
  factory RecordListApis(Dio dio) = _RecordListApis;

  /// 会员商家卡片分页(用户端)
  @GET("/cloud/vip/system/vip/system/getOneVipUserHistory")
  Future<ApiClientResult<RecordListEntity>> recordListRepository(
      {
      ///用户code
      @Query("userCode")required String userCode,
      ///所属商家code
      @Query("storeCode")required String storeCode,
      ///商家端type=pc;app、小程序、h5端type=client；默认type=pc
      @Query("requestType")required  String requestType,
      ///类型（growth:成长值，integral:积分值，不传则为growth+integral）
      @Query("type")required  String type,
      ///操作（add：加，sub：减）
      @Query("operation")required  String operation,
      ///多选：示例：["goods_pay","pre_charge","every_day_login"],类型（goods_pay:商品支付，pre_charge:预充值,every_day_login：登录签到送积分，manual_operation:商家手动调整，lottery:抽奖）
      // @Query("historySource") String? historySource,
      ///开始时间
      @Query("startTime")required  String startTime,
      ///结束时间
      @Query("endTime")required  String endTime,
      ///过滤,支持备注搜索
      // @Query("filter")required  String filter,
      ///第几页
      @Query("index")required  int index,
      ///每页多少条
      @Query("limit")required  int limit,


});



}
