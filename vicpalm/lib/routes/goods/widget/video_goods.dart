import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/widgets/tag_type_goods/tag_type_goods.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 带视频商品组件
class VideoGoodsView extends StatelessWidget {
  ///
  const VideoGoodsView({
    Key? key,
    this.goodsImage,
    this.goodsName,
    this.price,
    this.companyImage,
    this.companyName,
    this.logistics,
    this.originalPrice,
    this.typeCode,
    this.typeCodeName,
    this.videoUrl,
    this.goodsLine = 2,
    this.goodsProductType,
  }) : super(key: key);

  /// 商品名称
  final String? goodsName;

  /// 价格
  final String? price;

  /// 原价
  final String? originalPrice;

  /// 商品图片
  final String? goodsImage;

  /// 企业图片
  final String? companyImage;

  /// 企业名称
  final String? companyName;

  /// 视频路径
  final String? videoUrl;

  /// 物流标签
  final String? logistics;

  /// 活动标签
  final String? typeCode;

  /// 打折？我不知道是啥，村哥的组件用的
  final String? goodsProductType;

  /// 活动标签名字
  final String? typeCodeName;

  /// 商品名称显示行数
  final int goodsLine;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 8),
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
                  // Hero(
                  //   tag: goodsImage!,
                  //   child: DSImage.network(
                  //     goodsImage ?? "",
                  //     fit: BoxFit.cover,
                  //   ),
                  // ),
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
                      maxLines: goodsLine,
                      overflow: TextOverflow.ellipsis,
                    ))
                  ],
                ),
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
                Container(
                  margin: const EdgeInsets.only(top: 4, bottom: 9),
                  child: Row(
                    children: [
                      TagTypeGoods(
                        goodsPay: typeCode,
                        addressType: logistics,
                        typeCode: goodsProductType,
                      ),
                      // getLogistics(),
                      // getActivity(),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 6),
                      child: ClipRRect(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(9)),
                        child: companyImage != null && companyImage!.isNotEmpty
                            ? DSImage.network(
                                companyImage!,
                                width: 18,
                                height: 18,
                                fit: BoxFit.cover,
                              )
                            : const SizedBox.shrink(),
                      ),
                    ),
                    Expanded(
                      child: DSText(
                        data: companyName,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                            fontSize: 12, color: DSColors.color_858C96),
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  /// 物流标签
  Widget getLogistics() {
    String title = "";
    Color color = Colors.white;

    if (logistics == null) {
      return const SizedBox.shrink();
    }

    if (logistics == "virtual") {
      title = "虚拟物品";
      color = const Color(0xffFFB74D);
    } else if (logistics == "deposit") {
      title = "定金商品";
      color = const Color(0xffFFB74D);
    } else if (logistics == "logistics") {
      title = "物流商品";
      color = const Color(0xffFF6F00);
    } else if (logistics == "service") {
      title = "到店商品";
      color = const Color(0xff2E6DFF);
    } else if (logistics == "estate") {
      title = "定金商品";
      color = const Color(0xff2E6DFF);
    }

    if (title.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 5),
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(20)),
          color: color.withOpacity(0.05)),
      child: DSText(
        data: title,
        style: TextStyle(color: color, fontSize: 10),
      ),
    );
  }

  /// 活动标签
  Widget getActivity() {
    if (typeCode == null) {
      return const SizedBox.shrink();
    }

    Color bgColor = Colors.white;
    Color titleColor = Colors.white;
    String title = "";

    if (typeCode == "original") {
      bgColor = const Color(0xffF6F6F6);
      titleColor = const Color(0xffA0A0A0);
      title = "原价商品";
    } else {
      bgColor = const Color(0x0DFF6F00);
      titleColor = const Color(0xffFF6F00);
      title = typeCodeName ?? "";
    }

    if (title.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 5),
      margin: const EdgeInsets.only(left: 5),
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(20)),
          color: bgColor),
      child: DSText(
        data: title,
        style: TextStyle(color: titleColor, fontSize: 10),
      ),
    );
  }
}
