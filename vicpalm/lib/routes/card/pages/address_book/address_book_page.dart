import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/address_book_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/address_book/side_navigation_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';

import 'package:get/get.dart' as getx;
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

/// 名片-通讯录
@GetXRouteGetPage(
  name: CardPageKeys.addressBook,
  binding: AddressBookBinding,
)
class AddressBookPage extends GetView<AddressBookController> {
  /// 宽度
  final width = MediaQuery.of(getx.Get.context!).size.width;

  /// 高度
  final height = MediaQuery.of(getx.Get.context!).size.height;

  /// 交换名片
  Widget exchangeCartView() {
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(CardPageKeys.exchangeBusinessCards);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        color: DSColors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: const [
                Icon(
                  Icons.credit_card,
                  size: 32,
                  color: Colors.blue,
                ),
                SizedBox(
                  width: 12,
                ),
                DSText(
                  data: "交换名片申请",
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: DSColors.red,
              ),
              child: DSText(
                data: '99+',
                style: TextStyle(
                  fontSize: 11,
                  color: DSColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 排序视图
  Container conditionScreeningView(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      // height: 100,
      padding: const EdgeInsets.symmetric(
        vertical: 8,
      ),
      color: DSColors.white,
      child: Column(
        children: [
          Row(
            children: [
              buildExpanded(text: "名称排序"),
              buildExpanded(text: "收藏时间"),
            ],
          )
        ],
      ),
    );
  }

  ///
  Expanded buildExpanded({String? text}) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          DSText(
            data: text,
            style: TextStyle(
              color: DSColors.color_858C96,
            ),
          ),
          const Icon(
            Icons.unfold_more_outlined,
            size: 14,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DSColors.color_F8,
      body: Column(
        children: [
          const SizedBox(
            height: 3,
          ),
          exchangeCartView(),
          Padding(
            padding: const EdgeInsets.only(
              top: 1,
            ),
            child: conditionScreeningView(context),
          ),
          const Expanded(
              child: Padding(
            padding: EdgeInsets.only(
              top: 12,
            ),
            child: SideNavigationPage(),
          )),
        ],
      ),
    );
  }
}
