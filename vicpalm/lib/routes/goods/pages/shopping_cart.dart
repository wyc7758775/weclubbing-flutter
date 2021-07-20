import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';
import 'package:weclubbing_design/widgets/stepper/stepper.dart';

///购物车
@GetXRouteGetPage(
    name: GoodsPageKeys.shoppingCartPage, binding: TemplateBinding)
class ShoppingCart extends StatefulWidget {
  @override
  _ShoppingCartState createState() => _ShoppingCartState();
}

class _ShoppingCartState extends State<ShoppingCart> {
  ///控制器
  final _shoppingCartController = Get.put(ShoppingCartController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DSColors.black26,
      appBar: getAppBar(),
      body: getContent(),
      bottomNavigationBar: getBottom(),
    );
  }

  ///appbar
  PreferredSizeWidget getAppBar() {
    return DSNavBar(
      leading: DSTouchable(
        onPress: () {
          Navigator.pop(context);
        },
        child: DSIcon(
          icon: DSIcons.arrowLeft,
          size: 22,
          color: DSColors.black,
        ),
      ),
      title: DSText(
        data: '购物车',
        style: TextStyle(color: DSColors.black),
      ),
      actions: [
        DSTouchable(
          onPress: () {
            if (_shoppingCartController.status == '编辑') {
              _shoppingCartController.status = '完成';
            } else {
              _shoppingCartController.status = '编辑';
            }
          },
          child: Obx(
            () => DSText(
              data: _shoppingCartController.status,
              style: TextStyle(
                  color: _shoppingCartController.status == '完成'
                      ? DSColors.blue
                      : DSColors.black9),
            ),
          ),
        ),
        const SizedBox(
          width: 15,
        ),
      ],
    );
  }

  ///bottom
  Widget getBottom() {
    return Container(
      height: 50,
      color: DSColors.white,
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
          Obx(
            () => getBottomContent(),
          ),
        ],
      ),
    );
  }

  ///body
  Widget getContent() {
    return ListView.builder(
      itemCount: _shoppingCartController.dataList.length,
      itemBuilder: (BuildContext context, int index) {
        return Obx(() {
          final List list =
              _shoppingCartController.dataList[index]["list"]! as List;
          return Column(
            children: [
              Container(
                margin: const EdgeInsets.fromLTRB(15, 10, 15, 0),
                decoration: BoxDecoration(
                    color: DSColors.white,
                    borderRadius: BorderRadius.circular(20.0)),
                child: Column(
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 50,
                          child: DSCheckbox(
                            value: _shoppingCartController.dataList[index]
                                ["tag"]! as bool,
                            onChanged: (val) {
                              _shoppingCartController.titleSelect(val!, index);
                            },
                          ),
                        ),
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(5), //实现圆形图片的方式一：   有些麻烦
                            image: const DecorationImage(
                                image: NetworkImage(
                                    "https://www.itying.com/images/flutter/2.png"),
                                fit: BoxFit.cover //铺满全屏
                                ),
                          ),
                        ),
                        DSText(
                          data: _shoppingCartController.dataList[index]
                              .toString(),
                        )
                      ],
                    ),
                    MediaQuery.removePadding(
                        context: context,
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: list.length,
                          padding: const EdgeInsets.only(top: 10, bottom: 10),
                          itemBuilder: (BuildContext context, int i) {
                            return Row(
                              children: [
                                SizedBox(
                                  width: 50,
                                  child: DSCheckbox(
                                    value:
                                        (_shoppingCartController.dataList[index]
                                            ["list"]! as List)[i] as bool,
                                    onChanged: (val) {
                                      _shoppingCartController.selectOne(
                                          val!, index, i);
                                    },
                                  ),
                                ),
                                _merchant(),
                              ],
                            );
                          },
                        )),
                  ],
                ),
              ),
              getFit(index),
            ],
          );
        });
      },
    );
  }

  ///底部空间，listview滑到底后显示
  Widget getFit(int index) {
    if (_shoppingCartController.dataList.length - 1 == index) {
      return Container(
        height: 20,
      );
    } else {
      return Container();
    }
  }

  ///右下角结算模块
  Widget getBottomContent() {
    if (_shoppingCartController.status == '编辑') {
      return Row(
        children: [
          const DSText(data: '合计： '),
          Obx(
            () => DSText(
              data: '¥  ${_shoppingCartController.price}',
              style: TextStyle(
                color: DSColors.blue,
              ),
            ),
          ),
          DSButton(
            padding: const EdgeInsets.fromLTRB(30, 0, 30, 0),
            type: DSButtonType.primary,
            size: DSButtonSize.large,
            mainAxisSize: MainAxisSize.max,
            text: "立即结算",
            onPress: () {
              _shoppingCartController.pay();
            },
          ),
          const SizedBox(
            width: 10,
          ),
        ],
      );
    } else {
      return Row(
        children: [
          Container(
            width: 100,
            height: 30,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(4.0)),
              border: Border.all(color: DSColors.black9),
            ),
            child: DSTouchable(
                onPress: () {
                  _shoppingCartController.removeCommodity();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DSIcon(
                      icon: DSIcons.delete,
                      color: DSColors.black9,
                    ),
                    DSText(
                      data: '移除购物车',
                      style: TextStyle(
                        color: DSColors.black9,
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                  ],
                )),
          ),
          const SizedBox(
            width: 20,
          ),
        ],
      );
    }
  }

  ///商品item
  Widget _merchant() {
    return Row(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20), //实现圆形图片的方式一：   有些麻烦
            image: const DecorationImage(
                image:
                    NetworkImage("https://www.itying.com/images/flutter/2.png"),
                fit: BoxFit.cover //铺满全屏
                ),
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(0, 0, 20, 8),
                width: 150,
                child:
                    const Text('标题标题标题标题标题标题', overflow: TextOverflow.ellipsis),
              ),
              const DSText(
                data: '标签',
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const DSText(
                    data: '价格',
                  ),
                  const SizedBox(
                    width: 70,
                  ),
                  DSStepper(
                    labelSize: 16,
                    min: 1,
                    width: 90,
                    height: 25,
                    minMsg: '最小购买数量为1',
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const DSText(
                    data: '价格',
                  ),
                  Container(
                    width: 10,
                  ),
                  const DSText(
                    data: '标签',
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
