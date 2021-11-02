import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_expire_mine_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/promote_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/10/29 10:15
/// 说明: 过期企业管理控制器
class PromoterOverdueController extends GetxController with PromoteService {
  /// 初始化
  PromoterOverdueController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 过期企业列表
  final _expireMineList = <GetExpireMineResponseDataList>[].obs;

  /// 获取过期企业列表
  List<GetExpireMineResponseDataList> get expireMineList => _expireMineList;

  /// 设置过期企业列表
  set expireMineList(List<GetExpireMineResponseDataList> value) {
    _expireMineList(value);
  }

  /// 获取过期企业管理列表
  Future<DSListRequestNetworkResult<GetExpireMineResponseDataList>>
      getExpireMines(
    int page,
  ) async {
    final int skip = (page - 1) * 20;

    final result = await getExpireMine(skip: skip.toString(), limit: "20");

    if (page == 1) {
      expireMineList.clear();
    }

    expireMineList.addAll(result?.xList ?? []);

    return DSListRequestNetworkResult(
      noMore: (result?.count ?? 0) <= expireMineList.length,
      data: expireMineList,
    );
  }
}
