import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/category_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/sku_custom_property_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/sku_price_input_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/spec_list_item_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_manage_service.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_publish_service.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/settle_key.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/freight/feright_ebtity.dart';
import 'package:flutter/cupertino.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

import 'goods_manage_type_select_controller.dart';

///
class GoodsFormController extends GetxController with GoodsManageService, GoodsPublishService {
  /// 构造函数初始化
  GoodsFormController(){
    if (_userController.merchantInfo.tagCode != null &&
        _userController.merchantInfo.tagName != null) {
      tagCode = _userController.merchantInfo.tagCode!;
      tagName = _userController.merchantInfo.tagName!;
    }
    if (_userController.merchantInfo.addr != null &&
        _userController.merchantInfo.lng != null &&
        _userController.merchantInfo.lat != null) {
      address = _userController.merchantInfo.addr!;
      lng = _userController.merchantInfo.lng!;
      lat = _userController.merchantInfo.lat!;
    }
  }

  /// 用户控制器
  final _userController = Get.find<UserController>();
  /// 登录控制器
  final _signController = Get.find<SignController>();
  /// 商品类型选择控制器
  final _goodsTypeSelectController = Get.find<GoodsManageTypeSelectController>();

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

  /// 到店地址
  final _address = "".obs;
  ///
  String get address => _address.value;
  set address(String value) {
    _address(value);
  }

  /// 到店地址经度
  final _lng = 0.0.obs;
  ///
  double get lng => _lng.value;
  set lng(double value) {
    _lng(value);
  }

  /// 到店地址纬度
  final _lat = 0.0.obs;
  ///
  double get lat => _lat.value;
  set lat(double value) {
    _lat(value);
  }

  ///选择的物流模板
  final _logisticsTempleData = FerightEbtityList().obs;
  ///
  FerightEbtityList get logisticsTempleData => _logisticsTempleData.value;
  set logisticsTempleData(FerightEbtityList value) {
    _logisticsTempleData(value);
  }

  /// 是否将已填写sku列表完全展示
  final _showAllSkuList = false.obs;
  ///
  bool get showAllSkuList => _showAllSkuList.value;
  set showAllSkuList(bool value) {
    _showAllSkuList(value);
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

  /// 商品途径 service logistice
  final _switchCommodityRoute = 'service'.obs;

  ///
  String get switchCommodityRoute => _switchCommodityRoute.value;
  set switchCommodityRoute(String value) {
    _switchCommodityRoute(value);
  }

  ///自动核销时间
  final _autoFinishTime = ''.obs;

  ///
  String get autoFinishTime => _autoFinishTime.value;
  set autoFinishTime(String value) {
    _autoFinishTime(value);
  }

  /// 商品途径结合
  Map<String, String> commodityRoutes = {
    'service': '到店商品',
    'logistice': '物流商品'
  };

  /// 已选择的弹框规格类型数组
  final _popSkuSelect = <SpecListItemEntity>[].obs;

  ///
  List<SpecListItemEntity> get popSkuSelect => _popSkuSelect;
  set popSkuSelect(List<SpecListItemEntity> value) {
    _popSkuSelect(value);
  }

  /// 已选中的规格数组
  final _skuPropertyList = <SkuCustomPropertyListItem>[].obs;
  ///
  List<SkuCustomPropertyListItem> get skuPropertyList => _skuPropertyList;
  set skuPropertyList(List<SkuCustomPropertyListItem> value) {
    _skuPropertyList(value);
  }

  /// sku价格输入框组 list
  final _skuInputList = <SkuPriceInputListItem>[].obs;
  ///
  List<SkuPriceInputListItem> get skuInputList => _skuInputList;
  set skuInputList(List<SkuPriceInputListItem> value) {
    _skuInputList(value);
  }

  /// 输入框（价格）
  final priceSkuController = TextEditingController();
  /// 输入框（库存）
  final stockSkuController = TextEditingController();
  /// 输入框（全民赚佣返利）
  final rebateBonusSkuController = TextEditingController();
  /// 输入框（共享合伙人返利）
  final bonusSkuController = TextEditingController();
  /// 输入框（事业合伙人返利）
  final managerBonusSkuController = TextEditingController();
  /// 输入框（建议价）
  final suggestedPriceSkuController = TextEditingController();
  /// 输入框（重量/件数）
  final weightSkuController = TextEditingController();
  /// 输入框（参考价）
  final referencePriceSkuController = TextEditingController();

  /// 方法初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 路由跳转
  void navRoute(String key) {
    Get.toNamed<dynamic>(GoodsManagePageKeys.shelfGoodsManage);
  }

  /// 取消所选物流模板
  void deleteLogisticsTemple() {
    logisticsTempleData = FerightEbtityList();
  }

  ///需要输入重量sku
  bool needToInputWeightSku() {
    if (switchCommodityRoute == "logistice" && logisticsTempleData.id != null
        && logisticsTempleData.chargeType == 1
    ) {
      return true;
    }
    return false;
  }

  ///需要输入名片商城返利sku
  bool needToInputInrewardSku() {
    //发布商品且是名片商城商品，且不是智能名片企业
    if (_goodsTypeSelectController.isEventScene() && _goodsTypeSelectController.eventType == EventType.inreward &&
      _userController.merchantInfo.merchantType != null &&
      _userController.merchantInfo.merchantType !=
      SettleTypeKeys.personal365
    ) {
      return true;
    }
    return false;
  }

  ///需要输入全民赚佣sku
  bool needToInputRebateSku() {
    //发布商品且是全民赚佣
    if (_goodsTypeSelectController.isEventScene() && _goodsTypeSelectController.eventType == EventType.universalRebate) {
      return true;
    }
    return false;
  }

  /// 智能名片发布检查
  Future<bool> check365AllowPushEvent() async {
    if (_signController.isSignIn && _userController.merchantInfo.code != null &&
        _userController.userInfo.merchantType != null) {
      if (_userController.userInfo.merchantType == SettleTypeKeys.personal365) {
        final result = await check365AllowPushEventReq(_userController.merchantInfo.code!);
        if (!result) {
          DSToast.show(text: '当前已经超过可以上架的商品，请选择保存草稿箱或者下架其他商品。');
          return false;
        }
      }
    }
    return true;
  }

  /// 是否能发布
  Future<bool> checkAllowPublish() async {
    if (!await check365AllowPushEvent()) {
      return false;
    }
    if (_userController.merchantInfo.code == null) {
      DSToast.show(text: '未获取到企业信息');
      return false;
    }
    if (tagCode.isEmpty) {
      DSToast.show(text: '未获取到行业分类，请选择');
      return false;
    }
    if (title.isEmpty) {
      DSToast.show(text: '请填写商品标题');
      return false;
    }
    if (title.isNotEmpty && Util.isEmojiCharacter(title)) {
      DSToast.show(text: '商品标题不能包含表情符');
      return false;
    }
    if (description.isNotEmpty && Util.isEmojiCharacter(description)) {
      DSToast.show(text: '内容详情不能包含表情符');
      return false;
    }
    if (pictureList.isEmpty) {
      DSToast.show(text: '请上传商品轮播图');
      return false;
    }
    if (videoList.isNotEmpty && !Util.isVoid(videoList[0])) {
      DSToast.show(text: '商品视频不能为图片');
      return false;
    }
    if (detailPictureList.isEmpty) {
      DSToast.show(text: '请上传商品详情图');
      return false;
    }
    if (switchCommodityRoute.isEmpty) {
      DSToast.show(text: '请选择商品途径');
      return false;
    }

    if (deadline.isBefore(DateTime.now())) {
      DSToast.show(text: '截止时间必须大于当前时间');
      return false;
    }

    if (switchCommodityRoute == 'service') {
      if (autoFinishTime.isEmpty) {
        DSToast.show(text: '请填写自动核销时间');
        return false;
      }
      int? time = int.tryParse(autoFinishTime);
      if (time == null) {
        DSToast.show(text: '核销时间必须为数字');
        return false;
      }
      if (time <= 0) {
        DSToast.show(text: '核销时间必须大于0');
        return false;
      }
    }

    return true;
  }

  /// 组建提交参数
  Map<String, dynamic> getParams() {
    final params = <String, dynamic>{};
    ///图片/视频
    final illustrationList = <String>[];
    final longPictureList = <String>[];
    if (videoList.isNotEmpty) {
      illustrationList.add(videoList[0]);
    }
    illustrationList.addAll(pictureList);
    longPictureList.addAll(detailPictureList);
    final fileUrls = <String, dynamic>{};
    fileUrls["illustration"] = illustrationList;
    fileUrls["longPicture"] = longPictureList;

    ///到店情况
    if (switchCommodityRoute == 'service') {

      // 有物流模板的话，判断包不包邮
      if (logisticsTempleData.code != null) {
        // if (this.receiveAddressRdf) {
        //   var addressData = this.receiveAddressRdf.backAddress();
        //   if (addressData) {
        //     var provinceCode = addressData.provinceCode;
        //     bFreeShipp = this.canFreeShippFromLogistictemp(provinceCode);
        //   }
        // }
      }
    }

    params["eventFileJson"] = json.encode(fileUrls);
    params["productFileJson"] = json.encode(fileUrls);
    params["title"] = title;
    params["description"] = description;
    params["tagCode"] = tagCode;
    params["tagName"] = tagName;
    return params;
  }

  /// 商品发布
  Future<void> eventPublish(int draft) async {
    if (!await checkAllowPublish()) {
      return;
    }


  }
}
