import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_order_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_product_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/self_team/sell_by_self_team_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/business_service.dart';
import 'package:weclubbing_design/widgets/list/list.dart';

/// 我的团队销售列表控制器
class SellBySelfTeamPageController extends GetxController
    with BusinessCardService {
  /// 初始化
  SellBySelfTeamPageController();

  /// 获取商品列表数据
  Future<DSListRequestNetworkResult<BusinessTeamProductListList>>
      getProductList(
    int index,
    int? pageLimit,
  ) async {
    final props = Get.arguments as SellBySelfTeamProps;
    List<BusinessTeamProductListList>? _result;
    try {
      _result = await getProductListBySelfTeam(
        storeCode: props.storeCode,
        userCode: props.userCode,
        pageIndex: index,
        pageLimit: pageLimit ?? 20,
      );
    } catch (error) {
      Logger().debug(
        'getProductList',
        error: error,
      );
    }
    return DSListRequestNetworkResult<BusinessTeamProductListList>(
      data: _result,
      noMore: _result == null || _result.isEmpty,
    );
  }

  ///
  final _isFinish = '1'.obs;

  ///
  String get isFinish => _isFinish.value;

  ///
  set isFinish(String value) {
    _isFinish(value);
  }

  /// 销售列表控制器
  final listController = DSListController<BusinessTeamOrderListList>();

  /// 获取订单列表数据
  Future<DSListRequestNetworkResult<BusinessTeamOrderListList>> getSellList(
    int index,
    int? pageLimit,
  ) async {
    final props = Get.arguments as SellBySelfTeamProps;
    List<BusinessTeamOrderListList>? _result;
    try {
      _result = await getSellListBySelfTeam(
        storeCode: props.storeCode,
        userCode: props.userCode,
        pageIndex: index,
        pageLimit: pageLimit ?? 20,
        isFinish: _isFinish.value,
      );
    } catch (error) {
      Logger().debug(
        'getProductList',
        error: error,
      );
    }
    return DSListRequestNetworkResult<BusinessTeamOrderListList>(
        data: _result, noMore: _result == null || _result.isEmpty);
  }

  /// 切换销售列表的数据
  void switchTag(String index) {
    _isFinish(index);
    listController.refresh();
  }
}
