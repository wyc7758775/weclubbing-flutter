import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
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

  /// 方法初始化
  @override
  void onInit() {
    super.onInit();
  }
}
