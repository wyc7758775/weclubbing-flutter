import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/industry_constant.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_history_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/services/home_search_service.dart';
import 'package:com_weclubbing_vicpalm/routes/home/services/home_service.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/corporate/corporate_rank_response_entity.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 控制器
class HomeSearchController extends GetxController
    with HomeService, HomeSearchService {
  /// 构造
  HomeSearchController();

  /// 初始化
  @override
  Future<void> onInit() async {
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {}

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

  /// 热门搜索
  final _hotSearchList = <GetHistoryResponseData>[].obs;

  /// 获取热门搜索
  List<GetHistoryResponseData> get hotSearchList => _hotSearchList;

  /// 设置热门搜索
  set hotSearchList(List<GetHistoryResponseData> value) {
    _hotSearchList(value);
  }

  /// 当前城市
  final _city = "".obs;

  ///
  String get city => _city.value;

  ///
  set city(String value) {
    _city(value);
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

  /// 历史记录
  List<String> historyList = <String>[].obs;

  /// 添加历史记录
  void addHistory() {
    if (historyList.contains(keyword)) {
      historyList.remove(keyword);
    }
    historyList.insert(0, keyword);
    saveHistory();
  }

  /// 保存历史记录
  void saveHistory() {
    MMKVStorage().setString("searchKeywordList", json.encode(historyList));
  }

  /// 获取历史记录
  void getHistory() {
    final String str = MMKVStorage().getString("searchKeywordList") ?? "";
    if (str.isNotEmpty) {
      historyList.addAll((json.decode(str) as List<dynamic>)
          .map((dynamic item) => item.toString())
          .toList());
    }
  }

  /// 清空历史记录
  void clearHistory() {
    MMKVStorage().removeValue("searchKeywordList");
    historyList.clear();
  }

  /// 搜索
  void search() {
    addHistory();
  }

  /// 获取搜索关键字
  Future<void> getHistoryLists() async {
    getHistoryList().then((value) {
      if (value != null) {
        hotSearchList = value;
      }
    });
  }

  /// 获取企业列表
  Future<void> getMerchantLists() async {
    getMerchantList(
      skip: 0,
      limit: 5,
      filter: keyword,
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
      keyword: keyword,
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
      searchValue: keyword,
      setMerchant: true,
      hidden: 1,
    );

    if (result != null) {
      if (page == 1) {
        _newsList.clear();
      }
      _newsList.addAll(result.xList ?? []);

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
