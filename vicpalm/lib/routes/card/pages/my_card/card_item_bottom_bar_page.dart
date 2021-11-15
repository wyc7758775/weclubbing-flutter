import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///
const tempAddress = {
  'mainStore': '智控总店',
  'branchStore': '分店',
};

/// create by 韦斌 on 2021/10/12 10:32
/// 说明: 名片item底栏
class CardItemBottomBarPage extends StatelessWidget {
  /// 关注函数
  CardItemBottomBarPage({
    this.item,
    required this.isShowLeft,
    required this.isShowRight,
    this.fontColor,
    this.onDataAnalysis,
    this.onOperatingPoint,
    Key? key,
  }) : super(key: key);

  /// 数据模型
  CardInfoResponseData? item;

  /// 是否显示左边视图
  bool isShowLeft;

  /// 是否显示右边视图
  bool isShowRight;

  /// 文字颜色
  Color? fontColor;

  /// 数据分析
  Function(int? value)? onDataAnalysis;

  /// 经营点
  Function()? onOperatingPoint;

  /// 数据分析左边视图
  Widget dataAnalysisLeftVIew() {
    Color color = fontColor ?? Colors.black;
    return DSTouchable(
      onPress: () {
        if (item?.status == 2) {
          DSToast.show(text: "您还未通过审核，无法进入!");
          return;
        }
        if (onDataAnalysis != null) {
          onDataAnalysis!(0);
        }
      },
      style: TextButton.styleFrom(primary: color),
      child: Row(
        children: const [
          Icon(
            Icons.data_saver_on,
            size: 14,
          ),
          SizedBox(
            width: 10,
          ),
          Text(
            "数据分析",
            style: TextStyle(
              fontSize: 11,
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            size: 14,
          ),
        ],
      ),
    );
  }

  /// 数据分析右边视图
  Widget dataAnalysisRightVIew() {
    Color color = fontColor ?? Colors.black;
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 6,
            vertical: 1,
          ),
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            borderRadius: const BorderRadius.all(
              Radius.circular(20),
            ),
            color: Colors.white.withOpacity(0.2),
          ),
          child: Text(
            tempAddress[item?.merchantType] ?? "",
            style: TextStyle(
              fontSize: 11,
              color: color,
            ),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        DSTouchable(
          onPress: () {
            if (item?.merchantCode != "temporary" && item?.status == 2) {
              DSToast.show(text: "待审核中不能进入!");
              return;
            }

            if (onOperatingPoint != null) {
              onOperatingPoint!();
            }
          },
          style: TextButton.styleFrom(primary: color),
          child: Row(
            children: [
              Text(
                "公司经营点:${item?.branchCount}",
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 14,
              ),
            ],
          ),
        ),
      ],
    );
  }

  ///
  bool _isShowRight() {
    if (!isShowRight) return false;
    if (isShowLeft && isShowRight) return true;
    if (!isShowLeft && isShowRight) return false;

    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 8,
        horizontal: 16,
      ),
      decoration: const BoxDecoration(
        color: Colors.black12,
      ),
      child: Row(
        children: [
          if (_isShowRight())
            Expanded(
              child: dataAnalysisLeftVIew(),
            ),
          !isShowLeft || !isShowRight
              ? Container()
              : Container(
                  width: 1,
                  height: 16,
                  color: fontColor,
                ),
          !isShowLeft
              ? Expanded(child: dataAnalysisLeftVIew())
              : Expanded(
                  flex: 2,
                  child: dataAnalysisRightVIew(),
                ),
        ],
      ),
    );
  }
}
