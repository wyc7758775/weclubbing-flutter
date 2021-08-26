import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/address_book/exchange_business_cards_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/coupon_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/income/income_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/manage/manage_page.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/8/16 16:40
/// 说明: 优惠券
@GetXRouteGetPage(
  name: UserPageKeys.couponPage,
  binding: CouponBinding,
)
class CouponPage extends StatefulWidget {
  /// 构造函数
  const CouponPage({Key? key}) : super(key: key);

  @override
  _CouponPageState createState() => _CouponPageState();
}

class _CouponPageState extends State<CouponPage> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "优惠券",
      leadingColor: Colors.black,
      appBarColor: DSColors.white,
      titleStyle: TextStyle(
        color: DSColors.black,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      body: Container(),
    );
  }
}
