import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/service.dart';

/// 控制器
class OrderMakeController extends GetxController with OrderService {
  /// 初始化
  OrderMakeController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 是否使用会员卡充值抵扣
  final _useDiscount = false.obs;

  /// 是否使用会员卡充值抵扣
  bool get useDiscount => _useDiscount.value;

  /// 是否使用会员卡充值抵扣
  set useDiscount(bool value) {
    _useDiscount(value);
  }

  ///购物车信息
  final _chooseList = <ShoppingCartEntity>[].obs;

  ///取值
  List<ShoppingCartEntity> get chooseList => _chooseList;

  ///赋值
  set chooseList(List<ShoppingCartEntity> shoppingCartResponse) {
    for (final ShoppingCartEntity entity in shoppingCartResponse) {
      for (final ShoppingCartItems item in entity.items) {
        if (item.productTypeCode == "logistics") {
          entity.logisticsItems.add(item);
        } else if (item.productTypeCode == "service") {
          entity.serviceItems.add(item);
        } else if (item.productTypeCode == "virtual") {
          entity.virtualItems.add(item);
        } else if (item.productTypeCode == "deposit") {
          entity.depositItems.add(item);
        } else if (item.productTypeCode == "fresh") {
          entity.freshItems.add(item);
        }
      }
    }

    _chooseList(shoppingCartResponse);
  }

  void test() {
    print('initinti');
    print(chooseList.length);
    for (final a in chooseList) {
      print(a.count);
    }
    getCoupon('0', chooseList, '');
  }
}
