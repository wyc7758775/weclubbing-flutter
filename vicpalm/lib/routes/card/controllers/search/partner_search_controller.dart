import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/industry_constant.dart';
import 'package:com_weclubbing_vicpalm/routes/home/services/home_search_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/corporate/corporate_rank_response_entity.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class PartnerSearchController extends GetxController with HomeSearchService {
  /// 初始化
  PartnerSearchController();

  ///
  final refreshController = DSListController<CorporateRankResponseEntity>();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 搜索内容
  final _keyword = "".obs;

  /// 获取搜索内容
  String get keyword => _keyword.value;

  /// 设置搜索内容
  set keyword(String value) {
    _keyword(value);
  }

  /// 获取名片列表
  Future<DSListRequestNetworkResult<CorporateRankResponseEntity>>
      getMerchantListResult(
    int page,
  ) async {
    const int limit = 20;
    final int skip = (page - 1) * limit;

    final result = await getMerchantList(
      skip: skip,
      limit: limit,
      filter: keyword,
      type: "country",
      orderBy: "distance",
      banMerchantType: "365store",
      showLoading: false,
    );

    if (result != null) {
      return DSListRequestNetworkResult(
        noMore: result.isEmpty,
        data: result,
      );
    }

    return DSListRequestNetworkResult(
      noMore: true,
      data: [],
    );
  }
}
