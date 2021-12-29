import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_spec_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/sku_custom_property_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/sku_price_input_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/spec_list_item_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_manage_service.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_publish_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

import 'goods_form_controller.dart';

///
class GoodsFormSkuCustomController extends GetxController
    with GoodsManageService, GoodsPublishService {
  /// 构造函数初始化
  GoodsFormSkuCustomController();

  /// 表单控制器
  final _goodsFormController = Get.find<GoodsFormController>();

  /// 规格清单
  final _specList = <SpecListItemEntity>[].obs;

  ///
  List<SpecListItemEntity> get specList => _specList;

  set specList(List<SpecListItemEntity> value) {
    _specList(value);
  }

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

  /// 已选中的规格数组（商品编辑时使用）
  final _skuPropertyListEventEdit = <GetGoodsSpecListResponseData>[].obs;

  ///
  List<GetGoodsSpecListResponseData> get skuPropertyListEventEdit =>
      _skuPropertyListEventEdit;

  set skuPropertyListEventEdit(List<GetGoodsSpecListResponseData> value) {
    _skuPropertyListEventEdit(value);
  }

  /// 正在输入的自定义sku所在的规格数组（_skuPropertyList）的索引
  int? _inputSkuPropertyListIndex;

  /// 正在输入的自定义sku所在的规格数组（_skuPropertyList-customSkuList）的索引，编辑sku使用
  int? _inputSkuPropertyListSubIndex;

  /// 自定义sku弹窗框controller
  final customSkuPopTextFieldController = TextEditingController();

  /// sku价格输入框组 list
  final _skuInputList = <SkuPriceInputListItem>[].obs;

  ///
  List<SkuPriceInputListItem> get skuInputList => _skuInputList;

  set skuInputList(List<SkuPriceInputListItem> value) {
    _skuInputList(value);
  }

  /// 输入框（全民赚佣返利）
  final rebateBonusSkuController = TextEditingController();

  /// 批量输入框（价格）
  final priceBatchSkuController = TextEditingController();

  /// 批量输入框（库存）
  final stockBatchSkuController = TextEditingController();

  /// 批量输入框（共享合伙人返利）
  final bonusBatchSkuController = TextEditingController();

  /// 批量输入框（事业合伙人返利）
  final managerBonusBatchSkuController = TextEditingController();

  /// 批量输入框（建议价）
  final suggestedPriceBatchSkuController = TextEditingController();

  /// 批量输入框（重量/件数）
  final weightBatchSkuController = TextEditingController();

  /// 批量输入框（参考价）
  final referencePriceBatchSkuController = TextEditingController();

  /// 批量输入框（违约金）
  final damagePriceBatchSkuController = TextEditingController();

  /// 批量Sku配图
  String urlBatchSku = "";

  /// 方法初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 选择规格
  void addPopSkuSelectItem(SpecListItemEntity selectItem) {
    bool find = false;
    for (var item in popSkuSelect) {
      if (item.code != null && item.code == selectItem.code) {
        popSkuSelect.remove(item);
        find = true;
        break;
      }
    }
    if (!find && popSkuSelect.length < 2) {
      popSkuSelect.add(selectItem);
    }
  }

  /// 获取规格清单
  Future<void> getSpecList() async {
    final result = await specListReq();
    if (result != null) {
      specList.addAll(result);
    }
  }

  /// 生成规格数组
  void makeSkuPropertyList() {
    for (var itemPop in popSkuSelect) {
      bool find = false;
      for (var itemCustom in skuPropertyList) {
        if (itemPop.code == itemCustom.code) {
          find = true;
          break;
        }
      }
      // 添加一栏新的自定义sku数组
      if (!find && itemPop.name != null && itemPop.code != null) {
        final item = SkuCustomPropertyListItem();
        item.name = itemPop.name!;
        item.code = itemPop.code!;
        item.customSkuList = [];
        skuPropertyList.add(item);
      }
    }
  }

  /// 删除规格
  void delSkuPropertyList(int index) {
    String delCode = skuPropertyList[index].code;
    // 删除已选中规格
    skuPropertyList.removeAt(index);

    int delPopSkuIndex = -1;
    for (int i = 0; i < popSkuSelect.length; i++) {
      final item = popSkuSelect[i];
      if (delCode == item.code) {
        delPopSkuIndex = i;
        break;
      }
    }

    // 删除规格弹框中选中的规格
    if (delPopSkuIndex >= 0) {
      popSkuSelect.removeAt(delPopSkuIndex);
    }

    resetSkuInputList();
  }

  /// 新增/编辑 自定义sku
  /// 返回值：是否添加成功
  bool addCustomSkuItem() {
    if (customSkuPopTextFieldController.text.isEmpty) {
      DSToast.show(text: "请填写名称");
      return false;
    }
    // skuPropertyList
    if (_inputSkuPropertyListIndex != null) {
      final customSkuList =
          skuPropertyList[_inputSkuPropertyListIndex!].customSkuList;
      for (var i = 0; i < customSkuList.length; i++) {
        if (customSkuPopTextFieldController.text == customSkuList[i]) {
          DSToast.show(text: '不能添加重名');
          return false;
        }
      }
      //编辑
      if (_inputSkuPropertyListSubIndex != null) {
        customSkuList[_inputSkuPropertyListSubIndex!] =
            customSkuPopTextFieldController.text;
      } else {
        //新增
        customSkuList.add(customSkuPopTextFieldController.text);
      }
    } else {
      return false;
    }
    resetSkuInputList();
    return true;
  }

  /// 删除自定义sku
  void delCustomSkuItem(int mIndex, int sIndex) {
    skuPropertyList[mIndex].customSkuList.removeAt(sIndex);
    resetSkuInputList();
  }

  /// 打开自定义sku弹窗(编辑sku)
  void editShowCustomSkuPop(int mIndex, int sIndex) {
    _inputSkuPropertyListIndex = mIndex;
    _inputSkuPropertyListSubIndex = sIndex;
    customSkuPopTextFieldController.text =
        skuPropertyList[mIndex].customSkuList[sIndex];
  }

  /// 打开自定义sku弹窗(新增sku)
  /// 返回值：是否能打开
  bool addShowCustomSkuPop(int mIndex) {
    //判断sku是否超过220条 小于15 * 15
    int totalLength = 0;
    for (int i = 0; i < skuPropertyList.length; i++) {
      if (skuPropertyList[i].customSkuList.isNotEmpty) {
        int itemLength = skuPropertyList[i].customSkuList.length;
        if (i == mIndex) {
          itemLength++;
        }
        if (totalLength == 0) {
          totalLength = itemLength;
        } else {
          totalLength *= itemLength;
        }
      }
    }

    if (totalLength >= 220) {
      DSToast.show(text: '规格数量超过限制');
      return false;
    }

    _inputSkuPropertyListIndex = mIndex;
    return true;
  }

  /// 关闭自定义sku弹窗
  void closeCustomSkuPop() {
    _inputSkuPropertyListIndex = null;
    _inputSkuPropertyListSubIndex = null;
    customSkuPopTextFieldController.text = "";
  }

  /// 重新赋值不需要改变的sku数据
  SkuPriceInputListItem setSkuInputItem(Map<String, dynamic> specsCodeMap,
      String key, List<ProductSpecsItem> productSpecs) {
    final skuInputItem = SkuPriceInputListItem();
    // 不需要变的数组保留原来填写的数据
    if (specsCodeMap.containsKey(key)) {
      skuInputItem.price.text = specsCodeMap[key]["price"] as String;
      skuInputItem.stock.text = specsCodeMap[key]["stock"] as String;
      skuInputItem.priceDis.text = specsCodeMap[key]["priceDis"] as String;
      skuInputItem.bonus.text = specsCodeMap[key]["bonus"] as String;
      skuInputItem.managerBonus.text =
          specsCodeMap[key]["managerBonus"] as String;
      skuInputItem.suggestedPrice.text =
          specsCodeMap[key]["suggestedPrice"] as String;
      skuInputItem.referencePrice.text =
          specsCodeMap[key]["referencePrice"] as String;
      skuInputItem.weight.text = specsCodeMap[key]["weight"] as String;
      skuInputItem.url = specsCodeMap[key]["url"] as String;
    }
    skuInputItem.productSpecs = productSpecs;
    return skuInputItem;
  }

  /// 重置sku输入框数组
  void resetSkuInputList() {
    final specsCodeMap = <String, dynamic>{};
    //记录已填写的sku
    for (var item in skuInputList) {
      final productSpecs = item.productSpecs;
      String key = '';
      for (var j = 0; j < productSpecs.length; j++) {
        key += productSpecs[j].value + '_';
      }

      if (key.isNotEmpty) {
        specsCodeMap[key] = <String, String>{
          "price": item.price.text,
          "stock": item.stock.text,
          "priceDis": item.priceDis.text,
          "bonus": item.bonus.text,
          "managerBonus": item.managerBonus.text,
          "suggestedPrice": item.suggestedPrice.text,
          "weight": item.weight.text,
          "referencePrice": item.referencePrice.text,
          "url": item.url,
        };
      }
    }

    // 重新生成sku输入框数组
    final newSkuInputList = <SkuPriceInputListItem>[];
    final textList1 = skuPropertyList.isNotEmpty
        ? skuPropertyList[0].customSkuList
        : <String>[];
    final textList2 = skuPropertyList.length > 1
        ? skuPropertyList[1].customSkuList
        : <String>[];
    for (var mItem in textList1) {
      if (textList2.isEmpty) {
        // 所填写的sku组合
        final productSpecs = <ProductSpecsItem>[];
        final productSpecsItem = ProductSpecsItem();
        productSpecsItem.value = mItem;
        productSpecsItem.specCode = skuPropertyList[0].code;
        productSpecs.add(productSpecsItem);

        String key = mItem + '_';
        // 不需要变的数组保留原来填写的数据
        final skuInputItem = setSkuInputItem(specsCodeMap, key, productSpecs);
        newSkuInputList.add(skuInputItem);
      } else {
        for (var sItem in textList2) {
          // 所填写的sku组合
          final productSpecs = <ProductSpecsItem>[];

          final productSpecsItem1 = ProductSpecsItem();
          productSpecsItem1.value = mItem;
          productSpecsItem1.specCode = skuPropertyList[0].code;
          productSpecs.add(productSpecsItem1);

          final productSpecsItem2 = ProductSpecsItem();
          productSpecsItem2.value = sItem;
          productSpecsItem2.specCode = skuPropertyList[1].code;
          productSpecs.add(productSpecsItem2);

          String key = mItem + '_' + sItem + '_';
          // 不需要变的数组保留原来填写的数据
          final skuInputItem = setSkuInputItem(specsCodeMap, key, productSpecs);
          newSkuInputList.add(skuInputItem);
        }
      }
    }
    skuInputList.clear();
    skuInputList.addAll(newSkuInputList);
  }

  /// 批量设置sku
  void batchSetSkuInput() {
    for (var item in skuInputList) {
      /// 批量Sku配图
      String urlBatchSku = "";
      if (priceBatchSkuController.text.isNotEmpty) {
        item.price.text = priceBatchSkuController.text;
      }
      if (stockBatchSkuController.text.isNotEmpty) {
        item.stock.text = stockBatchSkuController.text;
      }
      if (bonusBatchSkuController.text.isNotEmpty) {
        item.bonus.text = bonusBatchSkuController.text;
      }
      if (managerBonusBatchSkuController.text.isNotEmpty) {
        item.managerBonus.text = managerBonusBatchSkuController.text;
      }
      if (suggestedPriceBatchSkuController.text.isNotEmpty) {
        item.suggestedPrice.text = suggestedPriceBatchSkuController.text;
      }
      if (damagePriceBatchSkuController.text.isNotEmpty) {
        item.damagePrice.text = damagePriceBatchSkuController.text;
      }
      if (referencePriceBatchSkuController.text.isNotEmpty) {
        item.referencePrice.text = referencePriceBatchSkuController.text;
      }
      if (weightBatchSkuController.text.isNotEmpty) {
        item.weight.text = weightBatchSkuController.text;
      }
      if (urlBatchSku.isNotEmpty) {
        item.url = urlBatchSku;
      }
    }
    priceBatchSkuController.text = "";
    stockBatchSkuController.text = "";
    bonusBatchSkuController.text = "";
    managerBonusBatchSkuController.text = "";
    suggestedPriceBatchSkuController.text = "";
    damagePriceBatchSkuController.text = "";
    referencePriceBatchSkuController.text = "";
    weightBatchSkuController.text = "";
    urlBatchSku = "";
  }

  /// 组建检查sku输入是否合法的参数
  List<Map<String, String>> getSkuInputParams() {
    List<Map<String, String>> skuList = [];
    //自定义sku页面填写的sku列表
    for (var item in skuInputList) {
      Map<String, String> itemParams = <String, String>{};
      itemParams["price"] = item.price.text;
      itemParams["stock"] = item.stock.text;
      itemParams["rebateBonus"] = rebateBonusSkuController.text;
      itemParams["bonus"] = item.managerBonus.text;
      itemParams["managerBonus"] = item.managerBonus.text;
      itemParams["suggestedPrice"] = item.suggestedPrice.text;
      itemParams["weight"] = item.weight.text;
      itemParams["damagePrice"] = item.damagePrice.text;
      itemParams["referencePrice"] = item.referencePrice.text;
      if (_goodsFormController.switchPreferentialValue &&
          _goodsFormController.discountPriceController.text.isNotEmpty) {
        itemParams["discountPrice"] =
            _goodsFormController.discountPriceController.text;
      }

      skuList.add(itemParams);
    }

    return skuList;
  }

  /// 保存退出
  bool saveSkuInput() {
    List<Map<String, String>> skuList = getSkuInputParams();
    if (!_goodsFormController.checkEventPublishSkuInput(skuList)) {
      return false;
    }

    if (_goodsFormController.canEditSkuProperty()) {
      _goodsFormController.popSkuSelect.clear();
      _goodsFormController.popSkuSelect.addAll(popSkuSelect);

      _goodsFormController.skuPropertyList.clear();
      _goodsFormController.skuPropertyList.addAll(skuPropertyList);
    }

    _goodsFormController.skuInputList.clear();
    _goodsFormController.skuInputList.addAll(skuInputList);

    if (_goodsFormController.needToInputRebateSku()) {
      _goodsFormController.rebateBonusSkuController.text =
          rebateBonusSkuController.text;
    }

    return true;
  }


  /// 商品sku详情
  Future<void> getProductSpecList(String productCode) async {
    final skuPropertyList = await getProductSpecListReq(productCode);
    if (skuPropertyList != null) {
      skuPropertyListEventEdit.addAll(skuPropertyList);
    }
  }
}
