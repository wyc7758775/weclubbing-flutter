import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/shopping_cart/controllers/shopping_cart_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';

///购物车
@GetXRouteGetPage(name: HomePageKeys.shoppingCart, binding: TemplateBinding)
class ShoppingCart extends StatefulWidget {
  @override
  _ShoppingCartState createState() => _ShoppingCartState();
}

class _ShoppingCartState extends State<ShoppingCart> {
  final ShoppingCartController _shoppingCartController =
      Get.put(ShoppingCartController());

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
      body: getContent(),
      bottomNavigationBar: Container(
        height: 50,
        color: Colors.white,
        child: Row(
          children: [
            SizedBox(
              width: 50,
              child: Obx(
                () => DSCheckbox(
                  value: _shoppingCartController.getAllState(),
                  onChanged: (a) {
                    _shoppingCartController.changeAll(a!);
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

  Widget getContent() {
    return ListView.builder(
      itemCount: _shoppingCartController.dataList.length,
      itemBuilder: (BuildContext context, int index) {
        return Obx(() {
          final List list =
              _shoppingCartController.dataList[index]["list"]! as List;
          return Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 50,
                    child: DSCheckbox(
                      value: _shoppingCartController.dataList[index]["tag"]!
                          as bool,
                      onChanged: (val) {
                        _shoppingCartController.titleSelect(val!, index);
                      },
                    ),
                  ),
                  DSText(
                    data: "标题    " +
                        index.toString() +
                        "    " +
                        _shoppingCartController.dataList[index].toString(),
                  )
                ],
              ),
              MediaQuery.removePadding(
                  context: context,
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: list.length,
                    itemBuilder: (BuildContext context, int i) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SizedBox(
                            width: 50,
                            child: DSCheckbox(
                              value: (_shoppingCartController.dataList[index]
                                  ["list"]! as List)[i] as bool,
                              onChanged: (val) {
                                print('val row i  $val $index $i');
                                _shoppingCartController.selectOne(
                                    val!, index, i);
                              },
                            ),
                          ),
                          DSText(
                            data: "子组件    " +
                                index.toString() +
                                "    " +
                                _shoppingCartController.dataList[index]
                                    .toString(),
                          )
                        ],
                      );
                    },
                  )),
            ],
          );
        });
      },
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
              Obx(() {
                return SizedBox(
                  width: 50,
                  child: DSCheckbox(
                    value: _shoppingCartController.map[itemId]!,
                    onChanged: (val) {
                      final temp = _shoppingCartController.map;
                      temp[itemId] = val!;
                      _shoppingCartController.map = temp;
                    },
                  ),
                );
              }),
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
        ],
      ),
    );
  }
}
