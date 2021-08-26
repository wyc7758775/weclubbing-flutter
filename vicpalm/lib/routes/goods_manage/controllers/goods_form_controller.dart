import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_manage_service.dart';

///
class GoodsFormController extends GetxController with GoodsManageService {
  /// 构造函数初始化
  GoodsFormController();

  /// 当前商品表单页面的标题 商品新增 - 商品编辑 - 商品复制发布 - 货源新镇 - 货源编辑
  final _formTitle = '商品新增'.obs;

  ///
  String get fromTitle => _formTitle.value;

  set fromTitle(String key) {
    _formTitle(key);
  }

  /// 分享优惠
  final _switchPreferentialValue = true.obs;

  ///
  bool get switchPreferentialValue => _switchPreferentialValue.value;
  set switchPreferentialValue(bool value) {
    _switchPreferentialValue(value);
  }

  /// 是否支持退款
  final _switchReturnValue = false.obs;

  ///
  bool get switchReturnValue => _switchReturnValue.value;
  set switchReturnValue(bool value) {
    _switchReturnValue(value);
  }

  /// 设置截止时间
  final _deadline = DateTime.now().obs;

  ///
  DateTime get deadline => _deadline.value;

  set deadline(DateTime value) {
    _deadline(value);
  }

  /// 商品途径
  final _switchCommodityRoute = 'service'.obs;

  ///
  String get switchCommodityRoute => _switchCommodityRoute.value;
  set switchCommodityRoute(String value) {
    _switchCommodityRoute(value);
  }

  /// 商品途径结合
  Map<String, String> commodityRoutes = {
    'service': '到店商品',
    'logistice': '物流商品'
  };

  /// 方法初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 路由跳转
  void navRoute(String key) {
    Get.toNamed<dynamic>(GoodsManagePageKeys.shelfGoodsManage);
  }
}
