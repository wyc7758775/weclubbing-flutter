import 'package:com_weclubbing_vicpalm/routes/shopping_cart/pages/shopping_cart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';

/// 企业和用户头像
class ProfileImage extends StatelessWidget {
  /// 初始化
  const ProfileImage(this.src, {this.width, this.height, Key? key})
      : super(key: key);

  /// headimg头像地址
  final String src;

  /// width
  final double? width;

  /// height
  final double? height;

  @override
  Widget build(BuildContext context) {
    return DSTouchable(
        onPress: () {
          Get.to<ShoppingCart>(ShoppingCart());
        },
        style: TextButton.styleFrom(primary: Colors.green),
        clipBehavior: Clip.hardEdge,
        child: Container(
            width: 56,
            height: 56,
            decoration: ShapeDecoration(
                color: Colors.grey,
                shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(DSCommonStyles.spacingMd)),
                image: DecorationImage(
                    fit: BoxFit.cover, image: NetworkImage(src)))));
  }
}
