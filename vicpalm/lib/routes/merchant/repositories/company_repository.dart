import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_goods_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';

part 'company_repository.g.dart';
/// 请求
class CompanyRepository extends _CompanyApis {
  /// 构造
  CompanyRepository() : super(ApiClient());

///
  void get(){

  }
}

/// 用户模块相关接口
@RestApi()
abstract class CompanyApis {
  /// 构造
  factory CompanyApis(Dio dio) = _CompanyApis;

  /// 获取企业详情
  @GET("/remote/merchant/info")
  Future<ApiClientResult<CompanyInfo>> getCompanyInfo(
      /// 企业代码
      @Query("merchantCode") String merchantCode,
      );

  /// 获取企业配置
  @GET("/remote/biz/merchant/config/value/merchantConfig")
  Future<ApiClientResult<List<CompanyInfoConfig>>> getCompanyConfig(
      /// 企业代码
      @Query("merchantCode") String merchantCode,
      );

  /// 获取企业配置
  @GET("/remote/merchant/status")
  Future<ApiClientResult<CompanyStatus>> getCompanyStatus(
      /// 企业代码
      @Query("merchantCode") String merchantCode,
      );

  /// 动态分类列表
  @GET("/remote/biz/user/merchant/news/published/type/list")
  Future<ApiClientResult<List<CompanyNewsType>>> getCompanyNewsTypeList(
      /// 企业代码
      @Query("merchantCode") String merchantCode,
      @Query("hidden") int hidden,
      );

  /// 动态列表
  @GET("/remote/biz/user/merchant/news/page")
  Future<ApiClientResult<CompanyNews>> getCompanyNewsList(
      /// 企业代码
      @Query("merchantCode") String merchantCode,
      @Query("page") int page,
      @Query("limit") int limit,
      // ignore: avoid_positional_boolean_parameters
      @Query("setMerchant") bool setMerchant,
      @Query("includePlatform") bool includePlatform,
      @Query("scope") String scope,
      );

  /// 企业商品分类列表
  @GET("/order/eventType/getEventTypes")
  Future<ApiClientResult<CompanyGoodsType>> getCompanyGoodsTypeList(
      /// 企业代码
      @Query("merchantCode") String merchantCode,
      );

  /// 企业商品列表
  @GET("/order/fastevent/storeHomePage")
  Future<ApiClientResult<CompanyGoods>> getCompanyGoodsList(
      /// 企业代码
      @Query("storeCode") String merchantCode,
      @Query("page") int page,
      );

  /// 企业关注人数
  @GET("/remote/biz/usermerchantrel/countByMerchantCode")
  Future<ApiClientResult<Map<String,int>>> countByMerchantCode(
      /// 企业代码
      @Query("merchantCode") String merchantCode,
      );


  /// 访问企业
  @GET("/remote/biz/user/merchant/hot")
  Future<ApiClientResult<Map>> merchantHot(
      /// 企业代码
      @Query("merchantCode") String merchantCode,
      );

  /// 查询企业状态(是否在直播)
  @GET("/remote/merchant/status")
  Future<ApiClientResult<Map<String,dynamic>>> merchantStatus(
      /// 企业代码
      @Query("merchantCode") String merchantCode,
      );
}
