import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/coupon_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

/// create by 韦斌 on 2021/8/17 16:46
/// 说明: 推广说明
@GetXRouteGetPage(
  name: UserPageKeys.promotionDescriptionPage,
  binding: CouponBinding,
)
class PromotionDescriptionPage extends StatefulWidget {
  /// 构造函数
  const PromotionDescriptionPage({Key? key}) : super(key: key);

  @override
  _PromotionDescriptionPageState createState() =>
      _PromotionDescriptionPageState();
}

class _PromotionDescriptionPageState extends State<PromotionDescriptionPage> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "推广说明",
      leadingColor: Colors.black,
      appBarColor: DSColors.white,
      backgroundColor: DSColors.white,
      titleStyle: TextStyle(
        color: DSColors.black,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      body: Container(),
    );
  }
}
