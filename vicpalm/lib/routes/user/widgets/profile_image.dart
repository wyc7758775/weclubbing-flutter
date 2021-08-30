import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

/// 企业和用户头像
class ProfileImage extends StatelessWidget {
  /// 初始化
  const ProfileImage({this.src, this.width = 56, this.height = 56, Key? key})
      : super(key: key);

  /// headimg头像地址
  final String? src;

  /// width
  final double? width;

  /// height
  final double? height;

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
      style: TextButton.styleFrom(primary: Colors.green),
      clipBehavior: Clip.hardEdge,
      child: Container(
        width: width,
        height: height,
        decoration: ShapeDecoration(
          color: Colors.grey,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(DSCommonStyles.spacingMd)),
          image: DecorationImage(
            fit: BoxFit.cover,
            image: NetworkImage(src!),
          ),
        ),
      ),
    );
  }
}
