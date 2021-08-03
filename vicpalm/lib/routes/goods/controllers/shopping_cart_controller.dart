import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/services/shopping_cart_service.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_make_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///购物车控制器
class ShoppingCartController extends GetxController with ShoppingCartService {
  ///构造
  ShoppingCartController();

  ///用户控制器
  final _userController = Get.find<UserController>();

  ///订单控制器
  final _orderMakeController = Get.find<OrderMakeController>();

  ///购物车信息
  final _cartList = <ShoppingCartEntity>[].obs;

  ///取值
  List<ShoppingCartEntity> get cartList => _cartList;

  ///赋值
  set cartList(List<ShoppingCartEntity> shoppingCartResponse) {
    _cartList(shoppingCartResponse);
  }

  ///购物车状态
  final _status = "编辑".obs;

  ///取值
  String get status => _status.value;

  ///赋值
  set status(String value) {
    _status(value);
  }

  ///总价格
  final _price = 0.00.obs;

  /// 取值
  double get price => _price.value;

  ///赋值
  set price(double value) {
    _price(value);
  }

  ///商品列表
  final _dataList = <Map<String, Object>>[].obs;

  ///取值
  // ignore: invalid_use_of_protected_member
  List<Map<String, Object>> get dataList => _dataList.value;

  ///赋值
  set dataList(List<Map<String, Object>> value) {
    _dataList(value);
  }

  ///初始化
  @override
  Future<void> onInit() async {
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {
    // await shoppingCartDataList();
  }

  ///初始化选择列表

  ///刷新购物车列表
  Future<void> shoppingCartDataList() async {
    _dataList.clear();

    ///初始化购物车
    if (_userController.userInfo.id != '') {
      cartList = await getShoppingCartList(_userController.userInfo.id!);
      // await getShoppingCartList(_userController.userInfo.id!);
    } else {
      DSToast.show(text: '请先登录');
    }

    ///初始化列表
    for (int i = 0; i < cartList.length; i++) {
      final List<bool> list = [];
      final List<ShoppingCartItems> itemsList = [];
      for (int j = 0; j < cartList[i].count!; j++) {
        list.add(false);
        itemsList.add(cartList[i].items[j]);
      }
      final Map<String, Object> temp = {
        "tag": false,
        "list": list,
        "items": itemsList,
      };
      _dataList.add(temp);
    }
    _dataList.assignAll(_dataList.toList());
  }

  ///移除购物车  商品
  Future<bool> removeCommodity() async {
    final ids = <String>[];
    for (int i = 0; i < _dataList.length; i++) {
      final map = _dataList[i];
      final list = map['list']! as List<bool>;
      for (int j = 0; j < list.length; j++) {
        if (list[j]) {
          final itemList = map['items']! as List<ShoppingCartItems>;
          ids.add(itemList[j].id!);
        }
      }
    }
    Logger().debug(ids);
    if (_userController.userInfo.id != '') {
      delShoppingCartList(_userController.userInfo.id!, ids);
    } else {
      DSToast.show(text: '用户ID为空，请先登录');
    }
    init();
    return true;
  }

  ///立即结算
  void pay() {
    final List<ShoppingCartEntity> chooseList = [];
    for (int i = 0; i < _dataList.length; i++) {
      if (_dataList[i]['tag']! as bool) {
        chooseList.add(_cartList[i]);
      } else {
        final _info = _cartList[i];
        final a = _dataList[i]['list']! as List<bool>;
        final items = _dataList[i]["items"]! as List<ShoppingCartItems>;
        final List<ShoppingCartItems> temp = [];
        for (int i = 0; i < a.length; i++) {
          if (a[i]) {
            temp.add(items[i]);
          }
        }
        //如果子项不为空就返回数据
        if (items.isNotEmpty) {
          ShoppingCartEntity entity = ShoppingCartEntity();
          entity.items = temp;
          entity.storeName = _info.storeName;
          entity.count = temp.length;
          entity.storeCode = _info.storeCode;
          chooseList.add(entity);
        }
      }
    }
    _orderMakeController.chooseList = chooseList;
    Get.toNamed<dynamic>(OrderPageKeys.orderMake);
  }

  ///计算金额
  double howMuch() {
    double price = 0;
    for (int i = 0; i < _dataList.length; i++) {
      final a = _dataList[i]['list']! as List;
      for (int j = 0; j < a.length; j++) {
        final Map<String, Object> map = _dataList[i];
        final List itemTag = map['list']! as List;
        final List item = map['items']! as List;
        if (itemTag[j] as bool) {
          final ShoppingCartItems items = item[j]! as ShoppingCartItems;
          price += items.price! * int.parse(items.num!);
        }
      }
    }
    return price / 100;
  }

  ///全选，反选
  // ignore: avoid_positional_boolean_parameters
  void changeAll(bool value) {
    for (int i = 0; i < _dataList.length; i++) {
      final Map<String, Object> temp = _dataList[i];
      temp["tag"] = value;
      final List<bool> list = temp["list"]! as List<bool>;
      for (int j = 0; j < list.length; j++) {
        list[j] = value;
      }
      temp["list"] = list;
      _dataList[i] = temp;
    }
    _price(howMuch());
  }

  ///更改数量
  void changeNum(String number, int index, int i) {
    final map = _dataList[index];
    final itemList = map['items']! as List<ShoppingCartItems>;
    itemList[i].num = number;
    _price(howMuch());
  }

  ///获取全部状态
  bool getAllState() {
    bool res = true;
    for (final Map<String, Object> temp in _dataList) {
      final bool tag = temp["tag"]! as bool;
      if (!tag) {
        res = false;
        break;
      }
    }
    return res;
  }

  ///title 选择
  // ignore: avoid_positional_boolean_parameters
  void titleSelect(bool value, int row) {
    final Map<String, Object> temp = _dataList[row];
    temp['tag'] = value;
    final List<bool> array = temp['list']! as List<bool>;
    if (value) {
      for (int i = 0; i < array.length; i++) {
        array[i] = true;
      }
    } else {
      for (int i = 0; i < array.length; i++) {
        array[i] = false;
      }
    }
    temp['list'] = array;
    _dataList[row] = temp;
    _price(howMuch());
  }

  ///子项选择
  // ignore: avoid_positional_boolean_parameters
  void selectOne(bool value, int row, int item) {
    final List<Map<String, Object>> list = _dataList;
    final Map<String, Object> temp = list[row];
    final List<bool> array = temp["list"]! as List<bool>;
    if (value) {
      array[item] = true;
      bool res = true;
      for (final bool v in array) {
        if (!v) {
          res = false;
          break;
        }
      }
      temp["tag"] = res;
    } else {
      array[item] = false;
      temp["tag"] = false;
    }
    list[row] = temp;
    _price(howMuch());
  }
}
