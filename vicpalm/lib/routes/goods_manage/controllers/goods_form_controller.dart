import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/category_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/sku_custom_property_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/sku_price_input_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/spec_list_item_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_manage_service.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_publish_service.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_input.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/settle_key.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/freight/feright_ebtity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/freight_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

///
class GoodsFormController extends GetxController
    with GoodsManageService, GoodsPublishService, FreightService {
  /// 构造函数初始化
  GoodsFormController() {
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
    if (needToCheck365AllowPush()) {
      check365AllowPushEvent();
    }
  }

  /// 当前正在发布的商品类型
  EventType eventType = EventType.orginal;

  /// 当前使用场景
  GoodsPublishSceneType sceneType = GoodsPublishSceneType.eventNew;

  /// 是否是虚拟商品
  bool isVirtual = false;

  /// eventCode
  String? editEventCode;

  /// 商品详情
  GetGoodsInfoResponseData? editGoodsInfo;

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 登录控制器
  final _signController = Get.find<SignController>();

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

  /// 输入框（分享优惠价格）
  final discountPriceController = TextEditingController();

  /// 是否支持退款
  final _switchReturnValue = false.obs;

  ///
  bool get switchReturnValue => _switchReturnValue.value;

  set switchReturnValue(bool value) {
    _switchReturnValue(value);
  }

  /// 设置截止时间
  final _deadline = DateTime.utc(DateTime.now().year + 1).obs;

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

  /// 虚拟商品属性 virtual：虚拟商品 deposit：定金商品
  final _virtualProductTypeCode = 'virtual'.obs;

  ///
  String get virtualProductTypeCode => _virtualProductTypeCode.value;

  set virtualProductTypeCode(String value) {
    _virtualProductTypeCode(value);
  }

  /// 输入框（自动核销时间）
  final autoFinishTimeController = TextEditingController();

  /// 是否可以发布智能名片商品
  bool? _allowPublish365;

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

  /// 输入框（违约金）
  final damagePriceSkuController = TextEditingController();

  /// 输入框（参考价）
  final referencePriceSkuController = TextEditingController();

  /// 方法初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 路由跳转
  void navRoute(String key) {
    if (key == "自定义sku") {
      Get.toNamed<dynamic>(GoodsManagePageKeys.shelfGoodsManage);
    } else if (key == "自定义sku编辑") {
      Get.toNamed<dynamic>(GoodsManagePageKeys.goodsFormSkuCustomEdit);
    }
  }

  /// 取消所选物流模板
  void deleteLogisticsTemple() {
    logisticsTempleData = FerightEbtityList();
  }

  /// 是否是商品发布/编辑场景
  bool isEventScene() {
    return GoodsManageConstantsKeys.eventSceneList.contains(sceneType);
  }

  ///需要输入参考价sku
  bool needToInputReferenceSku() {
    return GoodsManageConstantsKeys.eventSceneList.contains(sceneType);
  }

  ///需要输入建议价sku
  bool needToInputSuggestedPriceSku() {
    return sceneType == GoodsPublishSceneType.productNew ||
        sceneType == GoodsPublishSceneType.productEdit;
  }

  ///需要输入重量sku
  bool needToInputWeightSku() {
    if (switchCommodityRoute == "logistice" &&
        logisticsTempleData.id != null &&
        logisticsTempleData.chargeType == 1) {
      return true;
    }
    return false;
  }

  ///需要输入违约金sku
  bool needToInputDamagePriceSku() {
    return virtualProductTypeCode == "deposit" && isVirtual;
  }

  ///需要输入名片商城返利sku
  bool needToInputInrewardSku() {
    //发布商品且是名片商城商品，且不是智能名片企业
    if (isEventScene() &&
        eventType == EventType.inreward &&
        _userController.merchantInfo.merchantType != null &&
        _userController.merchantInfo.merchantType !=
            SettleTypeKeys.personal365) {
      return true;
    }
    return false;
  }

  ///需要输入全民赚佣sku
  bool needToInputRebateSku() {
    //发布商品且是全民赚佣
    if (isEventScene() && eventType == EventType.universalRebate) {
      return true;
    }
    return false;
  }

  /// 师傅需要智能名片发布检查
  bool needToCheck365AllowPush() {
    return isEventScene();
  }

  /// 智能名片发布检查
  Future<bool> check365AllowPushEvent() async {
    if (_signController.isSignIn &&
        _userController.merchantInfo.code != null &&
        _userController.userInfo.merchantType != null) {
      if (_userController.userInfo.merchantType == SettleTypeKeys.personal365) {
        final result =
            await check365AllowPushEventReq(_userController.merchantInfo.code!);
        _allowPublish365 = result;
        if (!result) {
          return false;
        }
      }
    }
    return true;
  }

  /// 商品发布检查sku输入是否合法
  bool checkEventPublishSkuInput(List<Map<String, dynamic>> skuList) {

    return true;
  }

  /// 是否能发布商品
  Future<bool> checkEventAllowPublish(List<Map<String, dynamic>> skuList) async {
    if (needToCheck365AllowPush() && (_allowPublish365 == false ||
        (_allowPublish365 == null && !await check365AllowPushEvent()))) {
      DSToast.show(text: '当前已经超过可以上架的商品，请选择保存草稿箱或者下架其他商品。');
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
      if (autoFinishTimeController.text.isEmpty) {
        DSToast.show(text: '请填写自动核销时间');
        return false;
      }
      int? time = int.tryParse(autoFinishTimeController.text);
      if (time == null) {
        DSToast.show(text: '核销时间必须为数字');
        return false;
      }
      if (time <= 0) {
        DSToast.show(text: '核销时间必须大于0');
        return false;
      }
    }

    if (!checkEventPublishSkuInput(skuList)) {
      return false;
    }

    return true;
  }

  /// 组建sku提交参数
  List<Map<String, dynamic>> getSkuInputParams() {
    List<Map<String, dynamic>> skuList = [];
    if (skuInputList.isNotEmpty) {
      //自定义sku页面填写的sku列表
      for (var item in skuInputList) {
        Map<String, dynamic> itemParams = <String, dynamic>{};
        itemParams["price"] = item.price.text;
        itemParams["stock"] = item.stock.text;
        itemParams["rebateBonus"] = rebateBonusSkuController.text;
        itemParams["bonus"] = item.managerBonus.text;
        itemParams["managerBonus"] = item.managerBonus.text;
        itemParams["suggestedPrice"] = item.suggestedPrice.text;
        itemParams["weight"] = item.weight.text;
        itemParams["referencePrice"] = item.referencePrice.text;
        itemParams["url"] = item.url;
        List<Map<String, String>> listProductSpecs = [];
        for (int i = 0; i < item.productSpecs.length; i++) {
          listProductSpecs.add({
            "specCode": item.productSpecs[i].specCode,
            "value": item.productSpecs[i].value
          });
        }
        itemParams["productSpecs"] = listProductSpecs;
      }
    } else {
      //当前页面填写的sku
      Map<String, dynamic> item = <String, dynamic>{};
      item["price"] = priceSkuController.text;
      item["stock"] = stockSkuController.text;
      item["rebateBonus"] = rebateBonusSkuController.text;
      item["bonus"] = bonusSkuController.text;
      item["managerBonus"] = managerBonusSkuController.text;
      item["suggestedPrice"] = suggestedPriceSkuController.text;
      item["weight"] = weightSkuController.text;
      item["referencePrice"] = referencePriceSkuController.text;
      item["url"] = "";
      item["productSpecs"] = [
        {"specCode": "default", "value": "默认"}
      ];
      skuList.add(item);
    }

    List<Map<String, dynamic>> skuListParams = [];
    for (var item in skuList) {
      if (isEventScene()) {
        Map<String, dynamic> itemParams = <String, dynamic>{};
        itemParams["price"] = Util.getPriceInYuan2Fen(item["price"] as String);
        itemParams["stock"] = item["stock"];
        itemParams["url"] = item["url"];
        itemParams["referencePrice"] =
            Util.getPriceInYuan2Fen(item["referencePrice"] as String);
        itemParams["productSpecs"] = item["productSpecs"];
        if (eventType == EventType.universalRebate) {
          // 全民赚佣参数
          itemParams["bonus"] =
              Util.getPriceInYuan2Fen(item["rebateBonus"] as String);
        } else if (eventType == EventType.inreward) {
          // 名片商城参数
          itemParams["bonus"] = needToInputInrewardSku()
              ? Util.getPriceInYuan2Fen(item["bonus"] as String)
              : "0";
          itemParams["managerBonus"] = needToInputInrewardSku()
              ? Util.getPriceInYuan2Fen(item["managerBonus"] as String)
              : "0";
        }
        // 分享优惠
        if (switchPreferentialValue) {
          itemParams["discountPrice"] =
              Util.getPriceInYuan2Fen(discountPriceController.text);
        }
        // 物流模板相关参数
        if (switchCommodityRoute == "logistice" &&
            logisticsTempleData.id != null) {
          if (logisticsTempleData.chargeType == 1) {
            itemParams["weight"] = Util.getPriceInYuan2Fen(
                item["weight"] as String,
                coefficient: 1000);
          } else if (logisticsTempleData.chargeType == 2) {
            itemParams["weight"] = '1';
          }
        }
        skuListParams.add(itemParams);
      }
    }

    return skuListParams;
  }

  /// 组建提交参数
  Map<String, dynamic> getPublishParams(List<Map<String, dynamic>> skuList,
      {bool draft = false}) {
    final params = <String, dynamic>{};

    ///图片/视频
    final illustrationList = <String>[];
    final longPictureList = <String>[];
    illustrationList.addAll(pictureList);
    //视频放在轮播图片数组最后一个
    if (videoList.isNotEmpty) {
      illustrationList.add(videoList[0]);
    }
    longPictureList.addAll(detailPictureList);
    final fileUrls = <String, dynamic>{};
    fileUrls["illustration"] = illustrationList;
    fileUrls["longPicture"] = longPictureList;

    params["eventFileJson"] = json.encode(fileUrls);
    params["productFileJson"] = json.encode(fileUrls);
    params["title"] = title;
    params["description"] = description;
    params["tagCode"] = tagCode;
    params["tagName"] = tagName;
    if (categoryList.isNotEmpty) {
      params["categoryCodes"] = json.encode(categoryList);
    }
    params["skus"] = json.encode(skuList);
    params["startTime"] =
        DateTime.now().format(format: "yyyy-MM-dd HH:mm").toString() + ":00";
    params["endTime"] =
        deadline.format(format: "yyyy-MM-dd HH:mm").toString() + ":00";
    params["returnAble"] = switchReturnValue;
    params["autoDrawback"] = 1;
    params["productTypeCode"] = switchCommodityRoute;
    params["addressType"] =
        switchCommodityRoute == "service" ? "merchant" : "user";
    params["address"] = address;
    params["lng"] = lng;
    params["lat"] = lat;
    params["numPerUser"] = 0;
    params["storeCode"] = _userController.merchantInfo.code;
    params["draft"] = draft;
    if (switchCommodityRoute == "logistice" &&
        logisticsTempleData.code != null) {
      params["logistictempCode"] = logisticsTempleData.code;
    }
    if (switchCommodityRoute == "service") {
      params["autoFinishTime"] = autoFinishTimeController.text;
    }
    return params;
  }

  /// 商品发布
  Future<void> eventPublish(bool draft) async {
    List<Map<String, dynamic>> skuList = getSkuInputParams();
    if (!await checkEventAllowPublish(skuList)) {
      return;
    }

    /// 发布商品
    final params = getPublishParams(skuList, draft: draft);
    if (eventType == EventType.orginal) {
      newOriginalEvent(params).then((value) {
        if (value) {
          Get.back<dynamic>();
        }
      });
    } else if (eventType == EventType.universalRebate) {
      newRebateEvent(params).then((value) {
        if (value) {
          Get.back<dynamic>();
        }
      });
    } else if (eventType == EventType.inreward) {
      newInternalEvent(params).then((value) {
        if (value) {
          Get.back<dynamic>();
        }
      });
    }
  }

  /// 编辑商品场景获取数据
  Future<void> getEditEventData(String code) async {
    await getGoodsInfo(code).then((value) {
      // 获取物流模板
      if (value != null) {
        editGoodsInfo = value;
        if (value.product != null && value.product!.logistictempCode != null) {
          getFreightDetails(value.product!.logistictempCode!).then((value) {
            logisticsTempleData = value;
          });
        }
      }
    });
  }

  /// 商品详情
  Future<GetGoodsInfoResponseData?> getGoodsInfo(String code) async {
    final goodsInfo = await getGoodsInfoReq(code);
    if (goodsInfo != null) {
      if (goodsInfo.title != null) {
        title = goodsInfo.title!;
      }
      if (goodsInfo.description != null) {
        description = goodsInfo.description!;
      }
      if (goodsInfo.tagName != null) {
        tagName = goodsInfo.tagName!;
      }
      if (goodsInfo.tagCode != null) {
        tagCode = goodsInfo.tagCode!;
      }
      if (goodsInfo.categoryCodes != null &&
          goodsInfo.categoryCodes!.isNotEmpty) {
        categoryList.clear();
        for (var item in goodsInfo.categoryCodes!) {
          CategoryListItemEntity newItem = CategoryListItemEntity();
          newItem.name = item.name;
          newItem.code = item.code;
          newItem.count = item.count;
          categoryList.add(newItem);
        }
      }

      //视频，轮播图，长图
      if (goodsInfo.fileJson != null) {
        final fileJsonMap =
            json.decode(goodsInfo.fileJson!) as Map<String, dynamic>;
        if (fileJsonMap["illustration"] != null) {
          final illustrationList = fileJsonMap["illustration"] as List;
          if (illustrationList.isNotEmpty) {
            for (var item in illustrationList) {
              pictureList.add(item as String);
            }
            if (Util.isVoid(
                illustrationList[illustrationList.length - 1] as String)) {
              videoList
                  .add(illustrationList[illustrationList.length - 1] as String);
              pictureList.removeAt(illustrationList.length - 1);
            }
          }
        }
        if (fileJsonMap["longPicture"] != null) {
          final longPictureList = fileJsonMap["longPicture"] as List;
          for (var item in longPictureList) {
            detailPictureList.add(item as String);
          }
        }
      }

      if (goodsInfo.endTime != null) {
        deadline = DateTime.fromMillisecondsSinceEpoch(goodsInfo.endTime!);
      }
      if (goodsInfo.addressType != null) {
        switchCommodityRoute =
            goodsInfo.addressType == 'merchant' ? 'service' : 'logistice';
      }
      if (goodsInfo.product != null && goodsInfo.product!.returnAble != null) {
        switchReturnValue = goodsInfo.product!.returnAble == 1;
      }
      if (goodsInfo.product != null && goodsInfo.product!.typeCode != null) {
        virtualProductTypeCode = goodsInfo.product!.typeCode!;
      }
      if (goodsInfo.product != null &&
          goodsInfo.product!.autoFinishTime != null) {
        autoFinishTimeController.text =
            goodsInfo.product!.autoFinishTime.toString();
      }

      //sku数组
      skuInputList.clear();
      if (goodsInfo.onshelf != null && goodsInfo.onshelf!.onshelfSkus != null) {
        for (var item in goodsInfo.onshelf!.onshelfSkus!) {
          final skuInputListItem = SkuPriceInputListItem();
          if (item.price != null) {
            skuInputListItem.price.text =
                Util.getPriceInFen2yuan(item.price!.toString(), sample: true);
          }
          if (item.url != null) skuInputListItem.url = item.url!;
          if (item.name != null) skuInputListItem.name = item.name!;
          if (item.properties != null) {
            skuInputListItem.properties = item.properties!;
          }
          skuInputList.add(skuInputListItem);
        }
      }
      bool originalIsNotEmpty = goodsInfo.originalEventProducts != null &&
          goodsInfo.originalEventProducts!.isNotEmpty;
      bool inRewardIsNotEmpty = goodsInfo.inRewardEventProduct != null &&
          goodsInfo.inRewardEventProduct!.isNotEmpty;
      bool rebateIsNotEmpty = goodsInfo.rebateEventProducts != null &&
          goodsInfo.rebateEventProducts!.isNotEmpty;
      bool productSkuIsNotEmpty = goodsInfo.product != null &&
          goodsInfo.product!.skus != null &&
          goodsInfo.product!.skus!.isNotEmpty;
      // referencePrice，discountPrice, bonus，managerBonus
      if (originalIsNotEmpty ||
          inRewardIsNotEmpty ||
          rebateIsNotEmpty ||
          productSkuIsNotEmpty) {
        String referencePrice = "";
        //referencePrice
        if (inRewardIsNotEmpty &&
            goodsInfo.inRewardEventProduct![0].referencePrice != null) {
          referencePrice =
              goodsInfo.inRewardEventProduct![0].referencePrice.toString();
        } else if (originalIsNotEmpty &&
            goodsInfo.originalEventProducts![0].referencePrice != null) {
          referencePrice =
              goodsInfo.originalEventProducts![0].referencePrice.toString();
        } else if (rebateIsNotEmpty &&
            goodsInfo.rebateEventProducts![0].referencePrice != null) {
          referencePrice =
              goodsInfo.rebateEventProducts![0].referencePrice.toString();
        }
        // discountPrice
        if (inRewardIsNotEmpty &&
            goodsInfo.inRewardEventProduct![0].discountPrice != null &&
            goodsInfo.inRewardEventProduct![0].discountPrice! > 0) {
          discountPriceController.text = Util.getPriceInFen2yuan(
              goodsInfo.inRewardEventProduct![0].discountPrice.toString(),
              sample: true);
          switchPreferentialValue = true;
        } else if (originalIsNotEmpty &&
            goodsInfo.originalEventProducts![0].discountPrice != null &&
            goodsInfo.originalEventProducts![0].discountPrice! > 0) {
          discountPriceController.text = Util.getPriceInFen2yuan(
              goodsInfo.originalEventProducts![0].discountPrice.toString(),
              sample: true);
          switchPreferentialValue = true;
        } else if (rebateIsNotEmpty &&
            goodsInfo.rebateEventProducts![0].discountPrice != null &&
            goodsInfo.rebateEventProducts![0].discountPrice! > 0) {
          discountPriceController.text = Util.getPriceInFen2yuan(
              goodsInfo.rebateEventProducts![0].discountPrice.toString(),
              sample: true);
          switchPreferentialValue = true;
        }

        if (eventType == EventType.universalRebate && rebateIsNotEmpty) {
          if (goodsInfo.rebateEventProducts![0].bonus != null) {
            rebateBonusSkuController.text = Util.getPriceInFen2yuan(
                goodsInfo.rebateEventProducts![0].bonus.toString(),
                sample: true);
          }
        }

        // 遍历sku输入框插入数据
        for (int i = 0; i < skuInputList.length; i++) {
          final item = skuInputList[i];
          item.referencePrice.text =
              Util.getPriceInFen2yuan(referencePrice, sample: true);

          if (eventType == EventType.inreward && inRewardIsNotEmpty) {
            if (goodsInfo.inRewardEventProduct![i].bonus != null) {
              item.bonus.text = Util.getPriceInFen2yuan(
                  goodsInfo.inRewardEventProduct![i].bonus.toString(),
                  sample: true);
            }
            if (goodsInfo.inRewardEventProduct![i].managerBonus != null) {
              item.managerBonus.text = Util.getPriceInFen2yuan(
                  goodsInfo.inRewardEventProduct![i].managerBonus.toString(),
                  sample: true);
            }
          }

          if (productSkuIsNotEmpty) {
            final itemProductSku = goodsInfo.product!.skus![i];
            if (itemProductSku.stock != null) {
              item.stock.text = itemProductSku.stock.toString();
            }
            if (itemProductSku.stock != null) {
              item.stock.text = itemProductSku.stock.toString();
            }
            if (itemProductSku.damagePrice != null) {
              item.damagePrice.text = itemProductSku.damagePrice.toString();
            }
            // if (itemProductSku.channelPrice != null) {
            //   item.channelPrice.text = itemProductSku.channelPrice.toString();
            // }
            if (itemProductSku.weight != null) {
              item.weight.text = Util.getPriceInFen2yuan(
                  itemProductSku.weight.toString(),
                  coefficient: 1000,
                  sample: true);
            }
          }
        }
      }
    }

    return goodsInfo;
  }

  /// 物流模板详情
  Future<FerightEbtityList> getFreightDetails(String code) async {
    final freightDetail = await getFreightDetailsService(code: code);
    return freightDetail;
  }

  /// 当前需要输入的sku
  /// 从skuInputList里有对应key值时，sku值从从skuInputList里取，没有对应值时，
  /// skuInputController: skuInputList里有对应的sku输入框的值
  Map<String, dynamic> getNeedToInputSkuMap(
      {SkuPriceInputListItem? skuInputData}) {
    final map = <String, dynamic>{};
    //
    if (needToInputRebateSku()) {
      final rebateBonusMap = <String, dynamic>{
        "name": "全民赚佣金额",
        "placeholderText": "佣金金额",
        "symbol": "¥",
        "skuInputListType": SKUFieldType.line,
        "textEditingController": rebateBonusSkuController,
      };
      map["rebateBonus"] = rebateBonusMap;
    }

    //
    final priceMap = <String, dynamic>{
      "name": "零售价",
      "placeholderText": "输入零售价",
      "symbol": "¥",
      "skuInputListType": SKUFieldType.leftRight,
      "textEditingController": priceSkuController,
    };
    if (skuInputData != null) {
      priceMap["skuInputController"] = skuInputData.price;
    }
    map["price"] = priceMap;

    //
    if (needToInputReferenceSku()) {
      final referenceMap = <String, dynamic>{
        "name": "参考价",
        "placeholderText": "(选填)",
        "symbol": "¥",
        "skuInputListType": SKUFieldType.leftRight,
        "textEditingController": referencePriceSkuController,
      };
      if (skuInputData != null) {
        referenceMap["skuInputController"] = skuInputData.referencePrice;
      }
      map["referencePrice"] = referenceMap;
    }

    //
    final stockMap = <String, dynamic>{
      "name": "库存",
      "placeholderText": "按照实际情况",
      "skuInputListType": SKUFieldType.leftRight,
      "textEditingController": stockSkuController,
    };
    if (skuInputData != null) {
      stockMap["skuInputController"] = skuInputData.stock;
    }
    map["stock"] = stockMap;

    //
    if (needToInputSuggestedPriceSku()) {
      final suggestedPriceMap = <String, dynamic>{
        "name": "建议价",
        "placeholderText": "输入建议价",
        "symbol": "¥",
        "skuInputListType": SKUFieldType.leftRight,
        "textEditingController": suggestedPriceSkuController,
      };
      if (skuInputData != null) {
        suggestedPriceMap["skuInputController"] = skuInputData.suggestedPrice;
      }
      map["suggestedPrice"] = suggestedPriceMap;
    }

    //
    if (needToInputWeightSku()) {
      final weightMap = <String, dynamic>{
        "name": "重量",
        "placeholderText": "份/kg",
        "skuInputListType": SKUFieldType.leftRight,
        "textEditingController": weightSkuController,
      };
      if (skuInputData != null) {
        weightMap["skuInputController"] = skuInputData.weight;
      }
      map["weight"] = weightMap;
    }

    //
    if (needToInputDamagePriceSku()) {
      final damagePriceMap = <String, dynamic>{
        "name": "违约金",
        "placeholderText": "输入违约金",
        "symbol": "¥",
        "skuInputListType": SKUFieldType.leftRight,
        "textEditingController": damagePriceSkuController,
      };
      if (skuInputData != null) {
        damagePriceMap["skuInputController"] = skuInputData.damagePrice;
      }
      map["damagePrice"] = damagePriceMap;
    }

    //
    if (needToInputInrewardSku()) {
      final bonusMap = <String, dynamic>{
        "name": "共享合伙人",
        "placeholderText": "佣金金额(元)",
        "symbol": "¥",
        "skuInputListType": SKUFieldType.topBottom,
        "textEditingController": bonusSkuController,
      };
      if (skuInputData != null) {
        bonusMap["skuInputController"] = skuInputData.bonus;
      }
      map["bonus"] = bonusMap;
    }

    //
    if (needToInputInrewardSku()) {
      final managerBonusMap = <String, dynamic>{
        "name": "事业合伙人",
        "placeholderText": "佣金金额(元)",
        "symbol": "¥",
        "skuInputListType": SKUFieldType.topBottom,
        "textEditingController": managerBonusSkuController,
      };
      if (skuInputData != null) {
        managerBonusMap["skuInputController"] = skuInputData.managerBonus;
      }
      map["managerBonus"] = managerBonusMap;
    }
    return map;
  }
}
