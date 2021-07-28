import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';

import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';

part 'goods_manage_repository.g.dart';

/// 商品管理接口请求
class GoodsManageRepository extends _GoodsManageApis {
  /// 构造
  GoodsManageRepository() : super(ApiClient());
}

///
@RestApi()
abstract class GoodsManageApis {
  /// 构造
  factory GoodsManageApis(Dio dio) = _GoodsManageApis;

  /// 获取自买商品列表
  @GET("/order/fastevent/storePage")
  Future<ApiClientResult<GoodsManageReponseData>> getStorePage(
    /// 页码
    @Query("pageIndex") int pageIndex,

    /// 每页总数
    @Query("pageLimit") int pageLimit,

    /// 商品状态
    @Query("statuses") String statuses,

    /// 自己的企业Code，但是如果是授权的小伙子的话，就用permissionCode
    @Query("storeCode") String storeCode,

    /// 显示自己的代理产品（有这个就不传sourceType：self_sell）
    @Query("productStoreCode") String productStoreCode,

    /// 是否是草稿箱的商品
    @Query("draft") String draft,
  );
}
