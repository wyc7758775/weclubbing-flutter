import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_request_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_request_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_recommend_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_video_plaza_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/services/home_service.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class HomeController extends GetxController with HomeService {
  /// 构造
  HomeController();

  /// 首页刷新
  final refreshHomeTabPageCount = 1.obs;

  /// 初始化
  Future<void> init() async {
    await Future.wait([
      getAdvertList(),
      getRecommendMerchantList(),
    ]);
  }

  /// 初始化
  @override
  Future<void> onInit() async {
    super.onInit();
    init();
  }

  /// 刷新首页标签页
  Future<void> refreshHomeTabPage() async {
    await init();
    refreshHomeTabPageCount(refreshHomeTabPageCount.value + 1);
  }

  /// 获取商品列表
  Future<DSListRequestNetworkResult<HomeProductModel>>
      getProductListByPageIndex(int pageIndex) async {
    final _result = await getProductList(
        request:
            GetProductListRequestEntity(pageIndex: pageIndex, pageLimit: 20));
    final _list = _result.data?.xList ?? [];
    return DSListRequestNetworkResult<HomeProductModel>(
      noMore: _list.isEmpty,
      data: _list,
    );
  }

  /// 获取推荐好物列表
  Future<DSListRequestNetworkResult<GetRecommendProductListItem>>
      getRecommendProductListByPageIndex(int pageIndex) async {
    final _result = await getRecommendProductList(pageIndex, 20);
    final _list = _result.data?.xList ?? [];
    return DSListRequestNetworkResult<GetRecommendProductListItem>(
      noMore: _list.isEmpty,
      data: _list,
    );
  }

  /// 获取视频广场列表
  Future<DSListRequestNetworkResult<GetVideoPlazaListItem>>
      getVideoPlazaListByPageIndex(int pageIndex) async {
    final _result = await getVideoPlazaList(pageIndex, 20);
    final _list = _result.data?.xList ?? [];
    return DSListRequestNetworkResult<GetVideoPlazaListItem>(
      noMore: _list.isEmpty,
      data: _list,
    );
  }

  /// 获取直播列表
  Future<DSListRequestNetworkResult<GetChatroomListResponseData>>
      getChatroomListByPageIndex(int pageIndex) async {
    final _result = await getChatroomList(
        request: GetChatroomListRequestEntity(
            skip: (pageIndex - 1) * 20, limit: 20));
    final _list = _result.data ?? [];
    return DSListRequestNetworkResult<GetChatroomListResponseData>(
      noMore: _list.isEmpty,
      data: _list,
    );
  }
}
