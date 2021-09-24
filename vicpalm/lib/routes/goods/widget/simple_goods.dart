import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 简单商品组件
class SimpleGoodsView extends StatelessWidget {
  ///
  const SimpleGoodsView({
    Key? key,
    this.goodsImage,
    this.goodsName,
    this.price,
    this.goodsLine = 2,
  }) : super(key: key);

  /// 商品名称
  final String? goodsName;

  /// 价格
  final String? price;

  /// 商品图片
  final String? goodsImage;

  /// 商品名称显示行数
  final int goodsLine;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                  child: AspectRatio(
                aspectRatio: 1,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12)),
                  child: goodsImage != null && goodsImage!.isNotEmpty
                      ? DSImage.network(
                          goodsImage!,
                          fit: BoxFit.cover,
                        )
                      : const SizedBox.shrink(),
                ),
              ))
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              children: [
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                        child: DSText(
                      data: goodsName,
                      style:
                          TextStyle(fontSize: 15, color: DSColors.color_27292B),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ))
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    DSText(
                      data: "￥",
                      style:
                          TextStyle(color: DSColors.color_FF3B30, fontSize: 13),
                    ),
                    DSText(
                      data: price,
                      style:
                          TextStyle(color: DSColors.color_FF3B30, fontSize: 18),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
