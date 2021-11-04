import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// create by 韦斌 on 2021/11/1 20:29
/// 说明: 入驻企业item
class MerchantItemPage extends StatelessWidget {
  /// 构造函数
  MerchantItemPage({
    this.name,
    this.tagName,
    this.free,
    this.checkInST,
    this.checkInET,
    this.onPress,
    Key? key,
  }) : super(key: key);

  /// 名字
  final String? name;

  /// 标签
  final String? tagName;

  /// 入驻类型
  final bool? free;

  /// 开始时间
  final int? checkInST;

  /// 结束时间
  final int? checkInET;

  /// 点击事件
  Function? onPress;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onPress != null) {
          onPress!();
        }
      },
      child: Container(
        // color: Colors.orange,
        color: DSColors.white,
        padding: EdgeInsets.symmetric(
          horizontal: DSCommonStyles.spacingSm,
          vertical: DSCommonStyles.spacingMd,
        ),
        // margin: EdgeInsets.symmetric(
        //   vertical: DSCommonStyles.spacingMd,
        // ),
        child: Column(
          children: [
            Row(
              children: [
                Flexible(
                  child: Text(
                    name ?? "姓名",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 12,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: DSColors.primaryColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    tagName ?? "--",
                    style: TextStyle(
                      fontSize: 12,
                      color: DSColors.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.symmetric(
                vertical: DSCommonStyles.spacingSm,
              ),
              width: MediaQuery.of(context).size.width,
              height: 0.5,
              color: DSColors.borderColor,
            ),
            Row(
              children: [
                const Text(
                  "入驻始末时间",
                  style: TextStyle(
                    fontSize: 13,
                  ),
                ),
                const SizedBox(
                  width: 12,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: DSColors.color_FF6300,
                    ),
                  ),
                  child: Text(
                    free ?? false ? "免费入驻" : "缴费入驻",
                    style: TextStyle(
                      fontSize: 12,
                      color: DSColors.color_FF6300,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 8,
            ),
            Row(
              children: [
                Text(
                  DateTime.fromMillisecondsSinceEpoch(checkInST ?? 0)
                      .format(format: "yyyy年MM月dd日 HH:mm:ss"),
                  style: TextStyle(
                    fontSize: 12,
                    color: DSColors.black6,
                  ),
                ),
                Text(
                  " 至 ",
                  style: TextStyle(
                    fontSize: 12,
                    color: DSColors.black6,
                  ),
                ),
                Text(
                  DateTime.fromMillisecondsSinceEpoch(checkInET ?? 0)
                      .format(format: "yyyy年MM月dd日 HH:mm:ss"),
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
