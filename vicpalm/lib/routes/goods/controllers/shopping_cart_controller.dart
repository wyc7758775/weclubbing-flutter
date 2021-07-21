import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_response.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/services/shopping_cart_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///购物车控制器
class ShoppingCartController extends GetxController with ShoppingCartService {
  ///构造
  ShoppingCartController();

  ///用户控制器
  final _userController = UserController();

  ///购物车信息
  final _cartList = ShoppingCartResponse(true, '', '', <Data>[]).obs;

  ///取值
  ShoppingCartResponse get cartList => _cartList.value;

  ///赋值
  set cartList(ShoppingCartResponse shoppingCartResponse) {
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
  final _price = 10.00.obs;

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
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {
    ///初始化购物车
    if (_userController.userInfo.id != '') {
      cartList = await getShoppingCartList(_userController.userInfo.id!);
      // await getShoppingCartList(_userController.userInfo.id!);
    } else {
      DSToast.show(text: '请先登录');
    }

    ///初始化列表
    for (int i = 0; i < cartList.data!.length; i++) {
      final List<bool> list = [];
      final List<Items> itemsList = [];
      for (int j = 0; j < cartList.data![i].count!; j++) {
        list.add(false);
        itemsList.add(cartList.data![i].items![j]);
      }
      final Map<String, Object> temp = {
        "tag": false,
        "list": list,
        "items": itemsList,
      };
      _dataList.add(temp);
      print(_dataList);
    }
  }

  ///移除购物车  商品
  Future<bool> removeCommodity() async {
    // print(_dataList);
    return true;
  }

  ///立即结算
  void pay() {
    // getCartList('13687877147');
    // print(dataList);
    // print('立即结算');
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
    _price(100.24);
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
  }
}
