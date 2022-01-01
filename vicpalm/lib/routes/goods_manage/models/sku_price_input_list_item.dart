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
  TextEditingController damagePrice = TextEditingController();
  ///
  String url = "";
  ///
  List<ProductSpecsItem> productSpecs = [];
  /// 出厂价，货源发布商品时使用
  String channelPrice = "";
  /// 商品编辑时使用
  String name = "";
  /// 商品编辑时使用
  String properties = "";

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