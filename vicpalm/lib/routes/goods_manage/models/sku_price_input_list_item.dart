import 'package:flutter/cupertino.dart';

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

/// sku输入框组
class SkuPriceInputListItemEventEdit {
  ///
  TextEditingController price = TextEditingController();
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
  String name = "";
  ///
  String url = "";
  ///
  String properties = "";

  ///
  SkuPriceInputListItemEventEdit();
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