import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bankcard_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'profit_repository.g.dart';

/// 请求_我的收益相关
class ProfitRepository extends _ProfitApis {
  /// 构造
  ProfitRepository() : super(ApiClient());
}

/// 请求
@RestApi()
abstract class ProfitApis {
  ///构造
  factory ProfitApis(Dio dio) = _ProfitApis;

  /// 获取用户银行卡列表
  @GET("/remote/bankcard/list")
  Future<ApiClientResult<List<BankcardEntity>>> getBankcardList();

  /// 是否有支付密码
  @POST("/remote/personal/havePin")
  Future<ApiClientResult<bool>> personalHavePin();

  /// 验证有支付密码
  @POST("/remote/personal/checkPin")
  Future<ApiClientResult<bool>> personalCheckPin(
    @Query("pin") String pin,
  );

  /// 绑定银行卡
  @POST("/remote/bankcard/save")
  Future<ApiClientResult<bool>> addBankCard({
    //  商家code
    @Query("merchantCode") String? merchantCode,
    //  名字
    @Query("name") String? name,
    //  身份证ID
    @Query("idCard") String? idCard,
    //  银行卡
    @Query("bankCard") String? bankCard,
    //  电话
    @Query("phone") String? phone,
    //  0 非对公账户
    @Query("isCompanyAccount") int? isCompanyAccount,
    //  默认 0 1
    @Query("isDefault") int? isDefault,
    //  编辑状态需传id
    @Query("id") String? id,
  });

  /// 绑定银行卡
  @POST("/remote/bankcard/del")
  Future<ApiClientResult<bool>> delBankCard({
    //  银行卡ID
    @Query("id") required String id,
  });

  /// 获取未审核金额列表
  @GET("/remote/fastSettlement/userSettlements")
  Future<ApiClientResult<bool>> getUnreviewedList({
    //  分页
    @Query("index") required int index,
    //  分页
    @Query("limit") required int limit,
    // 待入账
    @Query("pendingStatus") required bool pendingStatus,
    //  模式 order/merchant
    @Query("mode") required String mode,
  });
}
