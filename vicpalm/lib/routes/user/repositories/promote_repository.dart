import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_merchant_bank_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_qualification_and_identity_certification_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_settlement_sum_response_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'promote_repository.g.dart';

/// 我的推广
class PromoteRepository extends _PromoteApis {
  /// 构造
  PromoteRepository() : super(ApiClient());
}

/// 请求
@RestApi()
abstract class PromoteApis {
  ///构造
  factory PromoteApis(Dio dio) = _PromoteApis;

  /// 用户验证
  @GET("/remote/personal/cert/find")
  Future<ApiClientResult<GetPersonalCertResponseData>> getPersonalCert({
    /// 类型(idCard: 身份证, license: 资质认证)
    @Query("type") required String type,
  });

  /// 获取用户金额
  @GET("/remote/settlement/sum")
  Future<ApiClientResult<GetSettlementSumResponseData>> getSettlementSum({
    /// model
    @Query("model") required String model,
  });

  /// 查询对公银行卡
  @GET("/remote/bankcard/merchantBankCard")
  Future<ApiClientResult<GetMerchantBankCardResponseData>>
      getMerchantBankCard();
}
