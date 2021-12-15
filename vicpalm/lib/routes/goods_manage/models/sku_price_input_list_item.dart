import 'package:flutter/cupertino.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';

/// sku输入框组
class SkuPriceInputListItem {
  ///
  TextEditingController price = TextEditingController();
  ///
  TextEditingController priceDis = TextEditingController();
  ///
  TextEditingController stock = TextEditingController();
  ///
  TextEditingController bonus = TextEditingController();
  ///
  TextEditingController managerBonus = TextEditingController();
  ///
  TextEditingController suggestedPrice = TextEditingController();
  ///
  TextEditingController weight = TextEditingController();
  ///
  TextEditingController referencePrice = TextEditingController();
  ///
  String url = "";
  ///
  List<ProductSpecsItem> productSpecs = [];

  ///
  SkuPriceInputListItem();
}

///
class ProductSpecsItem {
  ///
  String specCode = "";
  ///
  String value = "";
  ///
  ProductSpecsItem();
}