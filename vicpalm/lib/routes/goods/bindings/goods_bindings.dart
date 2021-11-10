import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/edit_address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/freight_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';

///
class GoodsBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<GoodsInfoController>(() => GoodsInfoController());
    Get.lazyPut<AddressController>(() => AddressController());
    Get.lazyPut<ShoppingCartController>(() => ShoppingCartController());
    Get.lazyPut<UserCollectionController>(() => UserCollectionController());
    Get.lazyPut<EditAddressController>(() => EditAddressController());
    Get.lazyPut<FreightController>(() => FreightController());
  }
}
