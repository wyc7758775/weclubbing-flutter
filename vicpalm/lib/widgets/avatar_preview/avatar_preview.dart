import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/simple_images.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 单张图片
class AvatarPreview extends StatelessWidget {
  /// 初始化
  const AvatarPreview({
    this.src,
    this.width = 56,
    this.height = 56,
    this.borderRadius,
    this.isPreview = false,
    Key? key,
  }) : super(key: key);

  /// headimg头像地址
  final String? src;

  /// width
  final double? width;

  /// height
  final double? height;

  ///
  final double? borderRadius;

  /// 是否可以语言
  final bool isPreview;

  // todo: 天骄替换src == '' 或者为空的时候的占位图标
  @override
  Widget build(BuildContext context) {
    if (src == null) {
      return const SizedBox.shrink();
    }
    final curBorderRadius = borderRadius ?? Get.context!.wbSize.s12;
    return DSTouchable(
      onPress: onTap,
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
          borderRadius: BorderRadius.circular(curBorderRadius),
        ),
      ),
    );
  }

  ///
  void onTap() {
    if (!isPreview) return;
    showMaterialModalBottomSheet<void>(
      backgroundColor: Colors.transparent,
      enableDrag: false,
      context: Get.context!,
      builder: (_) => SimpleImages(
        props: SimpleImagesProps(images: [src!], index: 0),
      ),
    );
  }
}
