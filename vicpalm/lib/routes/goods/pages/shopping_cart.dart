import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/pages/check_in_enter_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';
import 'package:weclubbing_design/widgets/stepper/stepper.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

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
  /// 控制器
  final _shoppingCartController = Get.find<ShoppingCartController>();

  /// sku文字样式
  TextStyle _skuTextStyle() => TextStyle(fontSize: 12, color: DSColors.black6);

  /// 商品标题文字样式 产品
  TextStyle get productStyle => context.t14.fw600;

  /// 商家名称样式
  TextStyle get titleStyle => TextStyle(fontSize: 12, color: DSColors.black3);

  /// 价格文字样式
  TextStyle get _priceText =>
      TextStyle(fontSize: 18, color: DSColors.color_FF6300);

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
            } else {
              _shoppingCartController.status = '编辑';
            }
            _shoppingCartController.changeAll(false);
            setState(() {});
          },
          child: Obx(
            () => DSText(
              data: _shoppingCartController.status,
              style: TextStyle(
                  fontSize: 15,
                  color: _shoppingCartController.status == '完成'
                      ? DSColors.blue
                      : DSColors.black9),
            ),
          ),
        ),
        const SizedBox(width: 4),
      ],
      body: getContent(),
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
          Text(
            '全选',
            style: TextStyle(fontSize: 14, color: DSColors.color_27292B),
          ),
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
    return DSList.list(
      requestNetworkData: (int page) async {
        await _shoppingCartController.shoppingCartDataList();
        return DSListRequestNetworkResult<Map<String, Object>>(
          noMore: true,
          data: _shoppingCartController.dataList,
        );
      },
      listController: _shoppingCartController.listController,
      itemBuilder: (Map<String, Object>? item, int index) {
        final List list = (item!["list"]! as List).obs;
        return Column(
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(15, 10, 15, 0),
              decoration: BoxDecoration(
                  color: DSColors.white,
                  borderRadius: BorderRadius.circular(10.0)),
              child: Column(
                children: [
                  SizedBox(
                    height: 34,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                            margin: const EdgeInsets.fromLTRB(8, 8, 0, 0),
                            width: 24,
                            height: 24,
                            child: Obx(() =>
                                _shoppingCartController.dataList.isNotEmpty
                                    ? DSCheckbox(
                                        value: _shoppingCartController
                                            .dataList[index]["tag"]! as bool,
                                        isDisable: titleEnable(index),
                                        padding: EdgeInsets.zero,
                                        onChanged: (val) {
                                          _shoppingCartController.titleSelect(
                                              val!, index);
                                        },
                                      )
                                    : Container())),
                        Container(
                          padding: const EdgeInsets.fromLTRB(8, 8, 4, 0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: DSImage.network(
                                _shoppingCartController
                                    .cartList[index].storePic!,
                                width: 18,
                                height: 18,
                                fit: BoxFit.cover //铺满全屏
                                ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.only(top: 9),
                            child: DSTouchable(
                              onPress: () {
                                Get.toNamed<dynamic>(
                                    CompanyPageKeys.companyDetailsPage,
                                    arguments: _shoppingCartController
                                        .cartList[index].storeCode);
                              },
                              child: Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      _shoppingCartController
                                              .cartList[index].storeName ??
                                          "",
                                      style: context.t13,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  DSImage.asset(
                                    "assets/images/icon_forward@3x.png",
                                    width: 4,
                                    height: 7,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  MediaQuery.removePadding(
                    removeTop: true,
                    removeBottom: true,
                    context: context,
                    child: Obx(() => ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: list.length,
                          // padding: const EdgeInsets.only(bottom: 10),
                          itemBuilder: (BuildContext context, int i) {
                            return Column(
                              children: [
                                // const SizedBox(height: 10),
                                Row(
                                  children: [
                                    Container(
                                        margin: const EdgeInsets.fromLTRB(
                                            8, 0, 8, 0),
                                        width: 24,
                                        height: 24,
                                        child: Obx(
                                          () =>
                                              _shoppingCartController
                                                      .cartList[index]
                                                      .items
                                                      .isNotEmpty
                                                  ? DSCheckbox(
                                                      padding: EdgeInsets.zero,
                                                      isDisable: _shoppingCartController
                                                                  .status ==
                                                              '完成'
                                                          ? false
                                                          : _shoppingCartController
                                                                      .cartList[
                                                                          index]
                                                                      .items[i]
                                                                      .status ==
                                                                  0 ||
                                                              _shoppingCartController
                                                                      .cartList[
                                                                          index]
                                                                      .items[i]
                                                                      .stock ==
                                                                  0,
                                                      value: _shoppingCartController
                                                              .dataList.isEmpty
                                                          ? false
                                                          : (_shoppingCartController
                                                                          .dataList[index]
                                                                      [
                                                                      "list"] ==
                                                                  null)
                                                              ? false
                                                              : (_shoppingCartController.dataList[index]
                                                                              ["list"]
                                                                          as List)
                                                                      .isEmpty
                                                                  ? false
                                                                  : ((_shoppingCartController
                                                                              .dataList[index]
                                                                          [
                                                                          "list"])
                                                                      as List)[i] as bool,
                                                      onChanged: (val) {
                                                        _shoppingCartController
                                                            .selectOne(
                                                                val!, index, i);
                                                      },
                                                    )
                                                  : Container(),
                                        )),
                                    _merchant(index, i),
                                  ],
                                ),
                                // const SizedBox(height: 10),
                                if (i != list.length - 1)
                                  const DSDivider(), //控制最后一个商品无分割线
                              ],
                            );
                          },
                        )),
                  )
                ],
              ),
            ),
            getFit(index),
          ],
        );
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
          Text(
            '合计：',
            style: TextStyle(fontSize: 14, color: DSColors.color_27292B),
          ),
          Obx(
            () => DSText(
              data:
                  '¥ ${_shoppingCartController.price == 0 ? "0" : _shoppingCartController.price}',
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
          Obx(() => Container(
                width: 96,
                height: 36,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(18.0)),
                  border: Border.all(
                      color: _shoppingCartController.isChoose.value
                          ? DSColors.main_color_blue
                          : DSColors.black6),
                ),
                child: DSTouchable(
                    onPress: () {
                      _shoppingCartController.isChoose.value
                          ? _shoppingCartController.removeCommodity()
                          : null;
                    },
                    child: Text(
                      '移出购物车',
                      style: TextStyle(
                          fontSize: 14,
                          color: _shoppingCartController.isChoose.value
                              ? DSColors.main_color_blue
                              : DSColors.color_858C96),
                    )),
              )),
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
        if (_shoppingCartController.cartList[index].items[i].status == 0 ||
            _shoppingCartController.cartList[index].items[i].stock == 0) {
          DSToast.show(text: '商品已失效无法查看');
        } else {
          Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage, parameters: {
            "code":
                _shoppingCartController.cartList[index].items[i].eventCode ?? ""
          });
        }
      },
      child: Container(
          padding: const EdgeInsets.only(top: 8, bottom: 16),
          width: MediaQuery.of(context).size.width - 100,
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 90,
                    height: 90,
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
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
                            width: 90,
                            height: 90,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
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
                          padding: const EdgeInsets.fromLTRB(12, 0, 0, 4),
                          height: 25,
                          child: Text(
                            _shoppingCartController
                                .cartList[index].items[i].eventName!,
                            style: productStyle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Row(
                          children: [
                            const SizedBox(width: 12),
                            Flexible(
                              child: Text(
                                _shoppingCartController
                                        .cartList[index].items[i].skuName ??
                                    "",
                                overflow: TextOverflow.ellipsis,
                                style: _skuTextStyle(),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 7),
                        Row(
                          children: [
                            const SizedBox(width: 12),
                            getTag(_shoppingCartController
                                .cartList[index].items[i].productTypeCodeName!),
                            const SizedBox(width: 4),
                            getTag(_shoppingCartController
                                .cartList[index].items[i].typeName!),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const SizedBox(width: 10),
                            Text('¥',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 12,
                                    color: DSColors.color_FF6300)),
                            Text(price.toString(), style: _priceText),
                            const Expanded(child: SizedBox()),
                            DSStepper(
                              disable: _shoppingCartController.cartList[index]
                                              .items[i].status ==
                                          0 ||
                                      _shoppingCartController
                                              .cartList[index].items[i].stock ==
                                          0
                                  ? false
                                  : true,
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
                                _shoppingCartController.cartList[index].items[i]
                                                .status ==
                                            0 ||
                                        _shoppingCartController.cartList[index]
                                                .items[i].stock ==
                                            0
                                    ? null
                                    : _shoppingCartController.changeNum(
                                        a, index, i);
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // const SizedBox(height: 18),
                ],
              ),
              // 预留定金商品显示结束时间 新接口没有该数据
              if (_shoppingCartController
                      .cartList[index].items[i].productTypeCodeName ==
                  '订金')
                Row(
                  children: [
                    Container(
                        padding: const EdgeInsets.only(left: 5, right: 5),
                        decoration: BoxDecoration(
                            color: DSColors.black9,
                            borderRadius: BorderRadius.circular(4.0)),
                        child: Text('END',
                            style: TextStyle(color: DSColors.black3))),
                    const SizedBox(width: 5),
                    Text(
                      DateTime.fromMillisecondsSinceEpoch(
                              _shoppingCartController
                                      .cartList[index].items[i].eventEndTime ??
                                  0)
                          .format(format: "yyyy年MM月dd日HH:mm"),
                      style: TextStyle(color: DSColors.black6, fontSize: 12),
                    )
                  ],
                ),
            ],
          )),
    );
  }

  ///  标题是否禁用
  bool titleEnable(int index) {
    if (_shoppingCartController.status == '完成') {
      return false;
    }
    var tag = 0;
    var item = _shoppingCartController.dataList[index]["items"]
        as List<ShoppingCartItems>;
    for (var list in item) {
      //只要有一个子项可以选择就可用
      if (list.status != 0 && list.stock != 0) {
        return false;
      }
      (list.status == 0 || list.stock == 0) ? tag++ : null;
      if (tag == item.length) {
        return true;
      }
    }
    return true;
  }
}

///获取标签
Widget getTag(String type) {
  switch (type) {
    case '到店服务':
      return Container(
        height: 18,
        alignment: Alignment.center,
        padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
        decoration: BoxDecoration(
            color: DSColors.black26, borderRadius: BorderRadius.circular(9.0)),
        child: Text(
          '到店商品',
          style: TextStyle(fontSize: 11, color: DSColors.blue),
        ),
      );
    case '原价':
      return Container(
        height: 18,
        alignment: Alignment.center,
        padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
        decoration: BoxDecoration(
            color: const Color.fromARGB(255, 255, 99, 0),
            borderRadius: BorderRadius.circular(9.0)),
        child: Text(
          '原价商品',
          style: TextStyle(fontSize: 11, color: DSColors.color_FF6300),
        ),
      );
    case '物流商品':
      return Container(
        height: 18,
        alignment: Alignment.center,
        padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
        decoration: BoxDecoration(
            color: DSColors.black26, borderRadius: BorderRadius.circular(9.0)),
        child: Text(
          '物流商品',
          style: TextStyle(fontSize: 11, color: DSColors.main_color_blue),
        ),
      );
    case '名片商城':
      return Container(
        height: 18,
        alignment: Alignment.center,
        padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
        decoration: BoxDecoration(
            color: DSColors.black26, borderRadius: BorderRadius.circular(9.0)),
        child: Text(
          '名片商城',
          style: TextStyle(fontSize: 11, color: DSColors.red),
        ),
      );
    case '订金':
      return Container(
        height: 18,
        alignment: Alignment.center,
        padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
        decoration: BoxDecoration(
            color: DSColors.black26, borderRadius: BorderRadius.circular(9.0)),
        child: Text(
          '订金商品',
          style: TextStyle(fontSize: 11, color: DSColors.yellow_600),
        ),
      );
    default:
      return Container(
        height: 18,
        padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: DSColors.black26, borderRadius: BorderRadius.circular(9.0)),
        child: DSText(
          data: type,
          style: TextStyle(fontSize: 11, color: DSColors.red),
        ),
      );
  }
}
