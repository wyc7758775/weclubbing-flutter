import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/category_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_manage_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

///
class GoodsFormController extends GetxController with GoodsManageService {
  /// 构造函数初始化
  GoodsFormController(){
    if (_userController.merchantInfo.tagCode != null &&
        _userController.merchantInfo.tagName != null) {
      tagCode = _userController.merchantInfo.tagCode!;
      tagName = _userController.merchantInfo.tagName!;
    }
  }

  final _userController = Get.find<UserController>();

  /// 当前商品表单页面的标题 商品新增 - 商品编辑 - 商品复制发布 - 货源新镇 - 货源编辑
  final _formTitle = '商品新增'.obs;

  ///
  String get fromTitle => _formTitle.value;

  set fromTitle(String key) {
    _formTitle(key);
  }

  /// 行业分类code
  final _tagCode = "".obs;

  ///
  String get tagCode => _tagCode.value;

  ///
  set tagCode(String key) {
    _tagCode(key);
  }

  /// 行业分类name
  final _tagName = ''.obs;

  ///
  String get tagName => _tagName.value;

  ///
  set tagName(String key) {
    _tagName(key);
  }

  ///商品分类
  final _categoryList = <CategoryListItemEntity>[].obs;
  ///
  List<CategoryListItemEntity> get categoryList => _categoryList;
  set categoryList(List<CategoryListItemEntity> value) {
    _categoryList(value);
  }

  ///标题
  final _title = ''.obs;

  ///
  String get title => _title.value;

  ///
  set title(String key) {
    _title(key);
  }

  ///描述
  final _description = ''.obs;

  ///
  String get description => _description.value;

  ///
  set description(String key) {
    _description(key);
  }

  ///轮播图
  final _pictureList = <String>[].obs;

  ///
  List<String> get pictureList => _pictureList;

  ///
  set pictureList(List<String> value) {
    _pictureList(value);
  }

  ///视频
  final _videoList = <String>[].obs;

  ///
  List<String> get videoList => _videoList;

  ///
  set videoList(List<String> key) {
    _videoList(key);
  }

  ///详情长图
  final _detailPictureList = <String>[].obs;

  ///
  List<String> get detailPictureList => _detailPictureList;

  ///
  set detailPictureList(List<String> value) {
    _detailPictureList(value);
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
