import 'package:flutter/material.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// create by 韦斌 on 2021/12/28 17:30
/// 说明: 图片和视频占位图
class ImgAndVideoPage extends StatelessWidget {
  /// 图片和视频占位图
  const ImgAndVideoPage({
    this.type = "image",
    Key? key,
  }) : super(key: key);

  /// 类型
  final String type;

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: (MediaQuery.of(context).size.width - 16 * 4) / 3,
      // height: (MediaQuery.of(context).size.width - 16 * 4) / 3,
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: context.color_primary,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            type == "image"
                ? Icons.image_outlined
                : Icons.smart_display_outlined,
            color: context.color_primary,
          ),
          const SizedBox(
            height: 5,
          ),
          Text(
            type == "image" ? "图片" : "视频",
            style: TextStyle(
              color: context.color_primary,
            ),
          ),
        ],
      ),
    );
  }
}
