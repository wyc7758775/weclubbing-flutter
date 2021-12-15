import 'package:get/get_rx/src/rx_types/rx_types.dart';

/// 自定义sku-已选中的规格数组数据结构
class SkuCustomPropertyListItem {
  /// sku code
  final _code = "".obs;
  ///
  String get code => _code.value;
  set code(String value) {
    _code(value);
  }

  /// sku name
  final _name = "".obs;
  ///
  String get name => _name.value;
  set name(String value) {
    _name(value);
  }

  /// 自定义sku数组
  final _customSkuList = <String>[].obs;
  ///
  List<String> get customSkuList => _customSkuList;
  set customSkuList(List<String> value) {
    _customSkuList(value);
  }

  ///
  SkuCustomPropertyListItem();
}
