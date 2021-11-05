import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/pages/check_in_enter_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';
import 'package:weclubbing_design/widgets/stepper/stepper.dart';

export 'package:com_weclubbing_vicpalm/routes/goods/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

///购物车
@GetXRouteGetPage(
    name: GoodsPageKeys.shoppingCartPage,
    binding: TemplateBinding,
    middlewares: [MustSignIn])
class ShoppingCart extends StatefulWidget {
  ///  构造
  const ShoppingCart({Key? key}) : super(key: key);

  @override
  _ShoppingCartState createState() => _ShoppingCartState();
}

class _ShoppingCartState extends State<ShoppingCart> {
  ///控制器
  final _shoppingCartController = Get.find<ShoppingCartController>();

  ///sku文字样式
  TextStyle _skuTextStyle() => TextStyle(fontSize: 10, color: DSColors.black);

  ///价格文字样式  不知道什么颜色 先用红色顶着先
  TextStyle _priceTextStyle() =>
      const TextStyle(fontSize: 18, color: Color(0xFFFF6300));

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      _shoppingCartController.shoppingCartDataList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      backgroundColor: DSColors.black26,
      titleLabel: '购物车',
      action: [
        DSTouchable(
          onPress: () {
            if (_shoppingCartController.status == '编辑') {
              _shoppingCartController.status = '完成';
              setState(() {});
            } else {
              _shoppingCartController.status = '编辑';
              setState(() {});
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
        const SizedBox(width: 15),
      ],
      body: Obx(() => getContent()),
      bottomNavigationBar: getBottom(),
    );
  }

  ///bottom
  Widget getBottom() {
    return Container(
      height: 50 + MediaQuery.of(context).padding.bottom,
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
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
          const Expanded(
            child: SizedBox(),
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
    return EasyRefresh(
        onRefresh: () async {},
        child: ListView.builder(
          itemCount: _shoppingCartController.dataList.length,
          itemBuilder: (BuildContext context, int index) {
            final List list =
                _shoppingCartController.dataList[index]["list"]! as List;
            return Column(
              children: [
                Container(
                  margin: const EdgeInsets.fromLTRB(15, 10, 15, 0),
                  decoration: BoxDecoration(
                      color: DSColors.white,
                      borderRadius: BorderRadius.circular(10.0)),
                  child: Column(
                    children: [
                      DSTouchable(
                        onPress: () {
                          Get.toNamed<dynamic>(
                              CompanyPageKeys.companyDetailsPage,
                              arguments: _shoppingCartController
                                  .cartList[index].storeCode);
                        },
                        child: Row(
                          children: [
                            SizedBox(
                              width: 50,
                              child: DSCheckbox(
                                value: _shoppingCartController.dataList[index]
                                    ["tag"]! as bool,
                                onChanged: (val) {
                                  _shoppingCartController.titleSelect(
                                      val!, index);
                                },
                              ),
                            ),
                            Container(
                              width: 15,
                              height: 15,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                image: DecorationImage(
                                    image: NetworkImage(_shoppingCartController
                                        .cartList[index].storePic!),
                                    fit: BoxFit.cover //铺满全屏
                                    ),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Flexible(
                              child: DSText(
                                data: _shoppingCartController
                                    .cartList[index].storeName,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                      ),
                      MediaQuery.removePadding(
                          context: context,
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: list.length,
                            padding: const EdgeInsets.only(top: 5, bottom: 10),
                            itemBuilder: (BuildContext context, int i) {
                              return Column(
                                children: [
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    children: [
                                      SizedBox(
                                        width: 50,
                                        child: DSCheckbox(
                                          isDisable:
                                              _shoppingCartController.status ==
                                                      '完成'
                                                  ? false
                                                  : _shoppingCartController
                                                              .cartList[index]
                                                              .items[i]
                                                              .status ==
                                                          0 ||
                                                      _shoppingCartController
                                                              .cartList[index]
                                                              .items[i]
                                                              .stock ==
                                                          0,
                                          value: (_shoppingCartController
                                                  .dataList[index]["list"]!
                                              as List)[i] as bool,
                                          onChanged: (val) {
                                            _shoppingCartController.selectOne(
                                                val!, index, i);
                                          },
                                        ),
                                      ),
                                      _merchant(index, i),
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  if (i != list.length - 1)
                                    const DSDivider(), //控制最后一个商品无分割线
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
          },
        ));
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
          const SizedBox(width: 5),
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

  ///商品item  index为商家  i为商品
  Widget _merchant(int index, int i) {
    late int num;
    late double price;
    try {
      num = int.parse(_shoppingCartController.cartList[index].items[i].num!);
      price =
          _shoppingCartController.cartList[index].items[i].price!.toDouble();
      price = price / 100;
    } catch (e) {
      e.printError();
    }
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
            arguments: _shoppingCartController.cartList[index].items[i].code);
      },
      child: SizedBox(
          width: MediaQuery.of(context).size.width - 100,
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 100,
                    height: 100,
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image(
                            image: NetworkImage(_shoppingCartController
                                .cartList[index].items[i].eventFileJson!),
                            fit: BoxFit.cover,
                            width: 100,
                            height: 100,
                          ),
                        ),
                        if (_shoppingCartController
                                    .cartList[index].items[i].status ==
                                0 ||
                            _shoppingCartController
                                    .cartList[index].items[i].stock ==
                                0)
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: DSColors.black.withOpacity(0.4)),
                            child: Center(
                              child: Text(
                                "已失效",
                                style: TextStyle(
                                    color: DSColors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          )
                      ],
                    ),
                  ),
                  Expanded(
                    // padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.fromLTRB(10, 0, 0, 8),
                          height: 25,
                          child: Text(
                            _shoppingCartController
                                .cartList[index].items[i].eventName!,
                            style: const TextStyle(fontSize: 12),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Row(
                          children: [
                            const SizedBox(width: 10),
                            Flexible(
                              child: DSText(
                                overflow: TextOverflow.ellipsis,
                                data: _shoppingCartController
                                    .cartList[index].items[i].skuName,
                                style: _skuTextStyle(),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const SizedBox(width: 10),
                            DSText(
                                data: '¥',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 10, color: DSColors.red)),
                            DSText(
                              data: price.toString(),
                              style: _priceTextStyle(),
                            ),
                            const Expanded(child: SizedBox()),
                            DSStepper(
                              disableInput: false,
                              labelSize: 16,
                              value: num,
                              min: 1,
                              max: _shoppingCartController
                                  .cartList[index].items[i].stock!
                                  .toDouble(),
                              maxMsg: '库存不足',
                              width: 90,
                              height: 20,
                              minMsg: '最小购买数量为1',
                              change: (a) {
                                _shoppingCartController.changeNum(a, index, i);
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const SizedBox(
                              width: 10,
                            ),
                            getTag(_shoppingCartController
                                .cartList[index].items[i].productTypeCodeName!),
                            const SizedBox(
                              width: 10,
                            ),
                            getTag(_shoppingCartController
                                .cartList[index].items[i].typeName!),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // const SizedBox(height: 18),
                ],
              ),
              //预留定金商品显示结束时间 新接口没有该数据
              // if (_shoppingCartController
              //         .cartList[index].items![i].productTypeCodeName ==
              //     '订金')
              //   Row(
              //     children: [
              //       const DSText(data: 'END'),
              //       const SizedBox(width: 5),
              //       DSText(
              //         data: _shoppingCartController
              //             .cartList[index].items![i].autoFinishTime
              //             .toString(),
              //       )
              //     ],
              //   ),
            ],
          )),
    );
  }
}

///获取标签
Widget getTag(String type) {
  switch (type) {
    case '到店服务':
      return Container(
        height: 15,
        padding: const EdgeInsets.fromLTRB(5, 2, 5, 0),
        decoration: BoxDecoration(
            color: DSColors.black26, borderRadius: BorderRadius.circular(10.0)),
        child: DSText(
          data: '到店商品',
          style: TextStyle(fontSize: 8, color: DSColors.blue),
        ),
      );
    case '原价':
      return Container(
        height: 15,
        padding: const EdgeInsets.fromLTRB(5, 2, 5, 0),
        decoration: BoxDecoration(
            color: DSColors.black26, borderRadius: BorderRadius.circular(10.0)),
        child: DSText(
          data: '原价商品',
          style: TextStyle(fontSize: 8, color: DSColors.red),
        ),
      );
    case '物流商品':
      return Container(
        height: 15,
        padding: const EdgeInsets.fromLTRB(5, 2, 5, 0),
        decoration: BoxDecoration(
            color: DSColors.black26, borderRadius: BorderRadius.circular(10.0)),
        child: DSText(
          data: '物流商品',
          style: TextStyle(fontSize: 8, color: DSColors.red),
        ),
      );
    case '名片商城':
      return Container(
        height: 15,
        padding: const EdgeInsets.fromLTRB(5, 2, 5, 0),
        decoration: BoxDecoration(
            color: DSColors.black26, borderRadius: BorderRadius.circular(10.0)),
        child: DSText(
          data: '名片商城',
          style: TextStyle(fontSize: 8, color: DSColors.red),
        ),
      );
    case '订金':
      return Container(
        height: 15,
        padding: const EdgeInsets.fromLTRB(5, 2, 5, 0),
        decoration: BoxDecoration(
            color: DSColors.black26, borderRadius: BorderRadius.circular(10.0)),
        child: DSText(
          data: '订金商品',
          style: TextStyle(fontSize: 8, color: DSColors.yellow_600),
        ),
      );
    default:
      return Container(
        height: 15,
        padding: const EdgeInsets.fromLTRB(5, 2, 5, 0),
        decoration: BoxDecoration(
            color: DSColors.black26, borderRadius: BorderRadius.circular(10.0)),
        child: DSText(
          data: type,
          style: TextStyle(fontSize: 8, color: DSColors.red),
        ),
      );
  }
}
