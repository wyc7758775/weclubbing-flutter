import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/shopping_cart/bindings/shopping_cart_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/shopping_cart/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/shopping_cart/pages/commodity_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';

///购物车
@GetXRouteGetPage(name: HomePageKeys.shoppingCart, binding: ShoppingCartBinding)
class ShoppingCart extends StatefulWidget {
  @override
  _ShoppingCartState createState() => _ShoppingCartState();
}

class _ShoppingCartState extends State<ShoppingCart> {
  final ShoppingCartController _shoppingCartController =
      Get.put(ShoppingCartController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print(_shoppingCartController.map);
  }

  var map1 = <int, bool>{
    0: false,
    1: false,
    2: false,
    3: false,
  };
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 244, 244, 244),
      appBar: const DSNavBar(
        leading: DSIcon(
          icon: DSIcons.arrowLeft,
          size: 22,
          color: Colors.black,
        ),
        title: DSText(
          data: '购物车',
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          DSText(
            data: '编辑',
            style: TextStyle(color: Colors.black26),
          ),
          SizedBox(
            width: 15,
          ),
        ],
      ),
      body: ListView(
        children: [
          _merchant(2, 0),
          _merchant(3, 1),
          _merchant(1, 2),
          _merchant(4, 3),
        ],
      ),
      bottomNavigationBar: Container(
        height: 50,
        color: Colors.white,
        child: Row(
          children: [
            SizedBox(
              width: 50,
              child: Obx(
                () => DSCheckbox(
                  value: _shoppingCartController.map[0]!,
                  onChanged: (a) {
                    _shoppingCartController.map.forEach((key, value) {
                      _shoppingCartController.map[key] = a!;
                    });
                    print('点击全选');
                    print(_shoppingCartController.map);
                    setState(() {});
                  },
                ),
              ),
            ),
            const DSText(data: '全选'),
            Expanded(
              child: Container(),
            ),
            const DSText(data: '合计：'),
            const DSText(data: '¥0'),
            DSButton(
              child: Container(
                color: Colors.blue,
                child: const DSText(data: '立即结算'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _merchant(int count, int itemId) {
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 7, 10, 7),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(20.0)),
        color: Colors.white,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Obx(
                () => SizedBox(
                  width: 50,
                  child: DSCheckbox(
                    value: _shoppingCartController.map[itemId]!,
                    onChanged: (val) {
                      _shoppingCartController.map[itemId] = val!;
                      print('_shoppingCartControllermap');
                      print(_shoppingCartController.map);
                      setState(() {});
                    },
                    // isDisable: true,
                    // disableView: Container(),
                  ),
                ),
              ),
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  image: const DecorationImage(
                      image: NetworkImage(
                          "https://www.itying.com/images/flutter/2.png"),
                      fit: BoxFit.cover //铺满全屏
                      ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              const DSText(data: 'title'),
            ],
          ),
          Container(
            margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
            child: CommodityItem(
              isSelect: _shoppingCartController.map[itemId],
              itemId: itemId,
              count: count,
              select: (map) {
                // map1[itemId] = false;
                map?.forEach((key, value) {
                  int id = key;
                  var newmap = map[id];
                  print('return ');
                  print(newmap);
                });
                // setState(() {});
              },
            ),
          ),
        ],
      ),
    );
  }
}
