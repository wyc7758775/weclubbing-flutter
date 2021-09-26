import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_tag_code_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/browsing_records/get_min_brows_load_response_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'browsing_records_repository.g.dart';

/// 请求
class BrowsingRecordsRepository extends _BrowsingRecordsApis {
  /// 构造
  BrowsingRecordsRepository() : super(ApiClient());
}

/// 浏览记录相关接口
@RestApi()
abstract class BrowsingRecordsApis {
  ///构造
  factory BrowsingRecordsApis(Dio dio) = _BrowsingRecordsApis;

  /// 获取我的掌胜社区列表-浏览
  @GET("/remote/biz/clerkbrowsingrel/getClerkCommunityList")
  Future<ApiClientResult<List<GetMinBrowsLoadResponseData>>> getMinBrowsLoad({
    /// 第几页
    @Query("index") String? index,

    /// 每页多少条
    @Query("limit") String? limit,

    /// 顺序asc, 倒序desc
    @Query("orderBy") required String orderBy,

    /// 排序方式(time: 时间, name: 名称)
    @Query("orderValue") required String orderValue,

    /// 标签编码
    @Query("tagCode") String? tagCode,

    /// 搜索关键字
    @Query("searchValue") String? searchValue,
  });

  /// 获取合伙人客户列表-访客
  @GET("/remote/radar/clerk/clerkCustomerList")
  Future<ApiClientResult<List<GetMinBrowsLoadResponseData>>>
      getClerkCustomerList({
    /// 商家code
    @Query("merchantCode") required String merchantCode,

    /// 第几页
    @Query("index") required String index,

    /// 分页偏移量
    @Query("limit") required String limit,

    /// 正序asc，倒序desc
    @Query("orderBy") required String orderBy,

    /// 按营业额amount，绑定时间time
    @Query("orderValue") required String orderValue,

    /// 用户id，获取谁的用户就传谁的userId
    @Query("userId") required String userId,

    /// 是否是关注的、重点的用户，重点1，否则0
    @Query("keyPoint") String? keyPoint,

    /// 成为合伙人时间，long类型
    @Query("startDate") String? startDate,

    /// 成为合伙人时间，long类型
    @Query("endDate") String? endDate,

    /// 搜索关键字,搜索名字或者号码，10个字以内
    @Query("searchValue") String? searchValue,
  });
}
