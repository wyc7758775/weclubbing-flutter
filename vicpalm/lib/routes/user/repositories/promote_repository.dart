import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/cert_save_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_count_credit_code_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_cert_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_income_count_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_income_page_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_merchant_bank_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_qualification_and_identity_certification_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_settlement_sum_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_manage_all_data_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_promoter_relation_merchant_list_response_entity.dart';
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

  /// ----------
  /// 收益提现
  /// ----------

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

  /// 待收入列表 18376477819
  @GET("/remote/biz/user/income/page/list")
  Future<ApiClientResult<List<GetIncomePageResponseData>>> getIncomePage({
    /// 第一页
    @Query("index") required int index,

    /// 每页多少条
    @Query("limit") required int limit,

    /// 时间类型timeST/timeIT/timeET
    @Query("timeType") String? timeType,

    /// 分润状态(-1待分润/1已分润)
    @Query("status") String? status,

    /// 过滤字符串
    @Query("startTime") String? startTime,

    /// 过滤字符串
    @Query("endTime") String? endTime,
  });

  /// 收入统计 18376477819
  @GET("/remote/biz/user/income/count")
  Future<ApiClientResult<GetIncomeCountResponseData>> getIncomeCount({
    /// 分润状态(-1待分润/1已分润)
    @Query("status") required String status,

    /// 过滤字符串
    @Query("startTime") required String startTime,

    /// 过滤字符串
    @Query("endTime") required String endTime,
  });

  /// 获取用户验证清单 18376477819
  @GET("/remote/personal/cert/list")
  Future<ApiClientResult<List<GetCertListResponseData>>> getCertList();

  /// 统计信用号绑定次数 18376477819
  @GET("/remote/personal/cert/countCreditCode")
  Future<ApiClientResult<GetCountCreditCodeResponseData>> getCountCreditCode({
    /// 统一信用代码
    @Query("creditCode") required String creditCode,
  });

  /// 上传认证信息 18376477819
  @POST("/remote/personal/cert/saves")
  Future<ApiClientResult<CertSaveResponseEntity>> certSave({
    /// 修改字段 /idCard/license/licenseAndBank
    @Query("items") required String items,

    /// 营业执照与对公银行卡
    @Query("licenseAndBank") required String licenseAndBank,
  });

  /// ----------
  /// 推广管理
  /// ----------

  /// 获取我的个人代理信息
  @GET("/remote/biz/user/agent/partner/mine/status")
  Future<ApiClientResult<GetAgentPartnerStatusResponseData>>
      getAgentPartnerStatus();

  /// 获取获取推广人城市列表 测试: userId:99
  @GET("/remote/biz/promoter/relation/user/city/list")
  Future<ApiClientResult<List<GetPromoterRelationCityListResponseData>>>
      getPromoterRelationCityList({
    /// 用户id
    @Query("userId") required String userId,
  });

  /// 获取用户统计信息 测试: userId:99
  @GET("/remote/biz/promoter/relation/user/info")
  Future<ApiClientResult<GetPromoterRelationUserInfoResponseData>>
      getPromoterRelationUserInfo({
    /// 用户id
    @Query("userId") required String userId,
  });

  /// 获取用户推广企业列表 测试: userId:99
  @GET("/remote/biz/promoter/relation/user/tag/list")
  Future<ApiClientResult<List<GetPromoterRelationTagListResponseData>>>
      getPromoterRelationTagList({
    /// 用户id
    @Query("userId") required String userId,
  });

  /// 获取用户已推广的分类 测试: userId:99
  @GET("/remote/biz/promoter/relation/user/merchant/count")
  Future<ApiClientResult> getPromoterRelationMerchantCount({
    /// 用户id
    @Query("userId") required String userId,
  });

  /// 获取用户推广企业列表 测试: userId:99
  @GET("/remote/biz/promoter/relation/user/merchant/list")
  Future<ApiClientResult<List<GetPromoterRelationMerchantListResponseData>>>
      getPromoterRelationMerchantList({
    /// 用户id
    @Query("userId") required String userId,

    /// 跳过多少条
    @Query("skip") required int skip,

    /// 每页多少条
    @Query("limit") required int limit,

    /// 开始时间20190801
    @Query("startDT") String? startDT,

    /// 结束时间20190801
    @Query("endDT") String? endDT,

    /// 城市id
    @Query("merchantCityId") String? merchantCityId,

    /// 行业编码
    @Query("tagCode") String? tagCode,
  });
}
