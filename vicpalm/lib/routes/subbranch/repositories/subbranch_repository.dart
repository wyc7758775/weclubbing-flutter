import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/member_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'subbranch_repository.g.dart';

///请求
class SubbranchRepository extends _SubbranchApis {
  ///构造
  SubbranchRepository() : super(ApiClient());
}

///获取合伙人相关接口
@RestApi()
abstract class SubbranchApis {
  ///构造
  factory SubbranchApis(Dio dio) = _SubbranchApis;

  /// 获取合伙人列表
  @GET("/remote/radar/merchant/branchesList")
  Future<ApiClientResult<SubbranchListEntity>> searchSubbranchRepository(

    ///商家code
      @Query("merchantCode") String merchantCode,
      /// 第几页
      @Query("index") String index,
      /// 分页偏移量
      @Query("limit") String limit,
      /// 正序asc，倒序desc
      @Query("orderBy") String orderBy,
      /// 按订单量orderCount，按营业额amount，按带来收益storeIncome，客户量userCount
      @Query("orderValue") String orderValue,
      /// 搜索关键字,搜索名字，10个字以内
      @Query("searchValue") String searchValue,
);

  /// 获取合伙人列表
  @GET("/remote/radar/merchant/branchesList")
  Future<ApiClientResult<SubbranchListEntity>> getSubbranchWithTimeRepository(

      ///商家code
      @Query("merchantCode") String merchantCode,
      /// 第几页
      @Query("index") String index,
      /// 分页偏移量
      @Query("limit") String limit,
      /// 正序asc，倒序desc
      @Query("orderBy") String orderBy,
      /// 按订单量orderCount，按营业额amount，按带来收益storeIncome，客户量userCount
      @Query("orderValue") String orderValue,
      /// 入驻时间，long类型
      @Query("startTime") int startTime,
      /// 入驻时间，long类型
      @Query("endTime") int endTime,

      );




}
