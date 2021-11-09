import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/industry_constant.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/search_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/services/home_search_service.dart';
import 'package:com_weclubbing_vicpalm/routes/home/services/home_service.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/corporate/corporate_rank_response_entity.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class HomeSearchController extends GetxController
    with HomeService, HomeSearchService {
  /// 构造
  HomeSearchController();

  /// 搜索框控制器
  final _searchController = Get.put(SearchController());

  /// 初始化
  @override
  Future<void> onInit() async {
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {
    getMerchantLists();
  }

  /// 商品列表刷新控制器
  final goodsController = DSListController<HomeProductModel>();

  /// 动态列表刷新控制器
  final newsController = DSListController<CompanyNewsList>();

  /// 筛选下标
  final _filterIndex = 0.obs;

  /// 获取筛选下标
  int get filterIndex => _filterIndex.value;

  /// 设置筛选下标
  set filterIndex(int value) {
    _filterIndex(value);
  }

  /// 搜索内容
  final _keyword = "".obs;

  /// 获取搜索内容
  String get keyword => _keyword.value;

  /// 设置搜索内容
  set keyword(String value) {
    _keyword(value);
  }

  /// 企业列表
  final _merchantList = <CorporateRankResponseEntity>[].obs;

  /// 获取企业列表
  List<CorporateRankResponseEntity> get merchantList => _merchantList;

  /// 设置企业列表
  set merchantList(List<CorporateRankResponseEntity> value) {
    _merchantList(value);
  }

  /// 商品列表
  final _goodsList = <HomeProductModel>[].obs;

  /// 获取商品列表
  List<HomeProductModel> get goodsList => _goodsList;

  /// 设置商品列表
  set goodsList(List<HomeProductModel> value) {
    _goodsList(value);
  }

  /// 动态列表
  final _newsList = <CompanyNewsList>[].obs;

  /// 获取动态列表
  List<CompanyNewsList> get newsList => _newsList;

  /// 设置动态列表
  set newsList(List<CompanyNewsList> value) {
    _newsList(value);
  }

  /// 获取企业列表
  Future<void> getMerchantLists() async {
    getMerchantList(
      skip: 0,
      limit: 5,
      filter: _searchController.keyword.value,
      type: "country",
      tagCode: IndustryConstant.ROOT_TAG,
    ).then((value) {
      if (value != null) {
        _merchantList.clear();
        _merchantList.addAll(value);
      }
    });
  }

  /// 获取商品列表
  Future<DSListRequestNetworkResult<HomeProductModel>> getGoodsLists(
    int page,
  ) async {
    final result = await getGoodsList(
      pageIndex: page.toString(),
      pageLimit: '20',
      keyword: _searchController.keyword.value,
      sortType: "weight",
      sortOrder: "desc",
    );

    if (result != null) {
      if (page == 1) {
        _goodsList.clear();
        _goodsList.addAll(result.xList ?? []);
      }
      return DSListRequestNetworkResult(
        noMore: (result.xList ?? []).isEmpty,
        data: result.xList,
      );
    }

    return DSListRequestNetworkResult(
      noMore: true,
      data: [],
    );
  }

  /// 获取商家动态分页
  Future<DSListRequestNetworkResult<CompanyNewsList>> getMerchantNewsPages(
    int page,
  ) async {
    const limit = 20;

    final result = await getMerchantNewsPage(
      pageIndex: page.toString(),
      pageLimit: limit.toString(),
      searchValue: _searchController.keyword.value,
      setMerchant: true,
      hidden: 1,
    );

    if (result != null) {
      if (page == 1) {
        _newsList.clear();
        _newsList.addAll(result.xList ?? []);
      }

      return DSListRequestNetworkResult(
        noMore: (result.count ?? 0) <= (page * limit),
        data: result.xList,
      );
    }

    return DSListRequestNetworkResult(
      noMore: true,
      data: [],
    );
  }
}
