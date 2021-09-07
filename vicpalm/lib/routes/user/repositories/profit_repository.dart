import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bankcard_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bill_outs_response.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/default_bank_card.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/id_card_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_arrival_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_examine_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/user_pay_all_sum.dart';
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

  /// 获取用户默认银行卡
  @GET("/remote/bankcard/default")
  Future<ApiClientResult<DefaultBankCard>> getDefaultBankcard();

  /// 是否有支付密码获取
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

  /// 获取未审核金额列表 收支记录列表
  @GET("/remote/fastSettlement/userSettlements")
  Future<ApiClientResult<UnExamineInfo>> getUnreviewedList({
    //  分页
    @Query("index") required int index,
    //  分页
    @Query("limit") required int limit,
    // 待入账
    @Query("pendingStatus") bool? pendingStatus,
    // 待出账
    @Query("waitingStatus") bool? waitingStatus,
    //  模式 order/merchant
    @Query("mode") String? mode,
    // 结算类型   提现列表时type_income
    @Query("type") String? type,
    // 开始时间
    @Query("startTime") String? startTime,
    //  结束时间
    @Query("endTime") String? endTime,
    //  业务类型
    @Query("relationType") String? relationType,
    // 结算类型json   ['type_pay','type_income','type_refund']
    @Query("types") String? types,
    // 批次编号
    @Query("batchNums") String? batchNums,
    // 状态
    @Query("statuses") String? statuses,
  });

  /// 获取收支统计
  @GET("/remote/fastSettlement/userSettlementSum")
  Future<ApiClientResult<Map<dynamic, dynamic>>> getSum({
    // 待入账
    @Query("pendingStatus") bool? pendingStatus,
    // 待出账
    @Query("waitingStatus") bool? waitingStatus,
    //  模式 order/merchant
    @Query("mode") String? mode,
    // 结算类型   提现列表时type_income
    @Query("type") String? type,
    // 开始时间
    @Query("startTime") String? startTime,
    //  结束时间
    @Query("endTime") String? endTime,
    //  业务类型
    @Query("relationType") String? relationType,
    // 结算类型json   ['type_pay','type_income','type_refund']
    @Query("types") String? types,
    // 批次编号
    @Query("batchNums") String? batchNums,
    // 状态
    @Query("statuses") String? statuses,
  });

  /// 根据时间计算出账金额、手续费
  @POST("/remote/billout/userPayAllSum")
  Future<ApiClientResult<UserPayAllSum>> getUserPayAllSum(
    //  模式 order/merchant
    @Query("mode") String mode,
  );

  /// 获取出账单列表（提现记录）
  @GET("/remote/fastSettlement/billouts")
  Future<ApiClientResult<BillOutsResponse>> getBillList({
    //  分页
    @Query("pageIndex") required String pageIndex,
    //  分页
    @Query("pageLimit") required String pageLimit,
    //  开始时间
    @Query("startTime") String? startTime,
    //  结束时间
    @Query("endTime") String? endTime,
  });

  /// 获取未到账列表
  @GET("/remote/settlement/getOutstandingOrderList")
  Future<ApiClientResult<List<UnArrivalInfo>>> getOutstandingOrderList({
    //  分页
    @Query("skip") required String skip,
    //  分页
    @Query("limit") required String limit,
  });

  /// 获取用户提现总计
  @GET("/remote/fastSettlement/userBilloutSum")
  Future<ApiClientResult<Map<dynamic, dynamic>>> getUserBilloutSum();

  /// 用户提现  BILLOUT_USER_PAY_ALL:REMOTE_URL + "/billout/userPayAll",
  ///         BILLOUT_USER_PAY_ALL_TEST:REMOTE_URL + "/atest/billout/userPayAll",
  /// 用户提现
  @POST("/remote/atest/billout/userPayAll")
  Future<ApiClientResult<Map<dynamic, dynamic>>> userPayAll({
    // 银行卡ID
    @Query("bankCardId") required String bankCardId,
    //  备注
    @Query("memo") required String memo,
    //  模式 order/merchant
    @Query("mode") required String mode,
    //  时间
    @Query("time") required String time,
  });

  /// 企业提现
  @POST("/remote/atest/billout/merchantPayAll")
  Future<ApiClientResult<Map<dynamic, dynamic>>> merchantPayAll({
    // 银行卡ID
    @Query("bankCardId") required String bankCardId,
    //  备注
    @Query("memo") required String memo,
    //  模式 order/merchant
    @Query("mode") required String mode,
    //  时间
    @Query("time") required String time,
  });

  ///  身份证识别  IdCardInfo  POST
  @POST("/remote/aliyun/scanIdcard")
  Future<ApiClientResult<IdCardInfo>> scanIdCard({
    // 身份证url
    @Query("imageUrl") required String imageUrl,
    // 配置(face：正面; back：背面)
    @Query("configure") required String configure,
  });

  ///   ///  银行卡识别  IdCardInfo  POST
  @GET("/remote/aliyun/scanBankcard")
  Future<ApiClientResult<Map<dynamic, dynamic>>> scanBankcard({
    // 银行卡url
    @Query("imageUrl") required String imageUrl,
  });
}
