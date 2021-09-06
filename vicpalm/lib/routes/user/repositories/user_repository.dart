import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/browse_records_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/management_sas_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/my_collection_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/overview_user_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/personal_cert.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/settlement_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/tag_tree_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'user_repository.g.dart';

/// 请求
class UserRepository extends _UserApis {
  /// 构造
  UserRepository() : super(ApiClient());
}

/// 请求
@RestApi()
abstract class UserApis {
  /// 构造
  factory UserApis(Dio dio) = _UserApis;

  /// 用户详情
  @GET("/remote/personal/info/detail")
  Future<ApiClientResult<UserInfoResponseData>> getUserInfo(
    /// 用户 id
    @Query("userId") String userId,
  );

  /// 用户详情
  @GET("/remote/merchant/info/audit")
  Future<ApiClientResult<MerchantInfoResponseData>> getMerchantInfo();

  /// 用户收藏
  @GET("/remote/userCollect/page")
  Future<ApiClientResult<MyCollectionResponseEntity>> getMyCollection([
    // 类型  不传查全部 企业：company，商品：event,资讯：article，动态：news
    @Query("type") String? type,

    //关键词
    @Query("keyword") String? keyword,

    //页码
    @Query("pageIndex") String? pageIndex,

    //页码
    @Query("pageLimit") String? pageLimit,
  ]);

  /// 添加收藏
  @POST("/remote/userCollect/collect")
  Future<ApiClientResult<bool>> addCollection({
    /// 内容code(企业、商品、游记时为编号，资讯、动态则为ID)
    @Query("contentCode") required String contentCode,

    ///类型。(企业：company，商品：event,资讯：article，动态：news，游记：travelNotes，路线：route，门票：scenic，旅居路线：sojourn_route，旅居优房：sojourn_house，旅居平台攻略：sojourn_raiders)
    @Query("type") required String type,
  });

  /// 取消收藏
  @POST("/remote/userCollect/cancelCollect")
  Future<ApiClientResult<bool>> cancelCollection(
    /// 内容code(企业、商品、游记时为编号，资讯、动态则为ID)
    @Query("contentCode") String contentCode,

    ///类型。(企业：company，商品：event,资讯：article，动态：news，游记：travelNotes，路线：route，门票：scenic，旅居路线：sojourn_route，旅居优房：sojourn_house，旅居平台攻略：sojourn_raiders)
    @Query("type") String type,

    ///用户ID
    @Query("_spi") String _spi,
  );

  /// 获取标签树
  @GET("/remote/task/tag/tree")
  Future<ApiClientResult<TagTreeEntity>> getTagTree({
    //根节点编号
    @Query("rootCode") required String rootCode,
    //用户ID  userId
    @Query("userId") required String userId,
  });

  ///获取用户浏览记录
  @GET("/order/browsrecord/getBrowseRecordLists")
  Future<ApiClientResult<BrowseRecordsResponseEntity>> getBrowseRecordLists({
    //用户ID  userId
    @Query("userId") required String userId,
    //分类目录（all：所有 其他分类code和orderEvent中的tagCode一致）  catalog
    @Query("catalog") required String catalog,
    //页码 pageIndex
    @Query("pageIndex") required String pageIndex,
    //页码 pageLimit
    @Query("pageLimit") required String pageLimit,
  });

  /// 清空用户浏览记录
  @POST("/order/browsrecord/clearBrowRecord")
  Future<ApiClientResult> clearBrowRecord({
    // 浏览记录类型 0：全部浏览记录 1：浏览活动页面 2：浏览产品页面
    @Query("recordType") required String recordType,

    //清除用户Id
    @Query("userId") required String userId,
  });

  /// 获取雷达数据
  @GET("/remote/radar/merchant/customer/overview")
  Future<ApiClientResult<OverviewUserResponseEntity>> getOverview({
    @Query("merchantCode") required String merchantCode,
    @Query("userId") String? userId,
  });

  /// 获取人员管理的数据
  @GET("/remote/radar/merchant/getManagementSas")
  Future<ApiClientResult<ManagementSasReponseEntity>> getManagementSas(
      {
      // userId, merchantCode, type
      @Query("merchantCode") required String merchantCode,
      @Query("userId") required String userId,
      @Query("type") required String type});

  /// 获取用户金额
  @GET("/remote/settlement/sum")
  Future<ApiClientResult<SettlementEntity>> getSettlementSum();

  /// 获取认证状态
  @GET("/remote/personal/cert/find")
  Future<ApiClientResult<PersonalCert>> getUserCert(
    @Query("type") String? type,
  );

  /// 上传认证信息
  @POST("/remote/personal/cert/saves")
  Future<ApiClientResult> saveCert({
    // 修改字段  idCard身份证
    @Query("items") String? items,

    // 身份证json{}
    @Query("idCard") String? idCard,

    // 营业执照
    @Query("license") String? license,

    // 营业执照与对公银行卡
    @Query("licenseAndBank") String? licenseAndBank,
  });
}
