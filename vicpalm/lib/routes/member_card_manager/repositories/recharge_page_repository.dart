import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/bank_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'recharge_page_repository.g.dart';

///请求
class RechargePageRepository extends _RechargePageApis {
  ///构造
  RechargePageRepository() : super(ApiClient());
}

///
@RestApi()
abstract class RechargePageApis {
  ///构造
  factory RechargePageApis(Dio dio) = _RechargePageApis;

  ///获取会员余额
  @GET("/order/merchantMemberBalance/getByMerchantCode")
  Future<ApiClientResult<Map<String, dynamic>>> rechargePageMerchantMemberBalanceRepository(
      {
        ///商家code
        @Query("merchantCode")required String merchantCode,

      });


  ///商户会员充值
  @GET("/order/merchantMemberBalance/recharge")
  Future<ApiClientResult<dynamic>> merchantMemberBalanceRechargeRepository(
      {
        ///商家code
        @Query("merchantCode")required String merchantCode,
        ///couponCode
        @Query("couponCode")String? couponCode,
        ///amount
        @Query("amount")required  String amount,
        ///channel：channel_joinpay
        @Query("channel")required  String channel,


      });

  ///银行卡列表
  @GET("/remote/bankcard/list")
  Future<ApiClientResult<List<BankEntity>>> bankerCardListRepository();



}
