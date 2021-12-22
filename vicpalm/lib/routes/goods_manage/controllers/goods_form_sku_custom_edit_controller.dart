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
class GoodsFormSkuCustomEditController extends GetxController
    with GoodsManageService, GoodsPublishService {
  /// 构造函数初始化
  GoodsFormSkuCustomEditController();

  /// 表单控制器
  final _goodsFormController = Get.find<GoodsFormController>();

  /// sku价格输入框组 list（商品编辑时使用）
  final _skuInputListEventEdit = <SkuPriceInputListItemEventEdit>[].obs;

  ///
  List<SkuPriceInputListItemEventEdit> get skuInputListEventEdit => _skuInputListEventEdit;

  set skuInputListEventEdit(List<SkuPriceInputListItemEventEdit> value) {
    _skuInputListEventEdit(value);
  }

  /// 已选中的规格数组（商品编辑时使用）
  final _skuPropertyListEventEdit = <GetGoodsSpecListResponseData>[].obs;

  ///
  List<GetGoodsSpecListResponseData> get skuPropertyListEventEdit => _skuPropertyListEventEdit;
  set skuPropertyListEventEdit(List<GetGoodsSpecListResponseData> value) {
    _skuPropertyListEventEdit(value);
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
  /// 批量Sku配图
  String urlBatchSku = "";

  /// 方法初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 批量设置sku
  void batchSetSkuInput() {
    for (var item in skuInputListEventEdit) {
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
    referencePriceBatchSkuController.text = "";
    weightBatchSkuController.text = "";
    urlBatchSku = "";
  }

  /// 保存退出
  void saveSkuInput() {
  }

  /// 商品详情
  Future<void> getProductSpecList(String code) async {
    final skuPropertyList = await getProductSpecListReq(code);
    if (skuPropertyList != null) {
      skuPropertyListEventEdit.addAll(skuPropertyList);
    }
  }
}
