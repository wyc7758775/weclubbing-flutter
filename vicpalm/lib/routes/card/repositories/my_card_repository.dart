import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_response_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';

part 'my_card_repository.g.dart';

///请求
class MyCardRepository extends _MyCardApis {
  ///构造
  MyCardRepository() : super(ApiClient());
}

///购物车相关接口
@RestApi()
abstract class MyCardApis {
  ///构造
  factory MyCardApis(Dio dio) = _MyCardApis;

  /// 获取我的名片列表
  @GET("/order/biz/user/merchant/clerk/mine/listByFilter")
  Future<ApiClientResult<List<GetMyCardResponseData>>> getMyCardList(
    /// 行业
    @Query("tagCode") String tagCode,

    /// 排序（time按时间排序，hot按热度排序，attention按常用频率排序）
    @Query("orderBy") String orderBy,

    /// 名片模板
    @Query("styleType") String styleType,

    /// 名片角色/职位
    @Query("role") String role,

    /// 分页页码
    @Query("skip") String skip,

    /// 查询条数
    @Query("limit") String limit,

    /// 查询关键字
    @Query("keyword") String keyword,

    /// 过滤条件（旧版app兼容用，五一后删除,理论上跟tagCode的值一样，传tagCode，orderby这些不传）
    @Query("filter") String filter,

    /// 商家级别,merchant为基础，channel为品牌，ultimate为旗舰商家级别,merchant为基础，channel为品牌，ultimate为旗舰
    @Query("level") String level,
  );
}
