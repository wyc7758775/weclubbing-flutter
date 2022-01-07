import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/helpers/goods_manage_util.dart';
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

  /// eventCode或者productCode
  String? editCode;

  /// 商品详情
  GetGoodsInfoResponseData? editGoodsInfo;

  /// 货源详情
  GoodsSourceEntity? editProductInfo;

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
  final pictureList = <String>[].obs;

  ///视频
  final videoList = <String>[].obs;

  ///详情长图
  final detailPictureList = <String>[].obs;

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
  final _switchPreferentialValue = false.obs;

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

  /// 是否私密货源
  final _switchSecretlySource = false.obs;

  ///
  bool get switchSecretlySource => _switchSecretlySource.value;
  set switchSecretlySource(bool value) {
    _switchSecretlySource(value);
  }

  /// 是否锁定零售价
  final _switchLockPriceSku= false.obs;

  ///
  bool get switchLockPriceSku => _switchLockPriceSku.value;
  set switchLockPriceSku(bool value) {
    _switchLockPriceSku(value);
  }

  /// 是否锁定分佣金额
  final _switchLockInrewardSku = false.obs;

  ///
  bool get switchLockInrewardSku => _switchLockInrewardSku.value;
  set switchLockInrewardSku(bool value) {
    _switchLockInrewardSku(value);
  }

  /// 是否允许一键代理
  final _switchAutoAgent = false.obs;

  ///
  bool get switchAutoAgent => _switchAutoAgent.value;
  set switchAutoAgent(bool value) {
    _switchAutoAgent(value);
  }

  /// 设置截止时间
  final _deadline = DateTime.utc(DateTime.now().year + 2).obs;

  ///
  DateTime get deadline => _deadline.value;

  set deadline(DateTime value) {
    _deadline(value);
  }

  /// 商品途径 service logistics
  final _switchCommodityRoute = 'service'.obs;

  ///
  String get switchCommodityRoute => _switchCommodityRoute.value;

  set switchCommodityRoute(String value) {
    _switchCommodityRoute(value);
  }

  /// 货源类型： agent（代理） self_sell（自卖，现在发都是代理货源，基本不会有自卖类型） hide（）
  final _sourceType = 'agent'.obs;

  ///
  String get sourceType => _sourceType.value;

  set sourceType(String value) {
    _sourceType(value);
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
    'logistics': '物流商品'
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
  void navRouteEditSkuProperty() {
    Get.toNamed<dynamic>(GoodsManagePageKeys.shelfGoodsManage);
  }

  /// 取消所选物流模板
  void deleteLogisticsTemple() {
    logisticsTempleData = FerightEbtityList();
  }

  /// 是否能编辑（增删）sku，
  bool canEditSkuProperty() {
    return !(GoodsManageConstantsKeys.editSceneList.contains(sceneType) ||
        sceneType == GoodsPublishSceneType.productEventNew);
  }

  /// 是否能编辑配送途径
  bool canEditProductTypeCode() {
    if (isEventOrProductEditScene()) {
      return false;
    }
    if (sceneType == GoodsPublishSceneType.productEventNew) {
      //不是自己发布的货源不能改
      if (_signController.isSignIn &&
          _userController.userInfo.id == editProductInfo?.store?.userId) {
        return true;
      }
      return false;
    }
    return true;
  }

  /// 是否是编辑场景，
  bool isEventOrProductEditScene() {
    return GoodsManageConstantsKeys.editSceneList.contains(sceneType);
  }

  /// 是否是商品发布/编辑场景
  bool isEventScene() {
    return GoodsManageConstantsKeys.eventSceneList.contains(sceneType);
  }

  /// 是否是货源发布/编辑场景
  bool isProductScene() {
    return GoodsManageConstantsKeys.productSceneList.contains(sceneType);
  }

  ///需要输入参考价sku
  bool needToInputReferenceSku() {
    return GoodsManageConstantsKeys.eventSceneList.contains(sceneType);
  }

  ///需要显示建议价sku
  bool showSuggestedPriceSku() {
    bool isScene = isProductScene() ||
        sceneType == GoodsPublishSceneType.eventEdit ||
        sceneType == GoodsPublishSceneType.productEventNew;
    return isScene && sourceType == "agent";
  }

  ///需要输入建议价sku
  bool needToInputSuggestedPriceSku() {
    return isProductScene() && sourceType == "agent";
  }

  ///需要输入重量sku
  bool needToInputWeightSku() {
    bool isWeightScene = false;
    if (sceneType == GoodsPublishSceneType.eventNew ||
        (sceneType == GoodsPublishSceneType.eventEdit &&
            !isAgentProduct()) ||
        sceneType == GoodsPublishSceneType.productNew ||
        sceneType == GoodsPublishSceneType.productEdit) {
      isWeightScene = true;
    }
    if (switchCommodityRoute == "logistics" &&
        logisticsTempleData.id != null &&
        logisticsTempleData.chargeType == 1 && isWeightScene) {
      return true;
    }
    return false;
  }

  ///需要输入违约金sku
  bool needToInputDamagePriceSku() {
    return switchReturnValue && virtualProductTypeCode == "deposit" && isVirtual;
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

    //发布货源且打开锁定分佣
    if (isShowLockInreward() && switchLockInrewardSku) {
      return true;
    }
    return false;
  }

  ///需要输入库存sku
  bool needToInputStockSku() {
    //代理商品无法输入
    return !isAgentProduct();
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

  /// 是否显示锁定分佣
  bool isShowLockInreward() {
    return isProductScene() &&
        _userController.userInfo.merchantType == SettleTypeKeys.mainStore;
  }

  /// 是否是代理货源，判断货源merchantCode和自己店的merchantCode是否相同
  bool isAgentProduct() {
    if (sceneType == GoodsPublishSceneType.productEventNew) {
      if (editProductInfo != null && editProductInfo!.storeCode != _userController.userInfo.merchantCode) {
        return true;
      }
    }else if (sceneType == GoodsPublishSceneType.eventEdit) {
      if (editGoodsInfo != null && editGoodsInfo!.product?.storeCode != _userController.userInfo.merchantCode) {
        return true;
      }
    }

    return false;
  }

  /// 货源发布商品，是否锁定零售价
  bool productEventNewIsLockPrice() {
    if (isLockInreward()) {
      //看是否锁定分佣
      return true;
    } else {
      //看是否锁定零售价，并且是发代理商品
      int? isLockSku = 0;
      if (sceneType == GoodsPublishSceneType.productEventNew) {
        isLockSku = editProductInfo?.isLockSku;
      } else if (sceneType == GoodsPublishSceneType.eventEdit) {
        isLockSku = editGoodsInfo?.product?.isLockSku;
      }
      return isAgentProduct() && isLockSku == 1;
    }
  }

  /// 货源发布商品，是否锁定分佣金额
  bool isLockInreward() {
    if (eventType != EventType.inreward) {
      return false;
    }
    int? isLockInrewardBonus = 0;
    if (sceneType == GoodsPublishSceneType.productEventNew) {
      isLockInrewardBonus = editProductInfo?.isLockInrewardBonus;
    } else if (sceneType == GoodsPublishSceneType.eventEdit) {
      isLockInrewardBonus = editGoodsInfo?.product?.isLockInrewardBonus;
    }
    return isAgentProduct() &&
        isLockInrewardBonus == 1 &&
        _userController.userInfo.merchantType == SettleTypeKeys.branchStore;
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
          newItem.code = item.typeCode;
          categoryList.add(newItem);
        }
      }

      //视频，轮播图，长图
      resetMediaUrl(goodsInfo.fileJson);

      if (goodsInfo.endTime != null) {
        deadline = DateTime.fromMillisecondsSinceEpoch(goodsInfo.endTime!);
      }
      if (goodsInfo.addressType != null) {
        switchCommodityRoute =
            goodsInfo.addressType == 'merchant' ? 'service' : 'logistics';
      }
      if (goodsInfo.product != null && goodsInfo.product!.returnAble != null) {
        switchReturnValue = goodsInfo.product!.returnAble == 1;
      }
      if (goodsInfo.product != null && goodsInfo.product!.typeCode != null) {
        virtualProductTypeCode = goodsInfo.product!.typeCode!;
      }
      if (goodsInfo.product?.sourceType != null) {
        sourceType = goodsInfo.product!.sourceType!;
      }
      if (goodsInfo.product != null &&
          goodsInfo.product!.autoFinishTime != null) {
        autoFinishTimeController.text =
            goodsInfo.product!.autoFinishTime.toString();
      }
      if (goodsInfo.product != null && goodsInfo.product!.isLockSku != null) {
        switchLockPriceSku = goodsInfo.product!.isLockSku == 1;
      }
      if (goodsInfo.product != null && goodsInfo.product!.isLockInrewardBonus != null) {
        switchLockInrewardSku = goodsInfo.product!.isLockInrewardBonus == 1;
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
            if (itemProductSku.damagePrice != null) {
              item.damagePrice.text = Util.getPriceInFen2yuan(
                  itemProductSku.damagePrice.toString(),
                  sample: true);
            }
            if (itemProductSku.weight != null) {
              item.weight.text = Util.getPriceInFen2yuan(
                  itemProductSku.weight.toString(),
                  coefficient: 1000,
                  sample: true);
            }
            if (itemProductSku.price != null) {
              item.channelPrice =
                  Util.getPriceInFen2yuan(itemProductSku.price!.toString(), sample: true);
            }
          }
        }
      }
    }

    return goodsInfo;
  }

  /// 货源详情
  Future<GoodsSourceEntity?> getProductInfo(String code) async {
    final productInfo = await getProductInfoReq(code);
    if (productInfo != null) {
      if (productInfo.name != null) {
        title = productInfo.name!;
      }
      if (productInfo.description != null) {
        description = productInfo.description!;
      }
      if (productInfo.tagName != null) {
        tagName = productInfo.tagName!;
      }
      if (productInfo.tagCode != null) {
        tagCode = productInfo.tagCode!;
      }
      if (productInfo.categoryCodes != null &&
          productInfo.categoryCodes!.isNotEmpty) {
        categoryList.clear();
        for (var item in productInfo.categoryCodes!) {
          CategoryListItemEntity newItem = CategoryListItemEntity();
          newItem.name = item.name;
          newItem.code = item.typeCode;
          categoryList.add(newItem);
        }
      }

      //视频，轮播图，长图
      resetMediaUrl(productInfo.fileJson);

      if (productInfo.typeCode != null) {
        switchCommodityRoute = productInfo.typeCode!;
        virtualProductTypeCode = productInfo.typeCode!;
      }
      if (productInfo.hidden != null) {
        switchSecretlySource = productInfo.hidden == 1;
      }
      if (productInfo.isLockSku != null) {
        switchLockPriceSku = productInfo.isLockSku == 1;
      }
      if (productInfo.isLockInrewardBonus != null) {
        switchLockInrewardSku = productInfo.isLockInrewardBonus == 1;
      }
      if (productInfo.autoAgent != null) {
        switchAutoAgent = productInfo.autoAgent == 1;
      }
      if (productInfo.returnAble != null) {
        switchReturnValue = productInfo.returnAble == 1;
      }
      if (productInfo.autoFinishTime != null) {
        autoFinishTimeController.text =
            productInfo.autoFinishTime.toString();
      }
      if (productInfo.sourceType != null) {
        sourceType = productInfo.sourceType!;
      }

      //sku数组
      skuInputList.clear();
      if (productInfo.skus != null) {
        for (var item in productInfo.skus!) {
          final skuInputListItem = SkuPriceInputListItem();
          if (item.url != null) skuInputListItem.url = item.url!;
          if (item.name != null) skuInputListItem.name = item.name!;
          if (item.stock != null) skuInputListItem.stock.text = item.stock.toString();
          if (item.properties != null) {
            skuInputListItem.properties = item.properties!;
          }
          if (item.price != null) {
            if (sceneType == GoodsPublishSceneType.productEventNew && item.suggestedPrice != null) {
              skuInputListItem.price.text =
                  Util.getPriceInFen2yuan(item.suggestedPrice!.toString(), sample: true);
            }else {
              skuInputListItem.price.text =
                  Util.getPriceInFen2yuan(item.price!.toString(), sample: true);
            }
          }
          if (item.sharePartnerBonus != null) {
            skuInputListItem.bonus.text =
              Util.getPriceInFen2yuan(item.sharePartnerBonus!.toString(), sample: true);
          }
          if (item.causePartnerBonus != null) {
            skuInputListItem.managerBonus.text =
              Util.getPriceInFen2yuan(item.causePartnerBonus!.toString(), sample: true);
          }
          if (item.suggestedPrice != null) {
            skuInputListItem.suggestedPrice.text =
              Util.getPriceInFen2yuan(item.suggestedPrice!.toString(), sample: true);
          }
          if (item.damagePrice != null) {
            skuInputListItem.damagePrice.text =
                Util.getPriceInFen2yuan(item.damagePrice!.toString(), sample: true);
          }
          if (item.weight != null) {
            skuInputListItem.weight.text =
                Util.getPriceInFen2yuan(item.weight!.toString(), coefficient: 1000, sample: true);
          }
          if (item.price != null) {
            skuInputListItem.channelPrice =
                Util.getPriceInFen2yuan(item.price!.toString(), sample: true);
          }
          skuInputList.add(skuInputListItem);
        }
      }
    }

    return productInfo;
  }
  /// 编辑货源场景获取数据
  Future<void> getEditProductData(String code) async {
    await getProductInfo(code).then((value) {
      // 获取物流模板
      if (value != null) {
        editProductInfo = value;
        if (value.logistictempCode != null) {
          getFreightDetails(value.logistictempCode!).then((value) {
            logisticsTempleData = value;
          });
        }
      }
    });
  }

  /// 重置 视频，轮播图，长图
  void resetMediaUrl(String? fileJson) {
    if (fileJson != null && fileJson.isNotEmpty) {
      pictureList.clear();
      videoList.clear();
      detailPictureList.clear();
      final fileJsonMap =
      json.decode(fileJson) as Map<String, dynamic>;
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
    String priceStr = isEventScene() ? "零售价" : "出厂价";
    final priceMap = <String, dynamic>{
      "name": priceStr,
      "placeholderText": "输入$priceStr",
      "symbol": "¥",
      "skuInputListType": SKUFieldType.leftRight,
      "textEditingController": priceSkuController,
      "isLock": productEventNewIsLockPrice(),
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
    if (needToInputStockSku()) {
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
    }

    //
    if (needToInputSuggestedPriceSku() || showSuggestedPriceSku()) {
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
      if (!needToInputSuggestedPriceSku()) {
        //只展示，不能输入
        suggestedPriceMap["onlyShow"] = true;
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
        "isLock": isLockInreward(),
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
        "isLock": isLockInreward(),
      };
      if (skuInputData != null) {
        managerBonusMap["skuInputController"] = skuInputData.managerBonus;
      }
      map["managerBonus"] = managerBonusMap;
    }
    return map;
  }

  ///***********发布及检查发布参数相关方法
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

  /// 获取当前skuItem收益
  double getSkuListItemEarnings(Map<String, String> skuItem) {
    // 先转化为分，消除小数点后再算

    // 收益
    double earnings = 0;
    //零售价
    String price = skuItem.containsKey("price") ? skuItem["price"]! : "";
    if (price.isNotEmpty && double.tryParse(price) != null) {
      earnings += double.parse(price) * 100;
    }

    if (needToInputRebateSku()) {
      String rebateBonus = skuItem.containsKey("rebateBonus") ? skuItem["rebateBonus"]! : "";
      if (rebateBonus.isNotEmpty && double.tryParse(rebateBonus) != null) {
        earnings -= double.parse(rebateBonus) * 100;
      }
    }

    if (needToInputInrewardSku()) {
      String bonus = skuItem.containsKey("bonus") ? skuItem["bonus"]! : "";
      if (bonus.isNotEmpty && double.tryParse(bonus) != null) {
        earnings -= double.parse(bonus) * 100;
      }

      String managerBonus = skuItem.containsKey("managerBonus") ? skuItem["managerBonus"]! : "";
      if (managerBonus.isNotEmpty && double.tryParse(managerBonus) != null) {
        earnings -= double.parse(managerBonus) * 100;
      }
    }

    String discountPrice = skuItem.containsKey("discountPrice") ? skuItem["discountPrice"]! : "";
    if (discountPrice.isNotEmpty && double.tryParse(discountPrice) != null) {
      earnings -= double.parse(discountPrice) * 100;
    }

    return earnings / 100;
  }

  /// 发布检查sku输入是否合法，单位元
  bool checkPublishSkuInput(List<Map<String, String>> skuList) {
    if (skuList.isEmpty) {
      return false;
    }
    for (var map in skuList) {
      //检查零售价
      String price = map.containsKey("price") ? map["price"]! : "";
      if (price.isEmpty) {
        String priceName = isEventScene() ? "零售价" : "出厂价";
        DSToast.show(text: "请填写$priceName");
        return false;
      }else if (!GoodsManageUtil.checkAmount(price)) {
        return false;
      }

      //检查库存
      if (needToInputStockSku()) {
        String stock = map.containsKey("stock") ? map["stock"]! : "";
        if (stock.isEmpty) {
          DSToast.show(text: "请填写库存数量");
          return false;
        }else if (!GoodsManageUtil.checkStock(stock)) {
          return false;
        }
      }

      if (needToInputRebateSku()) {
        String rebateBonus = map.containsKey("rebateBonus") ? map["rebateBonus"]! : "";
        if (rebateBonus.isEmpty) {
          DSToast.show(text: "佣金金额未填写");
          return false;
        }else if (!GoodsManageUtil.checkAmount(rebateBonus)) {
          return false;
        }
      }

      if (needToInputInrewardSku()) {
        String bonus = map.containsKey("bonus") ? map["bonus"] as String : "";
        String managerBonus = map.containsKey("managerBonus") ? map["managerBonus"]! : "";
        if (bonus.isEmpty || managerBonus.isEmpty) {
          DSToast.show(text: "合伙人佣金金额未填写");
          return false;
        }else if (!GoodsManageUtil.checkAmount(bonus) || !GoodsManageUtil.checkAmount(managerBonus)) {
          return false;
        }
      }

      if (needToInputWeightSku()) {
        String weight = map.containsKey("weight") ? map["weight"]! : "";
        if (weight.isEmpty) {
          DSToast.show(text: "请填写重量");
          return false;
        }else if (!GoodsManageUtil.checkWeight(weight)) {
          return false;
        }
      }

      if (map.containsKey("discountPrice")) {
        String discountPrice = map["discountPrice"]!;
        if (discountPrice.isEmpty) {
          DSToast.show(text: "请填写优惠金额");
          return false;
        }else if (!GoodsManageUtil.checkAmount(discountPrice)) {
          return false;
        }
      }

      if (needToInputDamagePriceSku()) {
        String damagePrice = map.containsKey("damagePrice") ? map["damagePrice"]! : "";
        if (damagePrice.isEmpty) {
          DSToast.show(text: "请填写违约金");
          return false;
        }else if (!GoodsManageUtil.checkAmount(damagePrice)) {
          return false;
        }
        if (double.tryParse(damagePrice) != null &&
            double.tryParse(price) != null) {
          double dDamagePrice = double.parse(damagePrice);
          double dPrice = double.parse(price);
          if (dDamagePrice > dPrice) {
            DSToast.show(text: "违约金不能超过零售价");
            return false;
          }
        }
      }

      // 非必填项，参考价
      if (needToInputReferenceSku()) {
        String referencePrice = map.containsKey("referencePrice") ? map["referencePrice"]! : "";
        if (referencePrice.isNotEmpty && !GoodsManageUtil.checkAmount(referencePrice)) {
          return false;
        }
      }

      // 非必填项，建议价
      if (needToInputSuggestedPriceSku()) {
        String suggestedPrice = map.containsKey("suggestedPrice") ? map["suggestedPrice"]! : "";
        if (suggestedPrice.isNotEmpty && !GoodsManageUtil.checkAmount(suggestedPrice)) {
          return false;
        }
      }

      // 收益是否大于0
      double earnings = getSkuListItemEarnings(map);
      if (!(earnings > 0)) {
        DSToast.show(text: "收益必须大于0");
        return false;
      }
    }
    return true;
  }

  /// 是否能发布商品，货源
  Future<bool> checkAllowPublish() async {
    if (needToCheck365AllowPush() && (_allowPublish365 == false ||
        (_allowPublish365 == null && !await check365AllowPushEvent()))) {
      DSToast.show(text: '当前已经超过可以上架的商品，请选择保存草稿箱或者下架其他商品。');
      return false;
    }
    String typeStr = isEventScene() ? "商品" : "货源";
    if (_userController.merchantInfo.code == null) {
      DSToast.show(text: '未获取到企业信息');
      return false;
    }
    if (tagCode.isEmpty) {
      DSToast.show(text: '未获取到行业分类，请选择');
      return false;
    }
    if (title.isEmpty) {
      DSToast.show(text: '请填写$typeStr标题');
      return false;
    }
    if (title.isNotEmpty && Util.isEmojiCharacter(title)) {
      DSToast.show(text: '$typeStr标题不能包含表情符');
      return false;
    }
    if (description.isNotEmpty && Util.isEmojiCharacter(description)) {
      DSToast.show(text: '内容详情不能包含表情符');
      return false;
    }
    if (pictureList.isEmpty) {
      DSToast.show(text: '请上传$typeStr轮播图');
      return false;
    }
    if (videoList.isNotEmpty && !Util.isVoid(videoList[0])) {
      DSToast.show(text: '视频不能为图片');
      return false;
    }
    if (detailPictureList.isEmpty) {
      DSToast.show(text: '请上传详情图');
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

    if (!isVirtual && switchCommodityRoute == 'service') {
      String timeDescription = "自动核销时间";
      if (autoFinishTimeController.text.isEmpty) {
        DSToast.show(text: '请填写$timeDescription');
        return false;
      }
      int? time = int.tryParse(autoFinishTimeController.text);
      if (time == null) {
        DSToast.show(text: '$timeDescription必须为数字');
        return false;
      }
      if (time <= 0) {
        DSToast.show(text: '$timeDescription必须大于0');
        return false;
      }
    }

    List<Map<String, String>> skuList = [];
    if (skuInputList.isNotEmpty) {
      //自定义sku页面填写的sku列表
      for (var item in skuInputList) {
        Map<String, String> itemParams = <String, String>{};
        itemParams["price"] = item.price.text;
        itemParams["stock"] = item.stock.text;
        itemParams["rebateBonus"] = rebateBonusSkuController.text;
        itemParams["bonus"] = item.bonus.text;
        itemParams["managerBonus"] = item.managerBonus.text;
        itemParams["weight"] = item.weight.text;
        itemParams["damagePrice"] = item.damagePrice.text;
        itemParams["referencePrice"] = item.referencePrice.text;
        itemParams["suggestedPrice"] = item.suggestedPrice.text;
        if (switchPreferentialValue) {
          itemParams["discountPrice"] = discountPriceController.text;
        }
        skuList.add(itemParams);
      }
    } else {
      //当前页面填写的sku
      Map<String, String> item = <String, String>{};
      item["price"] = priceSkuController.text;
      item["stock"] = stockSkuController.text;
      item["rebateBonus"] = rebateBonusSkuController.text;
      item["bonus"] = bonusSkuController.text;
      item["managerBonus"] = managerBonusSkuController.text;
      item["weight"] = weightSkuController.text;
      item["damagePrice"] = damagePriceSkuController.text;
      item["referencePrice"] = referencePriceSkuController.text;
      item["suggestedPrice"] = suggestedPriceSkuController.text;
      if (switchPreferentialValue) {
        item["discountPrice"] = discountPriceController.text;
      }
      skuList.add(item);
    }
    if (!checkPublishSkuInput(skuList)) {
      return false;
    }

    return true;
  }

  /// 组建已填写的sku数据
  List<Map<String, dynamic>> getSkuInputMap() {
    List<Map<String, dynamic>> skuList = [];
    if (skuInputList.isNotEmpty) {
      //自定义sku页面填写的sku列表
      for (var item in skuInputList) {
        Map<String, dynamic> itemParams = <String, dynamic>{};
        itemParams["price"] = item.price.text;
        itemParams["stock"] = item.stock.text;
        itemParams["rebateBonus"] = rebateBonusSkuController.text;
        itemParams["bonus"] = item.bonus.text;
        itemParams["managerBonus"] = item.managerBonus.text;
        itemParams["suggestedPrice"] = item.suggestedPrice.text;
        itemParams["weight"] = item.weight.text;
        itemParams["damagePrice"] = item.damagePrice.text;
        itemParams["referencePrice"] = item.referencePrice.text;
        itemParams["channelPrice"] = item.channelPrice;
        itemParams["url"] = item.url;
        List<Map<String, String>> listProductSpecs = [];
        for (int i = 0; i < item.productSpecs.length; i++) {
          listProductSpecs.add({
            "specCode": item.productSpecs[i].specCode,
            "value": item.productSpecs[i].value
          });
        }
        itemParams["productSpecs"] = listProductSpecs;
        itemParams["properties"] = item.properties;
        itemParams["name"] = item.name;
        skuList.add(itemParams);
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
      item["damagePrice"] = damagePriceSkuController.text;
      item["referencePrice"] = referencePriceSkuController.text;
      item["url"] = "";
      item["productSpecs"] = [
        {"specCode": "default", "value": "默认"}
      ];
      item["name"] = "默认";
      skuList.add(item);
    }
    return skuList;
  }

  /// 提交参数通用
  Map<String, dynamic> getGeneralParams() {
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

    params["fileJson"] = json.encode(fileUrls);
    params["eventFileJson"] = json.encode(fileUrls);
    params["productFileJson"] = json.encode(fileUrls);
    if (isEventScene()) {
      params["title"] = title;
      params["productTypeCode"] = isVirtual ? virtualProductTypeCode : switchCommodityRoute;
      params["addressType"] = isVirtual ? "none" : switchCommodityRoute == "service" ? "merchant" : "user";
      params["address"] = address;
      params["lng"] = lng;
      params["lat"] = lat;
    }else {
      params["name"] = title;
      params["typeCode"] = isVirtual ? virtualProductTypeCode : switchCommodityRoute;
    }
    params["description"] = description;
    params["tagCode"] = tagCode;
    params["tagName"] = tagName;
    if (categoryList.isNotEmpty) {
      final codes = <String>[];
      for (var i = 0; i < categoryList.length; i++) {
        if (categoryList[i].code != null) {
          codes.add(categoryList[i].code!);
        }
      }
      params["categoryCodes"] = json.encode(codes);
    }
    params["startTime"] =
        DateTime.now().format(format: "yyyy-MM-dd HH:mm").toString() + ":00";
    params["endTime"] =
        deadline.format(format: "yyyy-MM-dd HH:mm").toString() + ":00";
    params["returnAble"] = switchReturnValue ? 1 : 0;
    if (sceneType != GoodsPublishSceneType.eventEdit) {
      if (switchCommodityRoute == "logistics" &&
          logisticsTempleData.code != null) {
        params["logistictempCode"] = logisticsTempleData.code;
      }
    }
    if (!isVirtual && switchCommodityRoute == "service") {
      params["autoFinishTime"] = autoFinishTimeController.text;
    }

    return params;
  }

  /// 组建sku提交参数
  List<Map<String, dynamic>> getEventNewSkuInputParams() {
    final skuList = getSkuInputMap();

    List<Map<String, dynamic>> skuListParams = [];
    for (var item in skuList) {
      Map<String, dynamic> itemParams = <String, dynamic>{};
      itemParams["price"] = Util.getPriceInYuan2Fen(item["price"] as String);
      itemParams["stock"] = item["stock"];
      itemParams["url"] = item["url"];
      if (needToInputReferenceSku()) {
        itemParams["referencePrice"] =
            Util.getPriceInYuan2Fen(item["referencePrice"] as String);
      }
      if (sceneType == GoodsPublishSceneType.eventNew) {
        itemParams["productSpecs"] = item["productSpecs"];
      } else {
        itemParams["properties"] = item["properties"];
      }
      if (needToInputRebateSku()) {
        // 全民赚佣参数
        itemParams["bonus"] =
            Util.getPriceInYuan2Fen(item["rebateBonus"] as String);
      }
      if (needToInputInrewardSku()) {
        // 名片商城参数
        itemParams["bonus"] = Util.getPriceInYuan2Fen(item["bonus"] as String);
        itemParams["managerBonus"] = Util.getPriceInYuan2Fen(item["managerBonus"] as String);
      }
      if (needToInputSuggestedPriceSku()) {
        // 建议价
        itemParams["suggestedPrice"] =
            Util.getPriceInYuan2Fen(item["suggestedPrice"] as String);
      }
      if (needToInputDamagePriceSku()) {
        // 违约金
        itemParams["damagePrice"] =
            Util.getPriceInYuan2Fen(item["damagePrice"] as String);
      }
      // 分享优惠
      if (switchPreferentialValue) {
        itemParams["discountPrice"] =
            Util.getPriceInYuan2Fen(discountPriceController.text);
      }
      // 物流模板相关参数
      if (!isVirtual && switchCommodityRoute == "logistics" &&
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

    return skuListParams;
  }

  /// 商品发布，组建提交参数
  Map<String, dynamic> getEventNewParams({bool? draft}) {
    final params = getGeneralParams();

    if (draft != null) {
      params["draft"] = draft;
    }
    params["autoDrawback"] = 1;
    params["numPerUser"] = 0;
    List<Map<String, dynamic>> skuList = getEventNewSkuInputParams();
    params["skus"] = json.encode(skuList);
    return params;
  }

  /// 商品发布
  Future<void> eventNewPublish({bool? draft}) async {
    if (!await checkAllowPublish()) {
      return;
    }

    /// 发布商品
    final params = getEventNewParams(draft: draft);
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

  /// 组建sku提交参数
  Map<String, List<Map<String, dynamic>>> getEventEditSkuInputParams() {
    List<Map<String, dynamic>> priceSku = [];
    List<Map<String, dynamic>> productSku = [];
    List<Map<String, dynamic>> eventSku = [];
    List<Map<String, dynamic>> logisticsTempleSku = [];

    final skuList = getSkuInputMap();

    for (var item in skuList) {
      double channelPrice = 0;
      //最大出厂价 = 商品零售价 - 优惠、返佣
      double channelPriceMax = double.parse(item["price"]as String) * 100;
      if (item.containsKey("channelPrice")) {
        double priceYuan = double.tryParse(item["channelPrice"] as String) ?? 0;
        channelPrice = priceYuan * 100;
      }

      Map<String, dynamic> itemPrice = <String, dynamic>{
        "properties": item["properties"],
        "price": Util.getPriceInYuan2Fen(item["price"] as String),
        "url": item["url"],
      };
      Map<String, dynamic> itemProduct = <String, dynamic>{
        "properties": item["properties"]
      };
      Map<String, dynamic> itemEvent = <String, dynamic>{
        "properties": item["properties"],
        "price": Util.getPriceInYuan2Fen(item["price"] as String),
        "url": item["url"],
      };
      Map<String, dynamic> itemLogistics = <String, dynamic>{
        "properties": item["properties"],
        "stock": item["stock"],
        // "url": item["url"],
        // "name": item["name"],
      };

      if (needToInputReferenceSku()) {
        itemProduct["referencePrice"] =
            Util.getPriceInYuan2Fen(item["referencePrice"] as String);
        itemEvent["referencePrice"] =
            Util.getPriceInYuan2Fen(item["referencePrice"] as String);
      }

      if (needToInputRebateSku()) {
        // 全民赚佣参数
        itemPrice["bonus"] =
            Util.getPriceInYuan2Fen(item["rebateBonus"] as String);
        itemEvent["bonus"] =
            Util.getPriceInYuan2Fen(item["rebateBonus"] as String);

        //计算货源出厂价
        double bonus = double.parse(item["rebateBonus"]as String) * 100;
        channelPriceMax -= bonus;
      }
      if (needToInputInrewardSku()) {
        // 名片商城参数
        itemPrice["bonus"] =
            Util.getPriceInYuan2Fen(item["bonus"] as String);
        itemPrice["managerBonus"] =
            Util.getPriceInYuan2Fen(item["managerBonus"] as String);
        itemEvent["bonus"] =
            Util.getPriceInYuan2Fen(item["bonus"] as String);
        itemEvent["managerBonus"] =
            Util.getPriceInYuan2Fen(item["managerBonus"] as String);

        //计算货源出厂价
        double bonus = double.parse(item["bonus"]as String) * 100;
        channelPriceMax -= bonus;
        double managerBonus = double.parse(item["managerBonus"]as String) * 100;
        channelPriceMax -= managerBonus;
      }
      if (needToInputDamagePriceSku()) {
        // 违约金
        itemProduct["damagePrice"] =
            Util.getPriceInYuan2Fen(item["damagePrice"] as String);
        itemEvent["damagePrice"] =
            Util.getPriceInYuan2Fen(item["damagePrice"] as String);
      }
      // 分享优惠
      if (switchPreferentialValue) {
        itemPrice["discountPrice"] =
            Util.getPriceInYuan2Fen(discountPriceController.text);
        itemProduct["discountPrice"] =
            Util.getPriceInYuan2Fen(discountPriceController.text);
        itemEvent["discountPrice"] =
            Util.getPriceInYuan2Fen(discountPriceController.text);

        //计算货源出厂价
        double discountPrice = double.parse(discountPriceController.text) * 100;
        channelPriceMax -= discountPrice;
      }
      // 物流模板相关参数
      if (!isVirtual && switchCommodityRoute == "logistics" &&
          logisticsTempleData.id != null) {
        if (logisticsTempleData.chargeType == 1) {
          itemProduct["weight"] = Util.getPriceInYuan2Fen(
              item["weight"] as String,
              coefficient: 1000);
          itemEvent["weight"] = Util.getPriceInYuan2Fen(
              item["weight"] as String,
              coefficient: 1000);
          itemLogistics["weight"] = Util.getPriceInYuan2Fen(
              item["weight"] as String,
              coefficient: 1000);
        } else if (logisticsTempleData.chargeType == 2) {
          itemProduct["weight"] = '1';
          itemEvent["weight"] = '1';
          itemLogistics["weight"] = '1';
        }
      }

      if (channelPrice > channelPriceMax) {
        channelPrice = channelPriceMax;
      }
      itemProduct["price"] = Util.filterRadixPoint(channelPrice);

      priceSku.add(itemPrice);
      productSku.add(itemProduct);
      eventSku.add(itemEvent);
      logisticsTempleSku.add(itemLogistics);
    }
    return <String, List<Map<String, dynamic>>>{
      "priceSku": priceSku,
      "productSku": productSku,
      "eventSku": eventSku,
      "logisticsTemple": logisticsTempleSku,
    };
  }

  /// 商品编辑，组建提交参数
  Map<String, dynamic> getEventEditInfoParams({bool? draft}) {
    final params = getGeneralParams();

    if (draft != null) {
      params["draft"] = draft;
    }

    if (editGoodsInfo != null) {
      params["eventCode"] = editGoodsInfo!.code;
      params["typeCode"] = editGoodsInfo!.typeCode;
      // 把收货地址参数再带回去
      if (GoodsManageConstantsKeys.typeCodeEntityList
          .contains(editGoodsInfo!.typeCode)) {
        params["address"] = editGoodsInfo!.address;
        params["lng"] = editGoodsInfo!.lng;
        params["lat"] = editGoodsInfo!.lat;
        params["provinceName"] = editGoodsInfo!.provinceName;
        params["provinceCode"] = editGoodsInfo!.provinceCode;
        params["cityName"] = editGoodsInfo!.cityName;
        params["cityCode"] = editGoodsInfo!.cityCode;
        params["areaName"] = editGoodsInfo!.areaName;
        params["areaCode"] = editGoodsInfo!.areaCode;
        params["street"] = editGoodsInfo!.street;
        params["phone"] = editGoodsInfo!.phone;
        params["linkman"] = editGoodsInfo!.linkman;
      }
    }
    return params;
  }

  /// 商品编辑
  Future<void> eventEditPublish() async {
    if (editGoodsInfo == null) {
      return;
    }

    if (!await checkAllowPublish()) {
      return;
    }

    /// 编辑详情
    final paramsInfo = getEventEditInfoParams();
    bool result = await updateEventInfoReq(paramsInfo);
    if (result) {
      /// 编辑sku
      final mapSku = getEventEditSkuInputParams();
      final priceSku = mapSku["priceSku"] as List<Map<String, dynamic>>;
      final productSku = mapSku["productSku"] as List<Map<String, dynamic>>;
      final eventSku = mapSku["eventSku"] as List<Map<String, dynamic>>;
      final logisticsTempleSku = mapSku["logisticsTemple"] as List<Map<String, dynamic>>;

      Map<String, dynamic> paramsPrice = <String, dynamic>{
        "eventCode": editGoodsInfo!.code,
        "skus": json.encode(priceSku),
      };
      Map<String, dynamic> paramsAgentPrice = <String, dynamic>{
        "eventCode": editGoodsInfo!.code,
        "productSkus": json.encode(productSku),
        "eventSkus": json.encode(eventSku),
      };


      //修改运费模板
      Map<String, dynamic> paramsLogistic = <String, dynamic>{
        "productCode": editGoodsInfo!.productCode,
        "logistictempCode": logisticsTempleData.code,
        "skus": json.encode(logisticsTempleSku),
      };
      updateProductLogisticTempReq(paramsLogistic);

      bool resultSku = false;
      if (eventType == EventType.orginal) {
        if (!isAgentProduct()) {
          resultSku = await selfSellUpdateOriginalEventSkuReq(paramsAgentPrice);
        }else {
          resultSku = await agentUpdateOriginalEventSkuReq(paramsPrice);
        }
      }else if (eventType == EventType.universalRebate) {
        if (!isAgentProduct()) {
          resultSku = await selfSellUpdateRebateEventSkuReq(paramsAgentPrice);
        }else {
          resultSku = await agentUpdateRebateEventSkuReq(paramsPrice);
        }
      }else if (eventType == EventType.inreward) {
        if (!isAgentProduct()) {
          resultSku = await selfSellUpdateInternalEventSkuReq(paramsAgentPrice);
        }else {
          resultSku = await agentUpdateInternalEventSkuReq(paramsPrice);
        }
      }
      if (resultSku) {
        Get.back<dynamic>();
      }
    }
  }

  /// 组建sku提交参数
  List<Map<String, dynamic>> getProductNewSkuInputParams() {
    final skuList = getSkuInputMap();

    List<Map<String, dynamic>> skuListParams = [];
    for (var item in skuList) {
      Map<String, dynamic> itemParams = <String, dynamic>{};
      itemParams["price"] = Util.getPriceInYuan2Fen(item["price"] as String);
      itemParams["stock"] = item["stock"];
      itemParams["url"] = item["url"];
      if (needToInputSuggestedPriceSku()) {
        itemParams["suggestedPrice"] =
            Util.getPriceInYuan2Fen(item["suggestedPrice"] as String);
      }
      if (sceneType == GoodsPublishSceneType.productNew) {
        itemParams["productSpecs"] = item["productSpecs"];
      } else {
        itemParams["properties"] = item["properties"];
      }

      if (needToInputInrewardSku()) {
        // 锁定分佣
        itemParams["sharePartnerBonus"] = Util.getPriceInYuan2Fen(item["bonus"] as String);
        itemParams["causePartnerBonus"] = Util.getPriceInYuan2Fen(item["managerBonus"] as String);
      }

      if (needToInputDamagePriceSku()) {
        itemParams["damagePrice"] = Util.getPriceInYuan2Fen(item["damagePrice"] as String);
      }

      // 物流模板相关参数
      if (!isVirtual && switchCommodityRoute == "logistics" &&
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

    return skuListParams;
  }

  /// 货源发布，组建提交参数
  Map<String, dynamic> getProductNewParams({bool? draft}) {
    final params = getGeneralParams();
    if (draft != null) {
      params["draft"] = draft;
    }
    params["autoDrawback"] = 1;
    params["numPerUser"] = 0;
    params["autoAgent"] = switchAutoAgent ? 1 : 0;
    params["hidden"] = switchSecretlySource ? 1 : 0;
    params["isLockSku"] = switchLockPriceSku ? 1 : 0;
    params["isLockInrewardBonus"] = switchLockInrewardSku ? 1 : 0;
    List<Map<String, dynamic>> skuList = getProductNewSkuInputParams();
    params["skus"] = json.encode(skuList);
    return params;
  }

  /// 货源发布
  Future<void> productNewPublish({bool? draft}) async {
    if (!await checkAllowPublish()) {
      return;
    }

    /// 发布货源
    final params = getProductNewParams(draft: draft);
    newProductReq(params).then((value) {
      if (value) {
        Get.back<dynamic>();
      }
    });
  }

  /// 货源编辑，组建提交参数
  Map<String, dynamic> getProductEditInfoParams({bool? draft}) {
    final params = getGeneralParams();

    if (draft != null) {
      params["draft"] = draft;
    }

    if (editProductInfo != null) {
      params["productCode"] = editProductInfo!.code;
      params["typeCode"] = editProductInfo!.typeCode;
      params["delayHours"] = editProductInfo!.delayHours;
      params["hidden"] = switchSecretlySource ? 1 : 0;
      params["autoAgent"] = switchAutoAgent ? 1 : 0;
      params["isLockSku"] = switchLockPriceSku ? 1 : 0;
      params["isLockInrewardBonus"] = switchLockInrewardSku ? 1 : 0;
    }
    return params;
  }

  /// 货源编辑，组建提交参数
  Map<String, List<Map<String, dynamic>>> getProductEditSkuInputParams({bool? draft}) {
    List<Map<String, dynamic>> infoSku = [];
    List<Map<String, dynamic>> stockSku = [];
    List<Map<String, dynamic>> priceSku = [];

    final skuList = getSkuInputMap();

    for (var item in skuList) {
      Map<String, dynamic> itemInfo = <String, dynamic>{
        "properties": item["properties"],
        "name": item["name"],
        "url": item["url"],
      };
      Map<String, dynamic> itemStock = <String, dynamic>{
        "properties": item["properties"],
        "stock": item["stock"],
      };
      Map<String, dynamic> itemPrice = <String, dynamic>{
        "properties": item["properties"],
        "price": Util.getPriceInYuan2Fen(item["price"] as String),
      };

      if (needToInputSuggestedPriceSku()) {
        itemPrice["suggestedPrice"] =
            Util.getPriceInYuan2Fen(item["suggestedPrice"] as String);
      }

      if (needToInputDamagePriceSku()) {
        itemPrice["damagePrice"] =
            Util.getPriceInYuan2Fen(item["damagePrice"] as String);
      }

      if (needToInputInrewardSku()) {
        // 名片商城参数
        itemInfo["price"] =
            Util.getPriceInYuan2Fen(item["price"] as String);
        itemInfo["suggestedPrice"] =
            Util.getPriceInYuan2Fen(item["suggestedPrice"] as String);
        itemInfo["sharePartnerBonus"] =
            Util.getPriceInYuan2Fen(item["bonus"] as String);
        itemInfo["causePartnerBonus"] =
            Util.getPriceInYuan2Fen(item["managerBonus"] as String);

        itemPrice["sharePartnerBonus"] =
            Util.getPriceInYuan2Fen(item["bonus"] as String);
        itemPrice["causePartnerBonus"] =
            Util.getPriceInYuan2Fen(item["managerBonus"] as String);
      }
      // 物流模板相关参数
      if (!isVirtual && switchCommodityRoute == "logistics" &&
          logisticsTempleData.id != null) {
        if (logisticsTempleData.chargeType == 1) {
          itemInfo["weight"] = Util.getPriceInYuan2Fen(
              item["weight"] as String,
              coefficient: 1000);
        } else if (logisticsTempleData.chargeType == 2) {
          itemInfo["weight"] = '1';
        }
      }

      infoSku.add(itemInfo);
      stockSku.add(itemStock);
      priceSku.add(itemPrice);
    }
    return <String, List<Map<String, dynamic>>>{
      "infoSku": infoSku,
      "stockSku": stockSku,
      "priceSku": priceSku,
    };
  }

  /// 货源编辑
  Future<void> productEditPublish() async {
    if (editProductInfo == null) {
      return;
    }

    if (!await checkAllowPublish()) {
      return;
    }

    /// 编辑sku
    final mapSku = getProductEditSkuInputParams();
    final infoSku = mapSku["infoSku"] as List<Map<String, dynamic>>;
    final priceSku = mapSku["priceSku"] as List<Map<String, dynamic>>;
    final stockSku = mapSku["stockSku"] as List<Map<String, dynamic>>;

    final paramsInfo = getProductEditInfoParams();
    paramsInfo["skus"] = json.encode(infoSku);

    bool result = await updateProductInfoReq(paramsInfo);
    if (result) {

      Map<String, dynamic> paramsPrice = <String, dynamic>{
        "productCode": editProductInfo!.code,
        "skus": json.encode(priceSku),
      };
      Map<String, dynamic> paramsStock = <String, dynamic>{
        "productCode": editProductInfo!.code,
        "skus": json.encode(stockSku),
      };
      bool resultSku = false;
      await updateProductPriceReq(paramsPrice).then((value) async {
        if (value) {
          resultSku = await updateProductStockReq(paramsStock);
        }
      });
      if (resultSku) {
        Get.back<dynamic>();
      }
    }
  }

  /// 组建sku提交参数
  List<Map<String, dynamic>> getProductEventNewSkuInputParams() {
    final skuList = getSkuInputMap();

    List<Map<String, dynamic>> skuListParams = [];
    for (var item in skuList) {
      Map<String, dynamic> itemParams = <String, dynamic>{};
      itemParams["price"] = Util.getPriceInYuan2Fen(item["price"] as String);
      itemParams["stock"] = item["stock"];
      itemParams["url"] = item["url"];
      if (isAgentProduct()) {
        itemParams["properties"] = item["properties"];
      } else {
        //自卖，不能自定义sku的情况下，又要传productSpecs这个参数，就用properties参数来拆开组
        String propertiesStr = item["properties"] as String;
        final propertiesSplitList = propertiesStr.split('&');
        List<Map<String, String>> productSpecs = [];
        for (var item in propertiesSplitList) {
          final itemSplitList = item.split('=');
          if (itemSplitList.length >= 2) {
            final tempPres = <String, String>{
              "specCode": itemSplitList[0],
              "value": itemSplitList[1]
            };
            productSpecs.add(tempPres);
          }
        }
        itemParams["productSpecs"] = productSpecs;
      }

      if (needToInputReferenceSku()) {
        itemParams["referencePrice"] =
            Util.getPriceInYuan2Fen(item["referencePrice"] as String);
      }
      if (needToInputRebateSku()) {
        // 全民赚佣参数
        itemParams["bonus"] =
            Util.getPriceInYuan2Fen(item["rebateBonus"] as String);
      }
      if (needToInputInrewardSku()) {
        // 名片商城参数
        itemParams["bonus"] = Util.getPriceInYuan2Fen(item["bonus"] as String);
        itemParams["managerBonus"] =
            Util.getPriceInYuan2Fen(item["managerBonus"] as String);
      }
      if (needToInputSuggestedPriceSku()) {
        // 建议价
        itemParams["suggestedPrice"] =
            Util.getPriceInYuan2Fen(item["suggestedPrice"] as String);
      }
      if (needToInputDamagePriceSku()) {
        // 违约金
        itemParams["damagePrice"] =
            Util.getPriceInYuan2Fen(item["damagePrice"] as String);
      }
      // 分享优惠
      if (switchPreferentialValue) {
        itemParams["discountPrice"] =
            Util.getPriceInYuan2Fen(discountPriceController.text);
      }
      // 物流模板相关参数
      if (!isVirtual &&
          switchCommodityRoute == "logistics" &&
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

    return skuListParams;
  }

  /// 货源发布商品，组建提交参数
  Map<String, dynamic> getProductEventNewParams() {
    final params = getGeneralParams();

    List<Map<String, dynamic>> skuList = getProductEventNewSkuInputParams();
    params["skus"] = json.encode(skuList);
    params["productCode"] = editProductInfo!.code;
    params["autoDrawback"] = 1;
    params["numPerUser"] = 0;
    return params;
  }

  /// 货源发布商品
  Future<void> productEventNewPublish() async {
    if (!await checkAllowPublish()) {
      return;
    }
    if (editProductInfo == null) {
      return;
    }

    /// 发布商品
    final params = getProductEventNewParams();
    productNewEventReq(params, eventType, isAgentProduct()).then((value) {
      if (value) {
        Get.back<dynamic>();
      }
    });
  }

  /// 发布
  Future<void> publish({bool? draft}) async {
    if (isEventScene()) {
      //新增，编辑商品，货源发布商品
      if (sceneType == GoodsPublishSceneType.eventEdit) {
        eventEditPublish();
      }else if (sceneType == GoodsPublishSceneType.eventNew) {
        eventNewPublish(draft: draft);
      }else {
        productEventNewPublish();
      }
    }else {
      if (sceneType == GoodsPublishSceneType.productEdit) {
        productEditPublish();
      }else {
        productNewPublish(draft: draft);
      }
    }
  }

}
