import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/balance_record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_details_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'merchant_member_balance_repository.g.dart';

///请求
class MerchantMemberBalanceRepository extends _MerchantMemberBalanceApis {
  ///构造
  MerchantMemberBalanceRepository() : super(ApiClient());
}

///
@RestApi()
abstract class MerchantMemberBalanceApis {
  ///构造
  factory MerchantMemberBalanceApis(Dio dio) = _MerchantMemberBalanceApis;

  /// 会员商家卡片分页(用户端)
  @GET("/order/merchantMemberBalance/listBalanceRecordByMonth")
  Future<ApiClientResult<BalanceRecordListEntity>> merchantMemberBalanceRepository(
      {
        ///用户code
        @Query("userCode")required String userCode,
        ///所属商家code
        @Query("merchantCode")required String merchantCode,
        ///
        @Query("types")String? types,
        ///
        @Query("startDate")String? startDate,
        ///第几页
        @Query("index")required  int index,
        ///每页多少条
        @Query("limit")required  int limit,



      });



}
