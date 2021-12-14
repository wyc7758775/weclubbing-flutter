import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// create by 韦斌 on 2021/11/1 20:29
/// 说明: 旗下推广员item
class PromotersItemView extends StatelessWidget {
  /// 构造函数
  const PromotersItemView({
    required this.headImg,
    this.nickname,
    this.mobile,
    this.isPartner = false,
    this.promoters,
    this.merchants,
    this.onPress,
    Key? key,
  }) : super(key: key);

  /// 头像
  final String headImg;

  /// 姓名
  final String? nickname;

  /// 电话
  final String? mobile;

  ///
  final bool isPartner;

  /// 旗下推广员
  final String? promoters;

  /// 入驻企业
  final String? merchants;

  /// 点击事件
  final Function? onPress;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onPress != null) {
          onPress!();
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: DSCommonStyles.spacingSm,
          vertical: DSCommonStyles.spacingMd,
        ),
        decoration: BoxDecoration(
          color: DSColors.white,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: DSImage.network(
                    headImg,
                    width: 49,
                    height: 49,
                  ),
                ),
                const SizedBox(
                  width: 8,
                ),
                Expanded(
                  child: Container(
                    height: 49,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          nickname ?? "",
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Tel: ${mobile ?? "--"}",
                          style: TextStyle(
                            fontSize: 11,
                            color: DSColors.color_767676,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  width: 12,
                ),
                if (isPartner)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 1,
                    ),
                    margin: EdgeInsets.only(
                      right: DSCommonStyles.spacingSm,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: context.color_primary,
                      ),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Text(
                      "临时",
                      style: TextStyle(
                        color: context.color_primary,
                      ),
                    ),
                  ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: isPartner
                        ? DSColors.color_FF6300.withOpacity(0.1)
                        : context.color_primary.withOpacity(0.1),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(9),
                      topRight: Radius.circular(2),
                      bottomLeft: Radius.circular(2),
                      bottomRight: Radius.circular(9),
                    ),
                  ),
                  child: Text(
                    isPartner ? "代理人" : "推广人",
                    style: TextStyle(
                      color: isPartner
                          ? DSColors.color_FF6300
                          : context.color_primary,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: DSCommonStyles.spacingMd,
            ),
            Row(
              children: [
                Text(
                  "旗下推广员: ${promoters ?? "0"}人",
                  style: TextStyle(
                    fontSize: 12,
                    color: DSColors.black6,
                  ),
                ),
                SizedBox(
                  width: DSCommonStyles.spacingMd * 2,
                ),
                Text(
                  "入驻企业: ${merchants ?? "0"} 家",
                  style: TextStyle(
                    fontSize: 12,
                    color: DSColors.black6,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
