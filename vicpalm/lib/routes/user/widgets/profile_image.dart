import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

/// 企业和用户头像
class ProfileImage extends StatelessWidget {
  /// 初始化
  const ProfileImage({
    this.src,
    this.width = 56,
    this.height = 56,
    this.borderRadius = 12,
    Key? key,
  }) : super(key: key);

  /// headimg头像地址
  final String? src;

  /// width
  final double? width;

  /// height
  final double? height;

  ///
  final double borderRadius;

  // todo: 天骄替换src == '' 或者为空的时候的占位图标
  @override
  Widget build(BuildContext context) {
    if (src == null) {
      return const SizedBox.shrink();
    }
    return DSTouchable(
      onPress: () {
        // Get.to<ShoppingCart>(ShoppingCart());
      },
      child: Container(
        height: width,
        width: height,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              src!,
            ),
            fit: BoxFit.cover,
          ),
          border: Border.all(
            color: DSColors.white,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}
