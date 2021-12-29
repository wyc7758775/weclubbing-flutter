import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 带视频商品组件
class VideoPlazaGoodsView extends StatelessWidget {
  ///
  const VideoPlazaGoodsView({
    Key? key,
    this.title,
    this.videoUrl,
    this.goodsName,
    this.goodsImage,
    this.price,
    this.logistics,
    this.originalPrice,
    this.typeCode,
    this.typeCodeName,
  }) : super(key: key);

  /// 标题
  final String? title;

  /// 视频图片
  final String? videoUrl;

  /// 商品名称
  final String? goodsName;

  /// 商品
  final String? goodsImage;

  /// 价格
  final String? price;

  /// 原价
  final String? originalPrice;

  /// 物流标签
  final String? logistics;

  /// 活动标签
  final String? typeCode;

  /// 活动标签名字
  final String? typeCodeName;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(15)),
        color: DSColors.white,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      AspectRatio(
                        aspectRatio: 1,
                        child: videoUrl != null && videoUrl!.isNotEmpty
                            ? DSImage.network(
                                videoUrl!,
                                fit: BoxFit.cover,
                              )
                            : const SizedBox.shrink(),
                      ),
                      AspectRatio(
                        aspectRatio: 1,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 12,
                          ),
                          alignment: Alignment.bottomLeft,
                          color: DSColors.black.withOpacity(0.4),
                          child: Text(
                            title ?? '',
                            style: CustomTheme.title1
                                .copyWith(color: DSColors.white),
                            maxLines: 2,
                          ),
                        ),
                      ),
                      DSIcon(
                        icon: Icons.play_arrow_rounded,
                        color: DSColors.white,
                        size: 64,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Container(
            height: 102,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
            child: Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 6),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(9)),
                    child: goodsImage != null && goodsImage!.isNotEmpty
                        ? DSImage.network(
                            goodsImage!,
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                          )
                        : const SizedBox.shrink(),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            goodsName ?? '',
                            style: TextStyle(
                              fontSize: 15,
                              color: DSColors.color_27292B,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Row(
                            children: [
                              Text(
                                "￥",
                                style: TextStyle(
                                    color: DSColors.color_FF3B30, fontSize: 13),
                              ),
                              Text(
                                price ?? '',
                                style: TextStyle(
                                    color: DSColors.color_FF3B30, fontSize: 18),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.only(right: 84),
                            child: Row(
                              children: [
                                getLogistics(),
                                getActivity(),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            DSButtonTheme.merge(
                              data: DSButtonThemeData(
                                primaryTypeBackgroundColor:
                                    DSColors.color_5ABDFF,
                                mediumSizePadding: const EdgeInsets.symmetric(
                                    vertical: 6, horizontal: 10),
                                mediumSizeHeight: 28,
                              ),
                              child: DSButton(
                                type: DSButtonType.primary,
                                round: false,
                                child: DSIcon(
                                  icon: Iconfont.iconShoppingCart,
                                  color: DSColors.white,
                                ),
                              ),
                            ),
                            DSButtonTheme.merge(
                              data: const DSButtonThemeData(
                                mediumSizePadding: EdgeInsets.symmetric(
                                    vertical: 6, horizontal: 10),
                                mediumSizeHeight: 28,
                              ),
                              child: DSButton(
                                type: DSButtonType.primary,
                                round: false,
                                child: DSIcon(
                                  icon: Iconfont.iconBusiness,
                                  color: DSColors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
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
        color: color.withOpacity(0.05),
      ),
      child: Text(
        title,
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
      child: Text(
        title,
        style: TextStyle(color: titleColor, fontSize: 10),
      ),
    );
  }
}
