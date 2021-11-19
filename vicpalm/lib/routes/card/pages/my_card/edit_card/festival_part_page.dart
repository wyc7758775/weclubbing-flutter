import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/festival_part_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/basic_input_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  /// 控制器
  final _festivalPartController = Get.put(FestivalPartController());

  /// 直播设置控制器
  final _editCardController = Get.find<EditCardController>();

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
          BasicInputPage(
            hintText: "请输入个性签名...",
            controller: _editCardController.signatureInput,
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
          BasicInputPage(
            hintText: "愿节日的喜悦,伴随您度过美好的时光.祝您节日快乐!",
            controller: _editCardController.blessingInput,
          ),
          SizedBox(
            height: DSCommonStyles.spacingSm,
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
