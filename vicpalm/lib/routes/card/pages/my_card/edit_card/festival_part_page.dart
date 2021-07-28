import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

import 'basic/split_line_page.dart';
import 'basic/title_view_page.dart';

/// create by 韦斌 on 2021/7/28 11:22
/// 说明: 贺卡名片部分item
class FestivalPartPage extends StatefulWidget {
  /// 构造函数
  const FestivalPartPage({Key? key}) : super(key: key);

  @override
  _FestivalPartPageState createState() => _FestivalPartPageState();
}

class _FestivalPartPageState extends State<FestivalPartPage> {
  /// 个性签名
  Widget signatureView() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleView(
            text: "个性签名",
          ),
          DSFieldTheme(
            data: DSFieldThemeData(
              // areaColor: Colors.orangeAccent,
              // areaPadding: 0,
              paddingHorizontal: 0,
              // paddingVertical: 0,
            ),
            child: DSField(
              hint: "请输入个性签名...",
              type: DSFieldType.area,
              maxLength: 24,
              showMax: true,
            ),
          ),
        ],
      ),
    );
  }

  /// 贺卡专属
  /// 贺卡祝福
  Widget greetingCardBlessingView() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleView(
            text: "贺卡祝福",
          ),
          DSFieldTheme(
            data: DSFieldThemeData(
              // areaColor: Colors.orangeAccent,
              // areaPadding: 0,
              paddingHorizontal: 0,
              // paddingVertical: 0,
            ),
            child: DSField(
              hint: "愿节日的喜悦,伴随您度过美好的时光.祝您节日快乐!",
              type: DSFieldType.area,
              maxLength: 40,
              showMax: true,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SplitLinePage(),
        greetingCardBlessingView(),
        signatureView(),
      ],
    );
  }
}
