import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/services/shopping_cart_service.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///购物车控制器
class ShoppingCartController extends GetxController with ShoppingCartService {
  ///构造
  ShoppingCartController();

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

  ///购物车数量
  final _count = ''.obs;

  ///取值
  String get count => _count.value;

  ///赋值
  set count(String val) {
    _count(val);
  }

  ///商品列表
  final _dataList = <Map<String, Object>>[].obs;

  ///取值
  List<Map<String, Object>> get dataList => _dataList;

  ///赋值
  set dataList(List<Map<String, Object>> value) {
    _dataList(value);
  }

  ///  是否选择了商品
  final isChoose = false.obs;

  ///  列表控制器
  final listController = DSListController<Map<String, Object>>();

  ///初始化
  @override
  Future<void> onInit() async {
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {
    Future.delayed(Duration.zero, () {
      getCount().then((value) {
        _count(value);
      });
    });
  }

  ///刷新购物车列表
  Future<void> shoppingCartDataList() async {
    ///初始化购物车
    cartList = await getShoppingCartList();
    _dataList.clear();
    isChoose(false);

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
    // _dataList.assignAll(_dataList.toList());
  }

  ///移除购物车  商品
  Future<void> removeCommodity() async {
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
    if (ids.isNotEmpty) {
      final _result = await delShoppingCartList(ids);
      DSToast.show(text: _result.message);
    }

    listController.silentRefresh();
    await shoppingCartDataList();
    await init();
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
        if (temp.isNotEmpty) {
          final ShoppingCartEntity entity = ShoppingCartEntity();
          entity.items = temp;
          entity.storeName = _info.storeName;
          entity.count = temp.length;
          entity.storeCode = _info.storeCode;
          entity.storePic = _info.storePic;
          chooseList.add(entity);
        }
      }
    }
    if (chooseList.isNotEmpty) {
      Get.toNamed<dynamic>(OrderPageKeys.orderMake, arguments: chooseList);
    } else {
      DSToast.show(text: "未选中商品");
      return;
    }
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
    if (status == "完成") {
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
      value ? isChoose(true) : isChoose(check());
    } else {
      for (int i = 0; i < _dataList.length; i++) {
        final Map<String, Object> temp = _dataList[i];

        final List<bool> list = temp["list"]! as List<bool>;
        for (int j = 0; j < list.length; j++) {
          if (cartList[i].items[j].status == 0 ||
              cartList[i].items[j].stock == 0) {
            selectOne(false, i, j);
          } else {
            selectOne(value, i, j);
          }
          // list[j] = value;
        }
        temp["list"] = list;
        _dataList[i] = temp;
      }
      _price(howMuch());
      value ? isChoose(true) : isChoose(check());
    }
  }

  ///全选，反选
  void changeAll1(bool value) {
    for (int i = 0; i < _dataList.length; i++) {
      final Map<String, Object> temp = _dataList[i];

      final List<bool> list = temp["list"]! as List<bool>;
      for (int j = 0; j < list.length; j++) {
        if (cartList[i].items[j].status == 0 ||
            cartList[i].items[j].stock == 0) {
          selectOne(false, i, j);
        } else {
          selectOne(value, i, j);
        }
        // list[j] = value;
      }
      temp["list"] = list;
      _dataList[i] = temp;
    }
    _price(howMuch());
    value ? isChoose(true) : isChoose(check());
  }

  ///更改数量
  void changeNum(String number, int index, int i) {
    final map = _dataList[index];
    final itemList = map['items']! as List<ShoppingCartItems>;
    itemList[i].num = number;
    upShoppingCartNum(itemList[i].code ?? '', int.parse(number));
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
    value ? isChoose(true) : isChoose(check());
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
    value ? isChoose(true) : isChoose(check());
  }

  ///  是否选择
  bool check() {
    for (var list in dataList) {
      if (list['tag'] as bool) {
        return true;
      }
      if ((list['list'] as List<bool>).isNotEmpty) {
        for (var item in (list['list'] as List<bool>)) {
          if (item) {
            return true;
          }
        }
      }
    }
    return false;
  }
}
