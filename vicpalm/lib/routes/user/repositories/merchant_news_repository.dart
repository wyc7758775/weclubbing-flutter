import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_news/convert_image.dart';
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

  /// 获取附带商品列表
  @GET("/order/fastevent/storePage")
  Future<ApiClientResult<GoodsManageReponseData>> getStorePage({
    /// 页码
    @Query("pageIndex") required int pageIndex,

    /// 每页总数
    @Query("pageLimit") required int pageLimit,

    /// 商品状态
    @Query("statuses") required String statuses,

    /// 自己的企业Code，但是如果是授权的小伙子的话，就用permissionCode
    @Query("storeCode") required String storeCode,

    /// 产品状态
    @Query("productStatus") required String productStatus,

    /// 排除名片商城
    @Query("excludedTypeCodes") required String excludedTypeCodes,
  });

  /// 商家动态添加
  @POST("/remote/biz/user/merchant/news/add")
  Future<ApiClientResult<bool>> addNews({
    /// 标签类型
    @Query("type") required String type,

    /// 标签名
    @Query("typeName") required String typeName,

    /// 内容
    @Query("description") required String description,

    /// 是否展示在名片 0 1
    @Query("clerk") required int clerk,

    ///  商家code 或者授权code permissionCode
    @Query("merchantCode") required String merchantCode,

    /// json
    @Query("json") required String json,

    /// 附带的商品列表
    @Query("eventList") String? eventList,

    /// 同步到分店（true/false,默认false）
    @Query("syncToBranch") String? syncToBranch,
  });

  /// 获取转换信息
  @GET("/remote/convert/image/info")
  Future<ApiClientResult<ConvertImage>> convertImageInfo({
    /// 源文件地址
    @Query("srcUri") required String srcUri,
  });

  /// 图片安全检测
  @GET("/remote/aliyun/scanImageFlag")
  Future<ApiClientResult<bool>> scanImageFlag({
    /// 源文件地址
    @Query("imageUrl") required String imageUrl,

    /// 审查等级(1：最高限制; 2：商家上传限制，不检测广告、logo)
    @Query("lv") required String lv,
  });
}
