import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class CardSearchController extends GetxController with CardService {
  /// 初始化
  CardSearchController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 名片列表DSList控制器
  final getMyCardDsListController = DSListController<CardInfoResponseData>();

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
  Future<DSListRequestNetworkResult<CardInfoResponseData>> getMyCardNew(
    int page,
  ) async {
    const int limit = 20;
    final int skip = (page - 1) * limit;

    final result = await getMyCardList(
      tagCode: "",
      orderBy: "time",
      styleType: "",
      role: "",
      skip: skip.toString(),
      limit: limit.toString(),
      level: "",
      keyword: keyword,
      loading: false,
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
