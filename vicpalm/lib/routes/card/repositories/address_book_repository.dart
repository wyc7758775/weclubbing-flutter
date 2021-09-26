import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_apply_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_collection_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_tag_code_response_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'address_book_repository.g.dart';

///请求
class AddressBookRepository extends _AddressBookApis {
  ///构造
  AddressBookRepository() : super(ApiClient());
}

///购物车相关接口
@RestApi()
abstract class AddressBookApis {
  ///构造
  factory AddressBookApis(Dio dio) = _AddressBookApis;

  /// 获取交换申请待审核列表
  @GET("/remote/biz/clerkusermerchantrel/getApplyList")
  Future<ApiClientResult<List<GetApplyListResponseData>>> getApplyList({
    /// 第几页
    @Query("index") String? index,

    /// 每页多少条
    @Query("limit") String? limit,

    /// 顺序asc,倒序desc
    @Query("orderBy") required String orderBy,

    /// 排序方式(time: 时间, name: 名称)
    @Query("orderValue") required String orderValue,

    /// 标签编码
    @Query("tagCode") String? tagCode,

    /// 搜索关键字
    @Query("searchValue") String? searchValue,
  });

  /// 获取收藏夹,通讯录中的行业类别
  @GET("/remote/biz/clerkusermerchantrel/getTagCodeByUserId")
  Future<ApiClientResult<List<GetTagCodeResponseData>>> getTagCodeList({
    /// 用户id
    @Query("userId") required String userId,
  });

  /// 获取我的名片收藏列表
  @GET("/remote/biz/clerkusermerchantrel/pageList")
  Future<ApiClientResult<List<GetCollectionListResponseData>>>
      getCollectionList({
    /// 从第x条开始
    @Query("skip") String? skip,

    /// x条/页
    @Query("limit") String? limit,

    /// 排序方式(time: 时间, name: 名称)
    @Query("orderBy") required String orderBy,

    /// 顺序asc, 倒序desc
    @Query("orderByType") required String orderByType,

    /// 经度
    @Query("lng") required double lng,

    /// 纬度
    @Query("lat") required double lat,

    /// 标签编码
    @Query("tagCode") required String tagCode,
  });
}
