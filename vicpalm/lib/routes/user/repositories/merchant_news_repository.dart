import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_news/tag_response.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'merchant_news_repository.g.dart';

///  wzj 2021/9/13 10:54
/// 动态相关接口
class MerchantNewsRepository extends _MerchantNewsApis {
  ///  构造
  MerchantNewsRepository() : super(ApiClient());
}

///
@RestApi()
abstract class MerchantNewsApis {
  ///  构造
  factory MerchantNewsApis(Dio dio) = _MerchantNewsApis;

  ///  获取商家tagCode
  @GET("/remote/biz/user/merchant/tag/list")
  Future<ApiClientResult<List<TagResponse>>> getTagCode({
    /// merchantCode
    @Query("merchantCode") required String merchantCode,
  });

  ///  获取商家动态类型列表
  @GET("/remote/biz/user/merchant/news/type/list")
  Future<ApiClientResult<List<TagResponse>>> getMerchantNewTypeList({
    /// merchantCode
    @Query("merchantCode") required String merchantCode,

    /// merchantCode
    @Query("tagCode") required String tagCode,
  });

  ///  添加自定义类型
  @POST("/remote/biz/user/merchant/news/type/def/add")
  Future<ApiClientResult<TagResponse>> addNewsType({
    /// 类型名称
    @Query("typeName") required String typeName,

    /// 排序
    @Query("sort") required int sort,
  });

  ///  删除自定义类型
  @POST("/remote/biz/user/merchant/news/type/def/del")
  Future<ApiClientResult> delNewsType({
    /// 类型ID
    @Query("id") required String id,
  });

  ///  编辑自定义类型
  @POST("/remote/biz/user/merchant/news/type/def/edit")
  Future<ApiClientResult<TagResponse>> editNewsType({
    /// 类型ID
    @Query("id") required String id,

    /// 类型名称
    @Query("typeName") required String typeName,

    /// 排序
    @Query("sort") required int sort,
  });
}
